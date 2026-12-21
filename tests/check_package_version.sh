#!/bin/sh
# Check an already-installed executable against the preview manifest version.
set -eu
if [ "$#" -ne 2 ] || [ -z "$2" ]; then
    echo "usage: sh tests/check_package_version.sh ./bin/voxel VERSION" >&2
    exit 2
fi
if ! report=$("$1" --version); then
    echo "could not run the installed Voxel executable" >&2
    exit 1
fi
actual=$(printf '%s\n' "$report" | sed -n 's/^voxel package version: //p')
if [ "$actual" != "$2" ]; then
    printf 'expected Voxel package version %s, got %s\n' "$2" "${actual:-<missing>}" >&2
    exit 1
fi
printf 'verified Voxel package version: %s\n' "$actual"
