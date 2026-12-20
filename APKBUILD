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
146796cfc49165c88baf88b2b23432c7241bc947f75bb2a9c04c08525f7bcf5701533c5435ff2ffc0a0fd5039909f352cf6307962d5e0ffeab607d7aaa9fe226  cuttlefish.rc
afde08cfca7fc49d324ef59d2076b8f102379dd5386d3fe9342a878fdb60f7f226981658363b975ecde255e55ad7329dfde7f955233d97465e0d6017c244024d  cf-smoketest
"
