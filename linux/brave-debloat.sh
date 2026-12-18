#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
POLICY_NAME="brave-debloat.json"
SOURCE_FILE="$SCRIPT_DIR/$POLICY_NAME"
POLICY_DIR="/etc/brave/policies/managed"
TARGET_FILE="$POLICY_DIR/$POLICY_NAME"
TTL_POLICY_NAME="brave-browsing-data-lifetime.json"
TTL_SOURCE_FILE="$SCRIPT_DIR/$TTL_POLICY_NAME"
TTL_TARGET_FILE="$POLICY_DIR/$TTL_POLICY_NAME"

usage() {
  cat <<EOF
Usage: sudo $0 <install|uninstall|status|install-ttl|uninstall-ttl|status-ttl>

Manage the Brave Browser debloat policy on Linux.

Commands:
  install       Install $POLICY_NAME to $POLICY_DIR (does not install TTL policy)
  uninstall     Remove both managed policy files from $POLICY_DIR
  status        Show the status of both managed policy files
  install-ttl   Install $TTL_POLICY_NAME to $POLICY_DIR
  uninstall-ttl Remove $TTL_POLICY_NAME from $POLICY_DIR
  status-ttl    Show whether $TTL_POLICY_NAME is currently installed
  -h, --help    Show this help message
EOF
}

require_root() {
  if [ "$(id -u)" -ne 0 ]; then
    printf 'Error: root privileges are required to modify %s.\n' "$POLICY_DIR" >&2
    printf 'Re-run with sudo: sudo %s %s\n' "$0" "$1" >&2
    exit 1
  fi
}

install_policy() {
  require_root "install"

  if [ ! -f "$SOURCE_FILE" ]; then
    printf 'Error: policy file not found: %s\n' "$SOURCE_FILE" >&2
    exit 1
  fi

  install -d -m 755 "$POLICY_DIR"
  install -m 644 "$SOURCE_FILE" "$TARGET_FILE"

  printf 'Installed Brave policy to %s\n' "$TARGET_FILE"
  printf 'Open brave://policy in Brave and click "Reload policies" (or restart Brave) to verify.\n'

  flatpak_note
}

install_ttl_policy() {
  require_root "install-ttl"

  if [ ! -f "$TTL_SOURCE_FILE" ]; then
    printf 'Error: policy file not found: %s\n' "$TTL_SOURCE_FILE" >&2
    exit 1
  fi

  install -d -m 755 "$POLICY_DIR"
  install -m 644 "$TTL_SOURCE_FILE" "$TTL_TARGET_FILE"

  printf 'Installed TTL policy to %s\n' "$TTL_TARGET_FILE"
  printf 'Open brave://policy in Brave and click "Reload policies" (or restart Brave) to verify.\n'

  flatpak_note
}

flatpak_note() {
  if command -v flatpak >/dev/null 2>&1 && flatpak info com.brave.Browser >/dev/null 2>&1; then
    printf '\nNote: Flatpak Brave detected. Grant read-only access to the policy directory with:\n'
    printf '  sudo flatpak override com.brave.Browser --filesystem=%s:ro\n' "$POLICY_DIR"
  fi
}

uninstall_policy() {
  require_root "uninstall"

  rm -f "$TARGET_FILE" "$TTL_TARGET_FILE"
  printf 'Removed Brave policy files from %s\n' "$POLICY_DIR"
  printf 'Reload policies at brave://policy or restart Brave for changes to take effect.\n'
}

uninstall_ttl_policy() {
  require_root "uninstall-ttl"

  if [ ! -e "$TTL_TARGET_FILE" ]; then
    printf 'TTL policy file is not installed: %s\n' "$TTL_TARGET_FILE"
    exit 0
  fi

  rm -f "$TTL_TARGET_FILE"
  printf 'Removed TTL policy from %s\n' "$TTL_TARGET_FILE"
  printf 'Reload policies at brave://policy or restart Brave for changes to take effect.\n'
}

status_policy() {
  status_file "$SOURCE_FILE" "$TARGET_FILE"
  status_file "$TTL_SOURCE_FILE" "$TTL_TARGET_FILE"
}

status_ttl_policy() {
  status_file "$TTL_SOURCE_FILE" "$TTL_TARGET_FILE"
}

status_file() {
  source_file=$1
  target_file=$2

  if [ -f "$target_file" ]; then
    printf 'Installed: %s\n' "$target_file"
    if [ -f "$source_file" ]; then
      if cmp -s "$source_file" "$target_file"; then
        printf 'Status: matches %s\n' "$source_file"
      else
        printf 'Status: differs from %s\n' "$source_file"
      fi
    fi
  else
    printf 'Not installed: %s\n' "$target_file"
  fi
}

if [ "$#" -ne 1 ]; then
  usage >&2
  exit 1
fi

case "$1" in
  install)
    install_policy
    ;;
  uninstall)
    uninstall_policy
    ;;
  status)
    status_policy
    ;;
  install-ttl)
    install_ttl_policy
    ;;
  uninstall-ttl)
    uninstall_ttl_policy
    ;;
  status-ttl)
    status_ttl_policy
    ;;
  -h|--help)
    usage
    ;;
  *)
    usage >&2
    exit 1
    ;;
esac
