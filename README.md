<p align="center">
  <img src="assets/banner-es.png" alt="SBDeck - Stream Deck casero para tu PC" width="100%">
</p>

<p align="center">
  <b>Español</b> · <a href="README.en.md">English</a>
</p>

<p align="center">
  <a href="https://github.com/UlisesSB/SBDeck/releases/latest"><img src="https://img.shields.io/github/v/release/UlisesSB/SBDeck?style=flat-square&color=a77bff&label=versi%C3%B3n" alt="Última versión"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/licencia-MIT-a77bff?style=flat-square" alt="Licencia MIT"></a>
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-a77bff?style=flat-square&logo=windows&logoColor=white" alt="Windows 10 y 11">
  <img src="https://img.shields.io/badge/Python-3.12-d6c3ff?style=flat-square&logo=python&logoColor=white" alt="Python 3.12">
  <img src="https://img.shields.io/badge/Android-Fully%20Kiosk-d6c3ff?style=flat-square&logo=android&logoColor=white" alt="Android con Fully Kiosk">
</p>

**SBDeck** convierte cualquier tablet o celular Android viejo en un panel de botones para tu computadora. La tablet solo muestra una página web; un programa liviano que vive en la bandeja de Windows le manda los datos en vivo y ejecuta lo que tocás. Todo viaja por tu red local, sin cables.

La idea es que sea **liviano**: anda en una tablet de 1 GB de RAM, sin animaciones de más y sin nada que instalar en la tablet salvo un navegador.

<p align="center">
  <img src="assets/capturas/deck.png" alt="Botones de SBDeck con hora, música y sensores" width="100%">
</p>

| | |
|---|---|
| ![Modo Monitor](assets/capturas/monitor.png) | ![Modo Audio](assets/capturas/audio.png) |
| ![Modo Música](assets/capturas/musica.png) | ![Editor de botones](assets/capturas/editor.png) |

<div align="center">

### Apoya el proyecto

SBDeck es gratuito y de código abierto. Si te sirve, puedes ayudarme a seguir mejorándolo:

**Alias bancario (Argentina): `uarodriguez.wb`** &nbsp;&middot;&nbsp; Titular: Ulises Agustin Rodriguez

<sub>Cualquier aporte, grande o chico, se agradece. Una estrella en GitHub o reportar un error ayuda igual.</sub>

</div>

---

## Modos

| Modo | Qué muestra o hace |
|---|---|
| **Monitor** | FPS, 1 % bajo y tiempo por cuadro (MSI Afterburner), temperatura, uso, reloj, ventilador y consumo de CPU y GPU, VRAM, RAM, red y ping. Tocá un panel para cambiar el dato principal |
| **Audio** | Volumen y silencio por aplicación con su ícono real, vúmetros, espectro del micrófono y de lo que suena en la PC |
| **Deck** | Botones con páginas que se pasan con el dedo: abrir programas y enlaces, atajos de teclado, sonidos, comandos, micrófono, monitores y multimedia |
| **Música** | Lo que suena en Windows (YouTube Music, Spotify, etc.) con portada, barra de progreso y controles |
| **Tareas** | Lista de tareas que se guarda en la PC |
| **Reloj** | Hora, temporizador y atenuar pantalla para la noche |

Los botones se editan desde la tablet o desde el navegador de la PC, y podés elegir qué muestra cada uno: el **logo real** del programa o del sitio, un ícono en pixel art o letras.

Desde **Fondo** elegís un paisaje o subís una imagen tuya, y ajustás el oscurecido, la opacidad de los botones y el color. Se guarda en la PC, así que lo que cambiás en un dispositivo aparece en los demás.

## Cómo funciona

```mermaid
flowchart LR
    A["Tablet<br/>Fully Kiosk Browser"] -- "Wi‑Fi · WebSocket" --> B["PC con Windows<br/>sbdeck.py en la bandeja"]
    B -- "sensores, audio, música" --> A
    B --> C["Afterburner · audio de Windows<br/>programas · atajos · monitores"]
```

1. La PC sirve la página en `http://IP-DE-TU-PC:8765`.
2. La tablet la abre y queda conectada por WebSocket.
3. La PC le manda los datos en vivo; la tablet le manda los toques.
4. Tus botones, tareas y configuración se guardan en la PC.

