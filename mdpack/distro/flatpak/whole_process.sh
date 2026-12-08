#!/bin/bash
# the build happens in flatpak-builder, run by pkg.sh
chmod +x /app/*.sh
/app/pkg.sh
