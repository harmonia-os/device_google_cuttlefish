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
de487bcdf155f497bad46ee7467195a9653f07296c201db1b6607daf89e417ea7a7bdcbbc0ac52247d54f54ddcadba0765e6fc2633970f0b902d84e780b66f00  cf-smoketest
"
