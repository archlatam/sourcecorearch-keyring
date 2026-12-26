pkgname=sourcecorearch-keyring
pkgver=2026.12.25
pkgrel=2
pkgdesc="SourceCoreArch / ArchLatam PGP keyring"
arch=('any')
url="https://github.com/archlatam/sourcecorearch-keyring"
license=('GPL-3.0-or-later')
install=$pkgname.install
source=('sourcecorearch.gpg' 'sourcecorearch-trusted')
sha256sums=('7664edcb10447634988096b4be2d77390eaef80fa1081f2e699844c183891b5f'
            'd6d8f81b3c9d8f8c637a3615cd7105b24bb5676ef3ee8f1cdb275cae07b63cc3')

package() {
    install -Dm644 sourcecorearch.gpg "$pkgdir/usr/share/pacman/keyrings/sourcecorearch.gpg"
    install -Dm644 sourcecorearch-trusted "$pkgdir/usr/share/pacman/keyrings/sourcecorearch-trusted"
}
