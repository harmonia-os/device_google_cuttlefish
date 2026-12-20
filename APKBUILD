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
f931fc3c2ce978ffbb50e9df1e7e55f92024e72fe747979dcb9c70e789470af9dfab18e327b5dfa15ad61721fde218346b2fd06a0920ce60450a19f4a304fff6  cf-smoketest
"
