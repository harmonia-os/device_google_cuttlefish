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
6bef0f5e232d374e100e33707f2cd8a9a20ebc7c6b5962d4899a2a2c36672aa8c25c5cb41bd12ca9876b00b14f01ef86bf801402a5176a55447c02d10fa6a643  cf-smoketest
"
