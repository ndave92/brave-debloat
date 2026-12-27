#requires -Version 7
# Checks that the Linux, macOS, and Windows policy files and the README agree.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$problems = [System.Collections.Generic.List[string]]::new()

function ConvertTo-CanonicalText($value) {
  if ($value -is [bool]) { return "$value".ToLowerInvariant() }
  if ($value -is [System.Collections.IDictionary]) {
    $pairs = foreach ($key in $value.Keys | Sort-Object) { "$($key):$(ConvertTo-CanonicalText $value[$key])" }
    return '{' + ($pairs -join ',') + '}'
  }
  if ($value -is [System.Collections.IList]) {
    $items = foreach ($item in $value) { ConvertTo-CanonicalText $item }
    return '[' + ($items -join ',') + ']'
  }
  return "$value"
}

function ConvertFrom-PlistNode($node) {
  switch ($node.Name) {
    'true' { return $true }
    'false' { return $false }
    'integer' { return [long]$node.InnerText }
    'string' { return $node.InnerText }
    'array' {
      $items = @(foreach ($child in $node.ChildNodes) { ConvertFrom-PlistNode $child })
      return , $items
    }
    'dict' {
      $result = @{}
      $children = @($node.ChildNodes)
      for ($i = 0; $i -lt $children.Count; $i += 2) {
        $key = $children[$i].InnerText
        if ($result.ContainsKey($key)) { throw "Duplicate macOS key: $key" }
        $result[$key] = ConvertFrom-PlistNode $children[$i + 1]
      }
      return $result
    }
    default { throw "Unsupported plist element: $($node.Name)" }
  }
}

function Read-RegValue($path) {
  $result = @{}
  foreach ($line in Get-Content $path) {
    if ($line -notmatch '^"([^"]+)"=(.+)$') { continue }
    $name, $data = $Matches[1], $Matches[2]
    if ($result.ContainsKey($name)) { throw "Duplicate value in $($path): $name" }
    $result[$name] = switch -Regex ($data) {
      '^-$' { 'delete'; break }
      '^dword:0000000[01]$' { $data.EndsWith('1'); break }
      '^"' { , ($data | ConvertFrom-Json | ConvertFrom-Json -AsHashtable -NoEnumerate); break }
      default { throw "Unsupported value in $($path): $line" }
    }
  }
  return $result
}

function Compare-Policy($label, $expected, $actual) {
  foreach ($name in @($expected.Keys) + @($actual.Keys) | Sort-Object -Unique) {
    if (-not $actual.Contains($name)) { $problems.Add("$($label): missing $name"); continue }
    if (-not $expected.Contains($name)) { $problems.Add("$($label): $name is not in the Linux file"); continue }
    $want = ConvertTo-CanonicalText $expected[$name]
    $got = ConvertTo-CanonicalText $actual[$name]
    if ($want -cne $got) { $problems.Add("$($label): $name is $got, Linux has $want") }
  }
}

$linux = Get-Content "$root/linux/brave-debloat.json" -Raw | ConvertFrom-Json -AsHashtable
$windows = Read-RegValue "$root/windows/brave-debloat.reg"
$removal = Read-RegValue "$root/windows/brave-debloat-remove.reg"

$plist = [xml]((Get-Content "$root/macos/brave-debloat.mobileconfig" -Raw) -replace '<!DOCTYPE[^>]*>', '')
$settings = $plist.SelectSingleNode("//key[.='mcx_preference_settings']/following-sibling::*[1]")
$macos = ConvertFrom-PlistNode $settings

Compare-Policy 'macOS' $linux $macos
Compare-Policy 'Windows' $linux $windows

# The removal file may also list policies that earlier versions installed.
foreach ($name in $windows.Keys) {
  if ($removal[$name] -ne 'delete') { $problems.Add("Windows removal: missing $name") }
}

$admx = [xml](Get-Content "$root/windows/policy_templates/windows/admx/brave.admx" -Raw)
$known = @($admx.GetElementsByTagName('policy') | ForEach-Object { $_.GetAttribute('name') })
foreach ($name in $linux.Keys) {
  if ($name -cnotin $known) { $problems.Add("ADMX template: unknown policy $name") }
}

$documented = @{}
foreach ($line in Get-Content "$root/README.md") {
  if ($line -match '^\| \[`(\w+)`\]\([^)]+\) \| `(true|false)` \|') { $documented[$Matches[1]] = $Matches[2] -eq 'true' }
}
$booleans = @{}
foreach ($name in $linux.Keys) { if ($linux[$name] -is [bool]) { $booleans[$name] = $linux[$name] } }
Compare-Policy 'README' $booleans $documented

if ($problems.Count) {
  $problems | ForEach-Object { Write-Host "FAIL $_" }
  exit 1
}
Write-Host "OK $($linux.Count) policies match across Linux, macOS, Windows, and the README."
