#!/bin/bash
# Installs the bundle in a fresh container, its runtime from Flathub, then runs the test command
# in the sandbox: its first word is the command, its other words the arguments.
set -e
source /app/env.sh
dnf install -y flatpak
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install -y --noninteractive /app/${PKG_FILENAME}
if [ -n "${TEST_COMMAND}" ]; then
    set -- ${TEST_COMMAND}
    command=$1; shift
    flatpak run --command=${command} ${PKG_FLATPAK_ID} "$@"
fi
