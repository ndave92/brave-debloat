#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
POLICY_NAME="brave-debloat.json"
SOURCE_FILE="$SCRIPT_DIR/$POLICY_NAME"
POLICY_DIR="/etc/brave/policies/managed"
TARGET_FILE="$POLICY_DIR/$POLICY_NAME"

usage() {
  cat <<EOF
Usage: sudo $0 <install|uninstall|status>

Manage the Brave Browser debloat policy on Linux.

Commands:
  install    Install $POLICY_NAME to $POLICY_DIR
  uninstall  Remove $TARGET_FILE
  status     Show whether $POLICY_NAME is currently installed
  -h, --help Show this help message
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

  if command -v flatpak >/dev/null 2>&1 && flatpak info com.brave.Browser >/dev/null 2>&1; then
    printf '\nNote: Flatpak Brave detected. Grant read-only access to the policy directory with:\n'
    printf '  sudo flatpak override com.brave.Browser --filesystem=%s:ro\n' "$POLICY_DIR"
  fi
}

uninstall_policy() {
  require_root "uninstall"

  if [ ! -e "$TARGET_FILE" ]; then
    printf 'Policy file is not installed: %s\n' "$TARGET_FILE"
    exit 0
  fi

  rm -f "$TARGET_FILE"
  printf 'Removed Brave policy from %s\n' "$TARGET_FILE"
  printf 'Reload policies at brave://policy or restart Brave for changes to take effect.\n'
}

status_policy() {
  if [ -f "$TARGET_FILE" ]; then
    printf 'Installed: %s\n' "$TARGET_FILE"
    if [ -f "$SOURCE_FILE" ]; then
      if cmp -s "$SOURCE_FILE" "$TARGET_FILE"; then
        printf 'Status: matches %s\n' "$SOURCE_FILE"
      else
        printf 'Status: differs from %s\n' "$SOURCE_FILE"
      fi
    fi
  else
    printf 'Not installed: %s\n' "$TARGET_FILE"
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
  -h|--help)
    usage
    ;;
  *)
    usage >&2
    exit 1
    ;;
esac
