#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
ls debs/*.deb >/dev/null
 dpkg-scanpackages -m debs /dev/null > Packages
 gzip -kf Packages
 bzip2 -kf Packages
 printf 'Origin: DeviceFake Pro\nLabel: DeviceFake Pro\nSuite: stable\nVersion: 1.0\nCodename: stable\nArchitectures: iphoneos-arm64\nComponents: main\nDescription: Local profile testing\n' > Release
