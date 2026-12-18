# Brave Debloat

Policy files and installation helpers for debloating Brave Browser on **Windows**, **macOS**, and **Linux**. This project is independent and is not affiliated with or endorsed by Brave Software.

Last checked against upstream policy definitions: 2026-12-05.

These files apply enforced browser policies to disable unwanted Brave features and optional telemetry. They do not uninstall Brave or change operating-system-wide settings. Review each file before applying it—enforced policies lock the affected settings in Brave until the policy is removed.

## Quick start

### Install

- **Linux**: Run `sudo ./linux/brave-debloat.sh install` from the repository root. To also apply the optional TTL policy, run `sudo ./linux/brave-debloat.sh install-ttl`. Brave Origin is free on Linux; if you don't miss the features removed from the standalone Origin app, use Brave Origin instead of this method.
- **macOS**: Open `macos/brave-debloat.mobileconfig` and install it in **System Settings > General > Device Management**. To also apply the optional TTL policy, install `macos/brave-browsing-data-lifetime.mobileconfig` as a separate profile.
- **Windows**: Double-click `windows/brave-debloat.reg` and approve the prompts, or import it through **Registry Editor > File > Import**. To also apply the optional TTL policy, import `windows/brave-browsing-data-lifetime.reg` separately.

### Verify

