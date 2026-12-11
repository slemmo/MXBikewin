#!/usr/bin/env python3
"""Makes the Windows icons from assets/icon/icon_1024.png. Run from the repo root.

* assets/icon/mx_bike.ico: embedded in MX Bike.exe (Explorer, taskbar, Start).
* assets/icon/window_{16,32,64}.rgba: raw RGBA for the game window's title bar.
"""
from PIL import Image

src = Image.open("assets/icon/icon_1024.png").convert("RGBA")
src.save("assets/icon/mx_bike.ico", sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])
for n in (16, 32, 64):
    open(f"assets/icon/window_{n}.rgba", "wb").write(src.resize((n, n), Image.LANCZOS).tobytes())