## Requisitos

- **Windows 10 u 11** de 64 bits.
- **MSI Afterburner** con RivaTuner Statistics Server, para FPS y temperaturas.
- Una tablet o celular **Android** con **Fully Kiosk Browser**, en la misma red Wi‑Fi.

## Instalación en la PC

Bajá una de las dos desde [**Releases**](https://github.com/UlisesSB/SBDeck/releases/latest). No hace falta tener Python.

| Descarga | Para quién |
|---|---|
| `SBDeck_Setup_X.Y.Z.exe` | La recomendada. Instala SBDeck en tu usuario, sin pedir permisos de administrador, y puede abrirlo con Windows |
| `SBDeck_Portable_X.Y.Z.zip` | Descomprimila donde quieras y abrí `SBDeck.exe`. Guarda todo en su propia carpeta |

El programa no está firmado, así que Windows puede mostrar "Windows protegió su PC". Tocá *Más información → Ejecutar de todas formas*.

SBDeck queda en la bandeja del sistema, al lado del reloj.

<details>
<summary>Correrlo desde el código</summary>

```powershell
git clone https://github.com/UlisesSB/SBDeck.git
```

Hacé doble clic en `SBDeck.bat`. La primera vez tarda unos minutos porque prepara Python 3.12 y las librerías, y queda configurado para abrirse con Windows.

Para armar vos el instalador y la portable, con [Inno Setup 6](https://jrsoftware.org/isinfo.php) instalado:

```powershell
pip install -r requirements.txt pyinstaller
python instalador/armar.py
```

</details>

Después:

1. **Afterburner**: en *Configuración → Supervisión* activá *Framerate*, *Framerate 1% low*, *Frametime*, *GPU temperature*, *GPU usage*, *Memory usage*, *Fan speed*, *Power*, *CPU temperature*, *CPU clock* y *CPU power*. Dejalo abriéndose con Windows.
2. **Firewall**: la primera vez Windows pregunta. Permití **Redes privadas**.
3. **Router**: reservá la IP de la PC (*Reserva DHCP*) para que la dirección no cambie.

## La tablet

En **Fully Kiosk Browser**:

- *Start URL*: la dirección que muestra el ícono de SBDeck en la bandeja, por ejemplo `http://192.168.0.10:8765`.
- Para ver solo el deck: apagá **Show Action Bar**, **Show Status Bar** y **Show Navigation Bar**, y activá **Fullscreen Mode**. Las barras de Android aparecen solo si deslizás desde el borde.
- Activá también: mantener la pantalla encendida, orientación horizontal fija y abrir al encender la tablet.

## Uso

| Acción | Resultado |
|---|---|
| Doble clic en el ícono de la bandeja | Abre el deck en modo edición en el navegador de la PC |
| Pestaña de la izquierda en la tablet | Muestra los modos |
| *Deck → Editar* | Agrega, edita, mueve o borra botones y páginas |
| *Fondo* | Cambia el fondo, la opacidad y el color |
| *Elegir programa de la PC* | Lista tus programas y trae su logo real |
| Clic derecho en el ícono → *Buscar actualizaciones* | Se fija si salió una versión nueva |
| *Ajustes* (en la tablet) | Muestra qué parte falta configurar |

**Botones de monitores**: `solo-principal` deja encendido solo el monitor principal de Windows, el de la barra de tareas; `solo:2` deja solo `\\.\DISPLAY2`. Marcalo como interruptor: al volver a tocarlo se encienden los demás.

**Sonidos**: copiá el `.mp3` o `.wav` a la carpeta de sonidos (clic derecho en el ícono → *Abrir carpeta de sonidos*) y en el botón escribí el nombre del archivo.

**Discord**: en *Ajustes → Atajos de teclado* poné *Silenciar (alternar)* en `Ctrl+Shift+M` para el botón "Mute Discord".

**Portadas de música**: SBDeck usa la que comparte Windows. Si el programa que suena no comparte ninguna, busca el título y el artista en el catálogo público de iTunes. Es lo único que sale a internet sobre lo que escuchás, y se apaga poniendo `"buscar_portadas": false` en `config.json`.

**Tareas desde tus scripts**: `POST /api/tareas` con `{"t": "texto"}`.

## Actualizaciones

SBDeck se fija una vez por día si salió una versión nueva y avisa una sola vez, con una notificación de Windows y un punto en *Ajustes*. **No baja ni instala nada por su cuenta**: si la querés, clic derecho en el ícono → *Instalar SBDeck vX.Y.Z*.

- **Con el instalador**: baja la versión nueva, la instala y vuelve a abrirse.
- **Portable**: abre la página de descarga. Copiá tus carpetas `data` y `sonidos` a la nueva.
- **Con git**: hace `git pull`.

Para que no se fije nunca, poné `"avisar_actualizaciones": false` en `config.json`.

## Dónde están tus datos

Con el instalador, en `%APPDATA%\SBDeck`; se conservan al actualizar y al desinstalar. En la portable y desde el código, en la carpeta `data` de SBDeck.

**Si ya lo usabas con `SBDeck.bat`**: antes de abrir la versión instalada, copiá tus carpetas `data` y `sonidos` a `%APPDATA%\SBDeck`.

## Si algo no anda

- En la tablet, **Ajustes** muestra qué parte falta.
- Clic derecho en el ícono → *Ver registro* abre `sbdeck.log` con todos los mensajes.
- Si lo corrés desde el código, cerralo desde la bandeja y abrí `SBDeck-consola.bat` para verlos en vivo.

<details>
<summary>¿Por qué la página no está en GitHub Pages?</summary>

GitHub Pages sirve por `https`, y los navegadores no dejan que una página `https` se conecte a un servidor `ws://` sin certificado dentro de tu casa. Por eso la página la sirve la misma PC. El retardo es el mismo, porque los toques viajan solo por tu Wi‑Fi.

</details>

## Estructura del repositorio

```
SBDeck/
├── sbdeck.py               Programa de la PC: servidor, sensores, audio, música, acciones y bandeja
├── web/                    Página de la tablet (index.html y logos)
├── sonidos/                Sonidos de los botones
├── assets/                 Logo, banners, capturas e ícono
├── instalador/             armar.py genera el instalador y la portable
├── .github/workflows/      Publica cada versión en Releases
├── SBDeck.bat              Para correrlo desde el código: instala todo la primera vez y lo abre
├── SBDeck-consola.bat      Igual, mostrando los mensajes
├── requirements.txt
├── CHANGELOG.md
└── LICENSE
```

Al usarlo se crean `data/` (tus botones, tareas, fondo y configuración), `tools/` y `.venv/`, que no se suben al repositorio.

## Licencia

Distribuido bajo la licencia **MIT**: podés usarlo, modificarlo y compartirlo libremente, siempre que mantengas el aviso de copyright con el crédito al autor. Ver [LICENSE](LICENSE).

El logo y los banners de SBDeck son parte de la identidad del proyecto; si hacés un fork con otro nombre, usá los tuyos.

**De terceros**

- Fuentes bajo la SIL Open Font License 1.1: [Jersey 10](https://fonts.google.com/specimen/Jersey+10), incluida en la página, e [IBM Plex Sans](https://fonts.google.com/specimen/IBM+Plex+Sans), cargada desde Google Fonts. Los banners usan [Barlow Condensed](https://fonts.google.com/specimen/Barlow+Condensed) y [JetBrains Mono](https://fonts.google.com/specimen/JetBrains+Mono).
- [MultiMonitorTool](https://www.nirsoft.net/utils/multi_monitor_tool.html) de NirSoft (freeware). No se incluye: SBDeck lo baja de su sitio oficial la primera vez que usás un botón de monitores.
- Librerías de Python: aiohttp, psutil, NumPy, pycaw, comtypes, PyAudioWPatch, keyboard, Pillow, pystray, icoextract, pywin32 y PyWinRT, cada una bajo su propia licencia.
- MSI Afterburner, RivaTuner, Discord y demás nombres son marcas de sus dueños. SBDeck solo lee los datos que esos programas comparten.

## Autor

**Ulises Agustin Rodriguez**

- Portafolio: [uarodriguez.com](https://uarodriguez.com)
- GitHub: [@UlisesSB](https://github.com/UlisesSB)
- Contacto: [uarodriguez@computer.org](mailto:uarodriguez@computer.org)

<sub>Copyright © 2026 Ulises Agustin Rodriguez.</sub>
