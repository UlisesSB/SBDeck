<p align="center">
  <img src="assets/banner-en.png" alt="SBDeck - A homemade Stream Deck for your PC" width="100%">
</p>

<p align="center">
  <a href="README.md">Español</a> · <b>English</b>
</p>

<p align="center">
  <a href="https://github.com/UlisesSB/SBDeck/releases/latest"><img src="https://img.shields.io/github/v/release/UlisesSB/SBDeck?style=flat-square&color=a77bff&label=version" alt="Latest version"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-a77bff?style=flat-square" alt="MIT License"></a>
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-a77bff?style=flat-square&logo=windows&logoColor=white" alt="Windows 10 and 11">
  <img src="https://img.shields.io/badge/Python-3.12-d6c3ff?style=flat-square&logo=python&logoColor=white" alt="Python 3.12">
  <img src="https://img.shields.io/badge/Android-Fully%20Kiosk-d6c3ff?style=flat-square&logo=android&logoColor=white" alt="Android with Fully Kiosk">
</p>

**SBDeck** turns any old Android tablet or phone into a button panel for your computer. The tablet only shows a web page; a lightweight program in the Windows tray sends it live data and runs whatever you tap. Everything stays on your local network, with no cables.

It is built to be **light**: it runs on a tablet with 1 GB of RAM, with no extra animations and nothing to install on the tablet except a browser. The interface is in Spanish.

<p align="center">
  <img src="assets/capturas/deck.png" alt="SBDeck buttons with clock, music and sensors" width="100%">
</p>

| | |
|---|---|
| ![Monitor mode](assets/capturas/monitor.png) | ![Audio mode](assets/capturas/audio.png) |
| ![Music mode](assets/capturas/musica.png) | ![Button editor](assets/capturas/editor.png) |

<div align="center">

### Support the project

SBDeck is free and open source. If it helps you, you can support its development:

**Bank alias (Argentina): `uarodriguez.wb`** &nbsp;&middot;&nbsp; Holder: Ulises Agustin Rodriguez

<sub>Any contribution, big or small, is appreciated. A GitHub star or a bug report helps too.</sub>

</div>

---

## Modes

| Mode | What it shows or does |
|---|---|
| **Monitor** | FPS, 1% low and frametime (MSI Afterburner), CPU and GPU temperature, load, clock, fan and power, VRAM, RAM, network and ping. Tap a panel to change its main reading |
| **Audio** | Per‑app volume and mute with real app icons, level meters, microphone and system output spectrum |
| **Deck** | Buttons in pages you swipe through: open apps and links, keyboard shortcuts, sounds, commands, microphone, monitors and media |
| **Music** | What is playing in Windows (YouTube Music, Spotify, etc.) with cover art, progress bar and controls |
| **Tasks** | A to‑do list stored on the PC |
| **Clock** | Time, timer and screen dimming for the night |

Buttons are edited from the tablet or from the PC's browser, and each one can show the **real logo** of the app or website, a pixel art icon or letters.

Under **Fondo** you can pick a landscape or upload your own image, and set dimming, button opacity and color. It is stored on the PC, so a change on one device shows up on the others.

## Requirements

- **Windows 10 or 11**, 64‑bit.
- **MSI Afterburner** with RivaTuner Statistics Server, for FPS and temperatures.
- An **Android** tablet or phone with **Fully Kiosk Browser**, on the same Wi‑Fi network.

## Install on the PC

