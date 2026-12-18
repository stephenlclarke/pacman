# Pacman Icon

The icon uses the actual [Pacman sprite](../arcade/pacman-right.png) embedded by the game. It preserves the original pixels and palette. The sprite is placed on the same black background used by the game so it stays clear on both light and dark README themes.

| File | Use |
| --- | --- |
| `../arcade/pacman-right.png` | Original in-game sprite and maintained source |
| `pacman.png` | 1024-pixel PNG, enlarged with nearest-neighbour scaling |
| `pacman.ico` | Windows icon with 16, 32, 48, 64, 128 and 256-pixel sizes |
| `pacman.icns` | macOS icon with standard and Retina sizes up to 1024 pixels |

The README displays the PNG at 200 pixels beside the project badges. ICO and ICNS are reusable artwork for application packaging; adding these files does not change an installed executable or create an app bundle.

Regenerate the binary files from the game sprite on macOS:

```sh
python3 scripts/generate_icon.py
```

The export requires `magick` from ImageMagick and macOS `iconutil`. All sizes use nearest-neighbour scaling to preserve the pixel artwork. If the game sprite changes, regenerate the exports together.
