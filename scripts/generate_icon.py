"""Export Pacman's actual in-game sprite to PNG, Windows ICO and macOS ICNS.

Run on macOS with ImageMagick (magick) and iconutil.
The embedded game sprite is the source. Nearest-neighbour scaling preserves
the original pixels, palette and black arcade background.
"""

from pathlib import Path
import shutil
import subprocess
import tempfile


def main() -> None:
    root = Path(__file__).resolve().parent.parent
    icons = root / "assets" / "icons"
    for command in ("magick", "iconutil"):
        if shutil.which(command) is None:
            raise SystemExit(f"Required icon export tool is missing: {command}")
    source = root / "assets" / "arcade" / "pacman-right.png"
    png = icons / "pacman.png"
    subprocess.run(
        ["magick", str(source), "-background", "black", "-alpha", "remove", "-alpha", "off",
         "-sample", "1024x1024", str(png)], check=True,
    )
    subprocess.run(
        ["magick", str(png), "-filter", "point", "-define",
         "icon:auto-resize=256,128,64,48,32,16", str(icons / "pacman.ico")], check=True,
    )
    with tempfile.TemporaryDirectory(prefix="pacman-icon-") as directory:
        iconset = Path(directory) / "pacman.iconset"
        iconset.mkdir()
        for size in (16, 32, 128, 256, 512):
            for scale in (1, 2):
                suffix = "@2x" if scale == 2 else ""
                pixels = size * scale
                output = iconset / f"icon_{size}x{size}{suffix}.png"
                subprocess.run(
                    ["magick", str(png), "-sample", f"{pixels}x{pixels}", str(output)],
                    check=True,
                )
        subprocess.run(
            ["iconutil", "--convert", "icns", "--output", str(icons / "pacman.icns"),
             str(iconset)], check=True,
        )
    print("Exported assets/icons/pacman.png, pacman.ico and pacman.icns")


if __name__ == "__main__":
    main()