Get one of these from [**Releases**](https://github.com/UlisesSB/SBDeck/releases/latest). Python is not required.

| Download | For |
|---|---|
| `SBDeck_Setup_X.Y.Z.exe` | Recommended. Installs SBDeck for your user, without administrator rights, and can start it with Windows |
| `SBDeck_Portable_X.Y.Z.zip` | Extract it anywhere and run `SBDeck.exe`. It keeps everything in its own folder |

The program is not signed, so Windows may show "Windows protected your PC". Click *More info → Run anyway*.

SBDeck stays in the system tray, next to the clock.

<details>
<summary>Run it from source</summary>

```powershell
git clone https://github.com/UlisesSB/SBDeck.git
```

Double‑click `SBDeck.bat`. The first run takes a few minutes while it sets up Python 3.12 and the libraries, and it will start with Windows from then on.

To build the installer and the portable version yourself, with [Inno Setup 6](https://jrsoftware.org/isinfo.php) installed:

```powershell
pip install -r requirements.txt pyinstaller
python instalador/armar.py
```

</details>

Then:

1. **Afterburner**: under *Settings → Monitoring* enable *Framerate*, *Framerate 1% low*, *Frametime*, *GPU temperature*, *GPU usage*, *Memory usage*, *Fan speed*, *Power*, *CPU temperature*, *CPU clock* and *CPU power*. Set it to start with Windows.
2. **Firewall**: Windows asks the first time. Allow **Private networks**.
3. **Router**: reserve the PC's IP (*DHCP reservation*) so the address never changes.

## The tablet

In **Fully Kiosk Browser**:

- *Start URL*: the address shown by the SBDeck tray icon, for example `http://192.168.0.10:8765`.
- To see only the deck: turn off **Show Action Bar**, **Show Status Bar** and **Show Navigation Bar**, and turn on **Fullscreen Mode**.
- Also enable: keep screen on, locked landscape orientation and start on boot.

## Usage

| Action | Result |
|---|---|
| Double‑click the tray icon | Opens the deck in edit mode in the PC's browser |
| Tab on the left edge of the tablet | Shows the modes |
| *Deck → Editar* | Add, edit, move or delete buttons and pages |
| *Fondo* | Change the background, opacity and color |
| *Elegir programa de la PC* | Lists your installed apps and fetches their real logo |
| Tray icon → *Buscar actualizaciones* | Checks whether there is a new version |
| *Ajustes* (tablet) | Shows what still needs setting up |

**Monitor buttons**: `solo-principal` keeps only the Windows primary monitor on; `solo:2` keeps only `\\.\DISPLAY2`. Make it a toggle: tapping it again turns the others back on.

**Sounds**: copy the `.mp3` or `.wav` into the sounds folder (tray icon → *Abrir carpeta de sonidos*) and type the file name in the button.

**Cover art**: SBDeck uses the one Windows shares. If the app that is playing shares none, it searches the title and artist in the public iTunes catalog. That is the only thing about what you listen to that leaves your network; turn it off with `"buscar_portadas": false` in `config.json`.

**Tasks from your scripts**: `POST /api/tareas` with `{"t": "text"}`.

## Updates

SBDeck checks once a day for a new version and tells you once, with a Windows notification and a dot next to *Ajustes*. **It never downloads or installs anything on its own**: if you want it, tray icon → *Instalar SBDeck vX.Y.Z*.

- **Installer**: downloads the new version, installs it and opens again.
- **Portable**: opens the download page. Copy your `data` and `sonidos` folders to the new one.
- **Git**: runs `git pull`.

To stop it from checking, set `"avisar_actualizaciones": false` in `config.json`.

## Where your data is

With the installer, in `%APPDATA%\SBDeck`; it is kept when you update or uninstall. For the portable version and from source, in SBDeck's `data` folder.

**If you were using `SBDeck.bat`**: before opening the installed version, copy your `data` and `sonidos` folders to `%APPDATA%\SBDeck`.

## Troubleshooting

- On the tablet, **Ajustes** shows what is missing.
- Tray icon → *Ver registro* opens `sbdeck.log` with every message.
- When running from source, quit it from the tray and run `SBDeck-consola.bat` to see them live.

## License

Released under the **MIT** license: you may use, modify and share it freely, as long as you keep the copyright notice crediting the author. See [LICENSE](LICENSE).

The SBDeck logo and banners are part of the project's identity; if you fork it under another name, please use your own.

**Third party**

- Fonts under the SIL Open Font License 1.1: [Jersey 10](https://fonts.google.com/specimen/Jersey+10), embedded in the page, and [IBM Plex Sans](https://fonts.google.com/specimen/IBM+Plex+Sans), loaded from Google Fonts. The banners use [Barlow Condensed](https://fonts.google.com/specimen/Barlow+Condensed) and [JetBrains Mono](https://fonts.google.com/specimen/JetBrains+Mono).
- [MultiMonitorTool](https://www.nirsoft.net/utils/multi_monitor_tool.html) by NirSoft (freeware). Not bundled: SBDeck downloads it from the official site the first time you use a monitor button.
- Python libraries: aiohttp, psutil, NumPy, pycaw, comtypes, PyAudioWPatch, keyboard, Pillow, pystray, icoextract, pywin32 and PyWinRT, each under its own license.
- MSI Afterburner, RivaTuner, Discord and other names are trademarks of their owners. SBDeck only reads the data those programs share.

## Author

**Ulises Agustin Rodriguez**

- Portfolio: [uarodriguez.com](https://uarodriguez.com)
- GitHub: [@UlisesSB](https://github.com/UlisesSB)
- Contact: [uarodriguez@computer.org](mailto:uarodriguez@computer.org)

<sub>Copyright © 2026 Ulises Agustin Rodriguez.</sub>
