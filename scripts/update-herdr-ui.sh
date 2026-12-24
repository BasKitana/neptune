#!/usr/bin/env bash
# Preserve existing shortcuts to the original updater.
exec bash "$(dirname "$0")/../installers/update-herdr-ui.sh" "$@"
