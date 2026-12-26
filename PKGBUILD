pkgname=sourcecorearch-keyring
pkgver=2026.12.25
pkgrel=2
pkgdesc="SourceCoreArch / ArchLatam PGP keyring"
arch=('any')
url="https://github.com"
license=('GPL-3.0-or-later')
install=$pkgname.install
source=('sourcecorearch.gpg' 'sourcecorearch-trusted')
sha256sums=('SKIP' 'SKIP')

package() {
    install -Dm644 sourcecorearch.gpg "$pkgdir/usr/share/pacman/keyrings/sourcecorearch.gpg"
    install -Dm644 sourcecorearch-trusted "$pkgdir/usr/share/pacman/keyrings/sourcecorearch-trusted"
}