Open `brave://policy` in Brave and click **Reload policies** (or restart Brave). In the policy table, find each policy from [Included policies](#included-policies) and, if installed, [Automatic browsing-data retention](#automatic-browsing-data-retention) by its **Policy name**. Check that its **Policy value** matches the configured value and its **Status** is **OK**. A missing policy, unexpected value, or other status means it has not applied as expected.

### Uninstall

- **Linux**: Run `sudo ./linux/brave-debloat.sh uninstall` from the repository root to remove both policy files, or use `sudo ./linux/brave-debloat.sh uninstall-ttl` to remove only the TTL policy.
- **macOS**: Remove the **Brave Debloat** profile and, if installed, the separate **Brave Browsing Data Lifetime** profile in **System Settings > General > Device Management**.
- **Windows**: Import `windows/brave-debloat-remove.reg` to remove the main policies. If you also imported the TTL policy, import `windows/brave-browsing-data-lifetime-remove.reg` separately.

## Repository files

| File | Platform | Purpose |
| --- | --- | --- |
| `linux/brave-debloat.json` | Linux | Managed policy JSON file for `/etc/brave/policies/managed/`. |
| `linux/brave-browsing-data-lifetime.json` | Linux | Optional managed JSON policy file for browsing-data retention. |
| `linux/brave-debloat.sh` | Linux | Helper script to install, uninstall, or check the status of both Linux policy files independently. |
| `macos/brave-debloat.mobileconfig` | macOS | Configuration profile applying the debloat policies to `com.brave.Browser`. |
| `macos/brave-browsing-data-lifetime.mobileconfig` | macOS | Optional configuration profile applying the browsing-data retention policy to `com.brave.Browser`. |
| `windows/policy_templates/VERSION` | Windows | Version metadata for the included policy templates. |
| `windows/policy_templates/windows/adm/en-US/brave.adm` | Windows | Legacy ADM Group Policy template (`en-US`). |
| `windows/policy_templates/windows/admx/brave.admx` | Windows | ADMX Group Policy template. |
| `windows/policy_templates/windows/admx/en-US/brave.adml` | Windows | ADML language resources (`en-US`) for the ADMX template. |
| `windows/policy_templates/windows/examples/brave.reg` | Windows | Upstream-generated example registry policy file. |
| `windows/brave-debloat.reg` | Windows | Applies the debloat policies machine-wide (`HKLM`). |
| `windows/brave-debloat-remove.reg` | Windows | Removes only the registry values set by `windows/brave-debloat.reg`. |
| `windows/brave-browsing-data-lifetime.reg` | Windows | Optional browsing-data retention policy, applied machine-wide (`HKLM`). |
| `windows/brave-browsing-data-lifetime-remove.reg` | Windows | Removes only the TTL policy value. |

## Included policies

All three platform configurations enforce the same 17 boolean policies:

| Policy | Value | Effect |
| --- | --- | --- |
| [`BraveAIChatEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveAIChatEnabled.yaml) | `false` | Disables Brave Leo AI and its controls. |
| [`BraveLocalAIEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveLocalAIEnabled.yaml) | `false` | Disables Local AI features and on-device AI components. |
| [`BraveNewsDisabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveNewsDisabled.yaml) | `true` | Disables Brave News and hides the New Tab news feed. |
| [`BraveP3AEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveP3AEnabled.yaml) | `false` | Disables Brave P3A (Privacy-Preserving Product Analytics). Separate from Chromium metrics reporting and Stats Usage Ping. |
| [`BravePlaylistEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BravePlaylistEnabled.yaml) | `false` | Disables Brave Playlist and its controls for saving media for offline/background playback. |
| [`BraveRewardsDisabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveRewardsDisabled.yaml) | `true` | Disables Brave Rewards and its contribution controls. |
| [`BraveSpeedreaderEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveSpeedreaderEnabled.yaml) | `true` | Keeps Speedreader (reader view) enabled. Change to `false` (or `0` on Windows) if you want to disable it. |
| [`BraveStatsPingEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveStatsPingEnabled.yaml) | `false` | Disables Stats Usage Ping, an anonymous usage ping used to estimate active users. |
| [`BraveTalkDisabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveTalkDisabled.yaml) | `true` | Disables Brave Talk and hides its built-in calling interface. |
| [`BraveVPNDisabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveVPNDisabled.yaml) | `true` | Disables Brave VPN. Does not affect third-party VPN apps or system VPN connections. |
| [`BraveWalletDisabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveWalletDisabled.yaml) | `true` | Disables Brave Wallet and its interface. Remove or set to `false` if you use the built-in wallet. |
| [`BraveWaybackMachineEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveWaybackMachineEnabled.yaml) | `true` | Keeps Wayback Machine integration enabled. Change to `false` (or `0` on Windows) if you want to disable it. |
| [`BraveWebDiscoveryEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/BraveWebDiscoveryEnabled.yaml) | `false` | Keeps the Web Discovery Project disabled. |
| [`EmailAliasesEnabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/EmailAliasesEnabled.yaml) | `true` | Keeps Brave Email Aliases enabled. Change to `false` (or `0` on Windows) if you want to disable it. |
| [`MetricsReportingEnabled`](https://chromeenterprise.google/policies/#MetricsReportingEnabled) | `false` | Disables Chromium's usage and crash-related metrics reporting. Distinct from Brave P3A and Stats Usage Ping. |
| [`TorDisabled`](https://github.com/brave/brave-core/blob/master/components/policy/resources/templates/policy_definitions/BraveSoftware/TorDisabled.yaml) | `true` | Disables Private Windows with Tor. Remove or set to `false` if you use Tor windows. |
| [`UrlKeyedAnonymizedDataCollectionEnabled`](https://chromeenterprise.google/policies/#UrlKeyedAnonymizedDataCollectionEnabled) | `false` | Disables Chromium's URL-keyed anonymized data collection. Distinct from Brave P3A, Stats Usage Ping, and the Web Discovery Project. |

### Automatic browsing-data retention

In addition to the 17 shared boolean policies above, each platform has a separate, optional file/profile for the structured Chromium policy [`BrowsingDataLifetime`](https://chromium.googlesource.com/chromium/src/+/main/components/policy/resources/templates/policy_definitions/Miscellaneous/BrowsingDataLifetime.yaml). Brave documents support for all Chromium policies ([Group Policy](https://support.brave.app/hc/en-us/articles/360039248271-Group-Policy)), and the bundled Brave ADMX/ADM templates include this policy. The upstream definition lists Chrome 89 and later as supported. It deletes only selected browsing data older than its configured `time_to_live_in_hours`; it is age-based cleanup, not deletion on browser exit and not a hard maximum cache-size limit. The defaults are:

| Data type | Retention | Policy value |
| --- | ---: | ---: |
| `cookies_and_other_site_data` | 90 days | `2160` hours |
| `cached_images_and_files` | 7 days | `168` hours |

`cookies_and_other_site_data` includes website data beyond cookies alone and can include site storage. Expiring it may sign you out of websites or remove locally stored website data. The policy does not select browsing history, saved passwords, autofill data, or other data types. Test the chosen values before use and make sure any local website data you need is backed up.

Chromium requires a minimum TTL of 1 hour. It checks for expired data 15 seconds after browser startup and then every 30 minutes while the browser is running. The cleanup schedule does not guarantee a cache size: a cache can grow between cleanup runs, and its size depends on browsing activity.

#### Customize retention

The TTL policy is separate from the main debloat policy on all platforms, so you can omit it entirely or change its values independently. Edit the `time_to_live_in_hours` integer for the desired rule in the TTL-specific file/profile. For example, to retain cookies and website data for 14 days instead of 90, change `2160` to `336`:

- **Windows:** `windows/brave-browsing-data-lifetime.reg` stores the policy as a quoted `REG_SZ` containing escaped JSON. Change the number in the `cookies_and_other_site_data` object. For example, the full `.reg` value would be:

  ```reg
  "BrowsingDataLifetime"="[{\"data_types\":[\"cookies_and_other_site_data\"],\"time_to_live_in_hours\":336},{\"data_types\":[\"cached_images_and_files\"],\"time_to_live_in_hours\":168}]"
  ```

- **Linux:** Change the integer in the `cookies_and_other_site_data` object in `linux/brave-browsing-data-lifetime.json`.
- **macOS:** Change the `<integer>2160</integer>` under the `cookies_and_other_site_data` entry in `macos/brave-browsing-data-lifetime.mobileconfig`.

The cache rule is independent; change its `168` hours separately if desired. Reapply the edited TTL file/profile and reload policies or restart Brave. On Linux, use `install-ttl` after editing the file.

On Windows, the bundled Brave ADMX/ADM templates already expose this policy as a JSON text field. If configuring it through Group Policy instead of the supplied `.reg` file, enter the JSON array value for the policy; template availability does not change the default `.reg` configuration.

Enter raw JSON in the Group Policy text field (unlike the `.reg` file, do not escape the quotes):

```json
[
  {
    "data_types": ["cookies_and_other_site_data"],
    "time_to_live_in_hours": 2160
  },
  {
    "data_types": ["cached_images_and_files"],
    "time_to_live_in_hours": 168
  }
]
```

#### Sync behavior

Chromium's policy documentation says that, starting with Chromium 115, this policy also disables Sync for the respective selected data types when neither `SyncDisabled` nor `BrowserSignin` disables the relevant functionality. This configuration does not set `SyncDisabled`, so it does not request a global Sync disable. Brave supports Chromium policies, but the upstream Sync wording describes Chrome Sync; do not assume Brave Sync for these data types is unaffected. Verify the behavior on the Brave version you deploy if you rely on Brave Sync.

#### Verify the policy

Open `brave://policy`, click **Reload policies**, and find `BrowsingDataLifetime`. Confirm that **Status** is **OK** and that **Policy value** contains both entries and the intended TTL values. The policy also appears in the bundled Windows Group Policy templates.

### Notes

> [!NOTE]
> `SafeBrowsingExtendedReportingEnabled` is intentionally omitted because [Chromium's policy definition](https://github.com/chromium/chromium/blob/main/components/policy/resources/templates/policy_definitions/SafeBrowsing/SafeBrowsingExtendedReportingEnabled.yaml) marks it deprecated and ineffective starting with M145. Safe Browsing itself remains enabled.

> [!CAUTION]
> Brave's official `windows/policy_templates/windows/examples/brave.reg` file is generated to demonstrate syntax and available policies, not as a privacy preset.
> Importing that example can enable reporting and features such as `MetricsReportingEnabled`, `UrlKeyedAnonymizedDataCollectionEnabled`, `BraveP3AEnabled`, and `BraveStatsPingEnabled`.

## Installation

### Windows

You can apply policies on Windows either by importing the `.reg` files directly or by using Brave's official Group Policy templates (`windows/policy_templates/`) in Local Group Policy Editor (`gpedit.msc`).

#### Option 1: Registry (`.reg`)

Policies are written to `HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave` and apply to all Windows accounts on the machine.

1. Update and close Brave.
2. *(Optional)* Back up any existing Brave policies from an elevated Command Prompt (skip if the key does not exist yet):

   ```cmd
   reg export "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" "%USERPROFILE%\Desktop\Brave-Policies-backup.reg" /y
   ```

3. Double-click `windows/brave-debloat.reg` and approve the Registry Editor and administrator prompts. Alternatively, open Registry Editor, choose **File > Import**, and select the file.
4. *(Optional)* To enable automatic browsing-data retention, separately import `windows/brave-browsing-data-lifetime.reg`.
5. Reopen Brave, go to `brave://policy`, and confirm the policies are applied.

**Uninstall:** Import `windows/brave-debloat-remove.reg` to remove the main policies. If you enabled TTL, also import `windows/brave-browsing-data-lifetime-remove.reg`. These files remove only their own values and preserve other Brave policies in the same key.

#### Option 2: Group Policy templates (`ADMX` / `ADM`)

`windows/policy_templates/` contains Brave's official Windows policy templates from [policy_templates.zip](https://brave-browser-downloads.s3.brave.com/latest/policy_templates.zip) (as documented in the [Brave Group Policy guide](https://support.brave.app/hc/en-us/articles/360039248271-Group-Policy)) for users who prefer configuring policies through Local Group Policy Editor (`gpedit.msc`) instead of editing the registry directly.

> **Locale note:** Only the **`en-US`** locale is included in `windows/policy_templates/`—all other language folders from the upstream `policy_templates.zip` were removed to keep the repository minimal. If you need another language or a newer template version, download the full [policy_templates.zip](https://brave-browser-downloads.s3.brave.com/latest/policy_templates.zip) directly from Brave.

##### ADMX (recommended)

Requires Windows Pro, Enterprise, or Education (with `gpedit.msc`).

1. Copy `windows/policy_templates/windows/admx/brave.admx` to `C:\Windows\PolicyDefinitions\` (administrator privileges required).
2. Copy `windows/policy_templates/windows/admx/en-US/brave.adml` to `C:\Windows\PolicyDefinitions\en-US\`.
3. Open `gpedit.msc`, navigate to **Computer Configuration > Administrative Templates > Brave** (or **User Configuration > Administrative Templates > Brave**), and configure the boolean policies listed in [Included policies](#included-policies). `Browsing Data Lifetime Settings` is a JSON text field; use the structured value described in [Automatic browsing-data retention](#automatic-browsing-data-retention).
4. Reopen Brave, go to `brave://policy`, and click **Reload policies** to verify.

**Uninstall (ADMX):**

1. In `gpedit.msc`, set each configured Brave policy back to **Not Configured** so Group Policy clears the applied settings.
2. Delete `C:\Windows\PolicyDefinitions\brave.admx` and `C:\Windows\PolicyDefinitions\en-US\brave.adml` (administrator privileges required).
3. Restart Brave or click **Reload policies** at `brave://policy`.

##### ADM (legacy)

1. Open `gpedit.msc`.
2. Right-click **Computer Configuration > Administrative Templates** (or **User Configuration > Administrative Templates**) and choose **Add/Remove Templates...**.
3. Click **Add...**, select `windows/policy_templates/windows/adm/en-US/brave.adm`, then close the dialog.
4. Navigate to **Administrative Templates > Classic Administrative Templates (ADM) > Brave** and configure the boolean policies listed in [Included policies](#included-policies). `Browsing Data Lifetime Settings` is a text field; enter the structured value described in [Automatic browsing-data retention](#automatic-browsing-data-retention).
5. Reopen Brave, go to `brave://policy`, and click **Reload policies** to verify.

**Uninstall (ADM):**

1. In `gpedit.msc`, set each configured Brave policy back to **Not Configured**.
2. Right-click **Administrative Templates**, choose **Add/Remove Templates...**, select `brave.adm`, and click **Remove**.
3. Restart Brave or click **Reload policies** at `brave://policy`.

### macOS

The profile uses Apple's `com.apple.ManagedClient.preferences` payload with forced settings targeting the Brave Stable bundle ID (`com.brave.Browser`).

1. Update and close Brave.
2. Double-click `macos/brave-debloat.mobileconfig` to load the main policy profile.
3. *(Optional)* Double-click `macos/brave-browsing-data-lifetime.mobileconfig` to load the separate TTL profile.
4. Open **Apple menu > System Settings > General > Device Management**, select each profile you loaded, review its contents, and click **Install** (administrator password required).
5. Reopen Brave, go to `brave://policy`, and confirm the policies are applied.

**Uninstall:** Open **System Settings > General > Device Management** and remove **Brave Debloat** and, if installed, **Brave Browsing Data Lifetime**. Remove the TTL profile alone to disable retention while keeping the main policies. Restart Brave if changes do not immediately take effect.

> **Release channels:** Both profiles target Brave Stable (`com.brave.Browser`, matching [Brave's branding source](https://github.com/brave/brave-core/blob/master/app/theme/brave/BRANDING)). For Beta, Nightly, or Brave Origin (`com.brave.Browser.origin`), edit the app domain key in the profile(s) before installing.

### Linux

Brave on Linux reads managed JSON policy files from `/etc/brave/policies/managed/`.

1. Clone this repository (or download `linux/brave-debloat.json`, `linux/brave-browsing-data-lifetime.json`, and `linux/brave-debloat.sh`):

   ```sh
   git clone https://github.com/ndave92/brave-debloat.git
   cd brave-debloat
   ```

2. Run the install script with `sudo`:

   ```sh
   chmod +x linux/brave-debloat.sh
   sudo ./linux/brave-debloat.sh install
   ```

   To enable TTL separately:

   ```sh
   sudo ./linux/brave-debloat.sh install-ttl
   ```

   *(Manual alternative without the script:)*

   ```sh
   sudo install -d -m 755 /etc/brave/policies/managed
   sudo install -m 644 linux/brave-debloat.json /etc/brave/policies/managed/brave-debloat.json
   ```

   To enable TTL manually, also copy `linux/brave-browsing-data-lifetime.json` into `/etc/brave/policies/managed/`.

3. Open Brave, go to `brave://policy`, and click **Reload policies** (or restart Brave) to confirm the policies are applied.

**Check status / Uninstall:**

```sh
./linux/brave-debloat.sh status
sudo ./linux/brave-debloat.sh status-ttl
sudo ./linux/brave-debloat.sh uninstall-ttl
sudo ./linux/brave-debloat.sh uninstall
```

`uninstall-ttl` removes only the TTL policy. `uninstall` removes both files managed by this project and leaves any other policy files in that directory untouched.

> **Flatpak & Snap notes:** Native packages (`.deb` / `.rpm`) read `/etc/brave/policies/managed/` automatically. If you use the Flatpak version (`com.brave.Browser`), grant read-only access to the policy directory:
>
> ```sh
> sudo flatpak override com.brave.Browser --filesystem=/etc/brave/policies/managed:ro
> ```
>
> Snap packages are strictly sandboxed and may not be able to read host policies from `/etc/brave/policies/managed/`.

## Verifying policies

- At `brave://policy`, find each policy from [Included policies](#included-policies) and [Automatic browsing-data retention](#automatic-browsing-data-retention) by its **Policy name**, compare **Policy value** with the configured value, and confirm **Status** is **OK**.
- An unknown policy or warning usually means your Brave version is older than the policy's `supported_on` version floor (check your version at `brave://version` and consult the linked policy YAML).
- Because these are mandatory policies, Brave will display a **"Managed by your organization"** notice in settings even on a personal computer.

## Official references

- [Brave Group Policy guide](https://support.brave.app/hc/en-us/articles/360039248271-Group-Policy) — Brave-specific and Chromium-inherited policies, platform notes, and policy templates.
- [Brave policy definitions](https://github.com/brave/brave-core/tree/master/components/policy/resources/templates/policy_definitions/BraveSoftware) — upstream YAML definitions for Brave-specific policies and version support.
- [Latest Brave Windows policy templates](https://brave-browser-downloads.s3.brave.com/latest/policy_templates.zip) — official ADMX/ADM templates and the generated `windows/examples/brave.reg` example.
- [Chrome Enterprise policy list](https://chromeenterprise.google/policies/) — upstream Chromium policy reference.
- [Apple ManagedPreferences reference](https://developer.apple.com/documentation/devicemanagement/managedpreferences) and [Install or remove configuration profiles on Mac](https://support.apple.com/en-us/guide/mac-help/mh35561/mac).
