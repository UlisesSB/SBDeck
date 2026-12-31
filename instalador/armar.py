"""Arma SBDeck para Windows: el instalador y la versión portable.

    pip install -r requirements.txt pyinstaller
    python instalador/armar.py

Los dos archivos quedan en dist/. Necesita Inno Setup 6 (https://jrsoftware.org/isinfo.php).
GitHub corre este mismo script para cada versión: ver .github/workflows/publicar.yml
"""
import os
import re
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DIST, WORK = ROOT / "dist", ROOT / "build"
APP = DIST / "SBDeck"
VERSION = re.search(r'^VERSION = "([\d.]+)"', (ROOT / "sbdeck.py").read_text(encoding="utf-8"), re.M)[1]

# PyInstaller no ve estas partes porque se cargan recién cuando hacen falta
HIDDEN = ["pystray._win32", "winrt.windows.foundation", "winrt.windows.foundation.collections", "winrt.windows.media",
          "winrt.windows.media.control", "winrt.windows.storage.streams"]


def inno():
    folders = [os.environ.get(v, "") for v in ("ProgramFiles(x86)", "ProgramFiles", "LOCALAPPDATA")]
    options = [os.environ.get("ISCC"), shutil.which("ISCC")]
    options += [Path(f) / sub / "ISCC.exe" for f in folders if f for sub in ("Inno Setup 6", "Programs/Inno Setup 6")]
    for p in options:
        if p and Path(p).exists():
            return str(p)
    sys.exit("No encontré Inno Setup 6. Bajalo de https://jrsoftware.org/isinfo.php")


def run(*cmd):
    print(">", *cmd, flush=True)
    subprocess.run([str(c) for c in cmd], check=True, cwd=ROOT)


def build():
    shutil.rmtree(APP, ignore_errors=True)
    args = ["--noconfirm", "--clean", "--windowed", "--noupx", "--name", "SBDeck", "--icon", ROOT / "assets/sbdeck.ico",
            "--distpath", DIST, "--workpath", WORK, "--specpath", WORK,
            "--add-data", f"{ROOT / 'web'}{os.pathsep}web", "--add-data", f"{ROOT / 'sonidos'}{os.pathsep}sonidos"]
    for h in HIDDEN:
        args += ["--hidden-import", h]
    run(sys.executable, "-m", "PyInstaller", *args, ROOT / "sbdeck.py")
    shutil.copy(ROOT / "LICENSE", APP / "LICENSE.txt")


def test():
    """Abre el programa ya armado y le pide que revise que no le falte nada."""
    out = WORK / "prueba.json"
    out.unlink(missing_ok=True)
    code = subprocess.run([str(APP / "SBDeck.exe"), "--probar", str(out)], timeout=120).returncode
    print(out.read_text(encoding="utf-8") if out.exists() else "El programa no llegó a escribir el resultado")
    if out.exists() and '"portada": false' in out.read_text(encoding="utf-8"):
        print("::warning::La lectura de portadas de Windows falló en la prueba; queda la búsqueda por internet")
    if code:
        sys.exit("SBDeck no pasó la prueba: no se publica")


def installer():
    run(inno(), "/Qp", f"/DAppVersion={VERSION}", ROOT / "instalador" / "SBDeck.iss")


def portable():
    with zipfile.ZipFile(DIST / f"SBDeck_Portable_{VERSION}.zip", "w", zipfile.ZIP_DEFLATED) as z:
        for f in sorted(APP.rglob("*")):
            z.write(f, Path("SBDeck") / f.relative_to(APP))
        z.writestr("SBDeck/portable.txt", "Mientras este archivo esté acá, SBDeck guarda todo en esta misma carpeta (data, sonidos y tools).\r\n")


def notes():
    """Los cambios de esta versión, sacados de CHANGELOG.md, para el texto de la release."""
    log = (ROOT / "CHANGELOG.md").read_text(encoding="utf-8")
    m = re.search(rf"^## {re.escape(VERSION)}\b.*?\n(.*?)(?=^## |\Z)", log, re.M | re.S)
    if not m:
        sys.exit(f"Falta la versión {VERSION} en CHANGELOG.md")
    (DIST / "notas.md").write_text(m[1].strip() + f"""

**Descargas**
- `SBDeck_Setup_{VERSION}.exe`: instalador. No pide permisos de administrador.
- `SBDeck_Portable_{VERSION}.zip`: descomprimir y abrir `SBDeck.exe`.
""", encoding="utf-8")


if __name__ == "__main__":
    tag = os.environ.get("TAG", "")
    if tag and tag != f"v{VERSION}":
        sys.exit(f"El tag es {tag} pero sbdeck.py dice {VERSION}: tienen que coincidir")
    DIST.mkdir(exist_ok=True)
    notes()
    build()
    if "--sin-prueba" not in sys.argv:
        test()
    installer()
    portable()
    print("Listo:", *(p.name for p in DIST.iterdir() if p.is_file()), sep="\n  ")
