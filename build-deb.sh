#!/bin/sh
# Builds the .deb from this folder:  ./build-deb.sh   ->  build/mainuan-aparencia_<version>.deb
set -e
cd "$(dirname "$0")"
VERSION=$(sed -n 's/^Version: //p' DEBIAN/control)
STAGE=$(mktemp -d)
cp -a DEBIAN usr "$STAGE"/
find "$STAGE" -name __pycache__ -prune -exec rm -rf {} +
chmod 755 "$STAGE/DEBIAN/postinst" "$STAGE/DEBIAN/postrm" "$STAGE/usr/bin/mainuan-aparencia" "$STAGE/usr/lib/mainuan-aparencia/helper.py"
(cd "$STAGE" && find usr -type f -print0 | sort -z | xargs -0 md5sum > DEBIAN/md5sums)
mkdir -p build
dpkg-deb --root-owner-group -Zxz --build "$STAGE" "build/mainuan-aparencia_$(echo "$VERSION" | tr . _).deb"
rm -rf "$STAGE"
echo "build/mainuan-aparencia_$(echo "$VERSION" | tr . _).deb"
