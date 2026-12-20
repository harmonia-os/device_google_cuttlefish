pkgname=device-cuttlefish
pkgver=0.1
pkgrel=0
pkgdesc="Harmonia OS device tree for Cuttlefish virtual devices"
url="https://github.com/harmonia-os/harmonia-ports"
arch="x86_64"
license="Apache-2.0"
depends="harmonia-base"
options="!check"
source="
	cuttlefish.rc
	cf-smoketest
	"
builddir="$srcdir"

package() {
	install -Dm644 cuttlefish.rc "$pkgdir"/system/etc/init/cuttlefish.rc
	install -Dm755 cf-smoketest "$pkgdir"/system/bin/cf-smoketest
}

sha512sums="
3fec13eb4e92118d9523820de7e0f4bfa5aa6c22b5f8aa46b6b4c948eceed296d685d3cd728fa0c21cc42cc2e16290298846d96a1387b0d82da5fe9dbe0f2b3b  cuttlefish.rc
9415a412281edc1beaa566ad66924a230e894bb75289fba1178928b5063002f1b121845ef6e209d6c0a505aa004caa4db79366b138c7d1437ef65a322b217815  cf-smoketest
"
