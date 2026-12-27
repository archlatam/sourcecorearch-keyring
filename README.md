# sourcecorearch-keyring

Llavero PGP del repositorio `core_repo` de SourceCoreArch.

**Huella de la clave:**

```
9269 6E34 80C5 88AA 04FE  F7DB D7BF 0FF5 DE13 5DDD
```

## Instalación en Arch Linux

Antes de instalar paquetes de `core_repo`, el sistema tiene que confiar en esta clave. El script `add-repo.sh` hace lo siguiente:

1. Descarga la clave pública y comprueba su huella.
2. La agrega y la firma localmente con `pacman-key`.
3. Agrega `core_repo` a `/etc/pacman.conf`.
4. Actualiza el sistema e instala `sourcecorearch-keyring`.

```bash
git clone https://github.com/archlatam/sourcecorearch-keyring.git
cd sourcecorearch-keyring
less add-repo.sh   # revisá el script antes de ejecutarlo
sudo bash add-repo.sh
```

## Licencia

GPL-3.0-or-later. Ver [LICENSE](LICENSE).
