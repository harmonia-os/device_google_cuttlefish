pkgname=device-cuttlefish
pkgver=0.1
pkgrel=0
pkgdesc="Harmonia OS device tree for Cuttlefish virtual devices"
url="https://github.com/harmonia-os/device_google_cuttlefish"
arch="x86_64"
license="Apache-2.0"
depends="harmonia-base"
options="!check"
source=""
builddir="$srcdir"

package() {
	install -Dm644 "$startdir/rootdir/etc/init.cuttlefish.rc" "$pkgdir/system/etc/init/cuttlefish.rc"
	install -Dm755 "$startdir/tests/cf-smoketest" "$pkgdir/system/bin/cf-smoketest"
}
