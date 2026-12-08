#!/bin/bash
# Builds the flatpak described by /app/<id>.json (written by mdpack) from /app/src,
# its crates vendored first as flatpak-builder has no network, then exports it as a single-file
# bundle. The runtime, SDK and extensions are installed from Flathub in /cache, kept between builds.
set -e
source /app/env.sh
export FLATPAK_USER_DIR=/cache/flatpak CARGO_HOME=/cache/cargo-vendor
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

cd /app/src
mkdir -p .cargo
cargo vendor --locked vendor >> .cargo/config.toml

cd /app
flatpak-builder --user --install-deps-from=flathub --disable-rofiles-fuse --force-clean \
    --state-dir=/cache/flatpak-builder --repo=/app/flatpak/repo /app/flatpak/build /app/${PKG_FLATPAK_ID}.json
flatpak build-bundle /app/flatpak/repo /app/${PKG_FILENAME} ${PKG_FLATPAK_ID} \
    --runtime-repo=https://dl.flathub.org/repo/flathub.flatpakrepo
