# Changelog

## 1.1.0 · 2026-12-31
- Instalador y versión portable para Windows: ya no hace falta tener Python.
- Interfaz nueva en pixel art, con páginas que se pasan con el dedo.
- Fondos: tres paisajes o una imagen tuya, con oscurecido, opacidad y color. Se guardan en la PC y llegan solos a la tablet.
- Monitor: tocá un panel para cambiar el dato principal. Suma ventilador, consumo en watts y uso por núcleo.
- Botones con ícono, logo real o letras, a elección.
- Música: la portada se vuelve a buscar varias veces cuando el navegador la manda tarde o deja la del tema anterior, y si no llega se busca por título y artista. Si hay varias cosas abiertas, muestra la que está sonando.
- Actualizaciones: SBDeck avisa una sola vez por versión y no baja nada hasta que elegís instalarla desde el ícono de la bandeja. Antes se actualizaba solo.
- Corregido: al reiniciarse por una actualización quedaba abierto el proceso anterior.

## 0.3.0 · 2026-10-26
- Nueva identidad: logo de Stream Deck en pixel art y banners para GitHub. Al iniciar, el deck "se enciende".
- Un solo `SBDeck.bat`: instala todo la primera vez (incluido Python con winget si falta) y después solo abre.
- Fondo mate con malla técnica y paneles mate.
- Nuevo modo **Tareas**, guardadas en la PC (reemplaza a Pantalla).
- Espectro de audio con PyAudioWPatch (loopback WASAPI) y aviso de error en pantalla.
- Portadas de música: reintentos cuando el navegador las manda tarde.
- Botón de monitores: deja el monitor principal de Windows (o `solo:N`) usando MultiMonitorTool.
- Configuración desde el navegador de la PC (doble clic en la bandeja).
- Actualizaciones automáticas con `git pull`; la tablet se recarga sola.
- Se abre solo con Windows desde la primera vez.
- Ajustes → Estado de la PC.

## 0.2.0 · 2026-10-25
- Programa de la PC en Python: sensores de MSI Afterburner, mezclador por aplicación, música de Windows, logos reales de programas y sitios.

## 0.1.0 · 2026-10-25
- Primera maqueta de la interfaz para la tablet.
