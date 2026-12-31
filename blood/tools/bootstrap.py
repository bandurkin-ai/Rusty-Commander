#!/usr/bin/env python3
"""Установить официальный Blood 0.0.28 в игнорируемый каталог проекта (Linux x86-64)."""
import hashlib
import platform
import tarfile
import tempfile
import urllib.request
from pathlib import Path

VERSION = "0.0.28"
SHA256 = "6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b"
ARCHIVE = f"blood-{VERSION}-linux-x86_64.tar.gz"
URL = f"https://github.com/anomalyco/blood/releases/download/v{VERSION}/{ARCHIVE}"


def main():
    if (platform.system(), platform.machine()) != ("Linux", "x86_64"):
        raise SystemExit("Для этой платформы используйте официальный установщик Blood и BLOOD_BIN; см. README.md.")
    root = Path(__file__).resolve().parents[1] / ".toolchain"
    destination = root / f"blood-{VERSION}"
    if destination.exists():
        raise SystemExit(f"Каталог уже существует, проверьте установленную версию: {destination}")
    root.mkdir(exist_ok=True)
    # Временный каталог и извлечение находятся на одной файловой системе.
    with tempfile.TemporaryDirectory(prefix="install-", dir=root) as temporary:
        temporary = Path(temporary)
        archive = temporary / ARCHIVE
        urllib.request.urlretrieve(URL, archive)
        digest = hashlib.sha256(archive.read_bytes()).hexdigest()
        if digest != SHA256:
            raise SystemExit(f"SHA256 не совпадает: {digest}")
        install = temporary / "install"
        install.mkdir()
        with tarfile.open(archive) as package:
            package.extractall(install, filter="data")
        if not (install / "blood").is_file() or not (install / "std-store/sysroot.k2").is_file():
            raise SystemExit("Неожиданная структура официального архива")
        install.rename(destination)
    print(f"Установлен {destination}; для сборки также требуется Clang 16+.")


if __name__ == "__main__":
    main()
