<div align="center">

<a href="https://foxsensei001.github.io/LoveIwara/">
    <img src="../../assets/icon/launcher_icon_v2.png" alt="Love Iwara logo" title="Love Iwara" width="112"/>
</a>

# Love Iwara <sup>(2i)</sup>

### El cliente de Iwara de terceros, en todas partes

Una sola base de código → Android · Meta Quest · Windows · macOS · Linux · iOS

<a href="https://foxsensei001.github.io/LoveIwara/"><img src="https://img.shields.io/badge/Descargar%20la%20%C3%BAltima%20versi%C3%B3n-web-0877d2?style=for-the-badge&logo=github&logoColor=white" alt="Descargar la última versión"></a>
<a href="https://foxsensei001.github.io/LoveIwara/releases.html"><img src="https://img.shields.io/badge/Notas%20de%20versi%C3%B3n-todas%20las%20versiones-27303D?style=for-the-badge&logo=readme&logoColor=white" alt="Notas de versión"></a>
<a href="https://t.me/+ITH4CV6Z_sc2ZWVl"><img src="https://img.shields.io/badge/Telegram-grupo-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram"></a>

[![Latest release](https://img.shields.io/github/v/release/FoxSensei001/LoveIwara?label=release&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/FoxSensei001/LoveIwara/total?label=downloads&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara/releases)
[![GitHub stars](https://img.shields.io/github/stars/FoxSensei001/LoveIwara?label=stars&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara)
[![License: MITNC-1.1](https://img.shields.io/badge/License-MITNC--1.1-0877d2?labelColor=27303D)](../../LICENSE)
![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?style=flat&logo=flutter&logoColor=white)

[English](../../README.md) · [日本語](README_JA.md) · [简体中文](README_ZH.md) · [繁體中文](README_ZH_TW.md) · [한국어](README_KO.md) · [ภาษาไทย](README_TH.md) · [Bahasa Indonesia](README_ID.md) · [Tiếng Việt](README_VI.md) · **Español** · [Русский](README_RU.md) · [Français](README_FR.md) · [Deutsch](README_DE.md)

</div>

<br>

> [!IMPORTANT]
> **Restricciones de uso** — Este proyecto es únicamente para aprendizaje y referencia personal, y **no se recomienda su uso en producción**. **Queda estrictamente prohibida la promoción de este proyecto en cualquier plataforma pública.** Las infracciones pueden provocar que se detenga el mantenimiento y se elimine el repositorio.

> [!WARNING]
> **Descargo de responsabilidad** — Los desarrolladores no tienen ninguna afiliación con Iwara ni con sus proveedores de contenido. Esta aplicación no aloja **ningún** contenido propio.

## 📥 Descargar

**La [web](https://foxsensei001.github.io/LoveIwara/) elige el paquete adecuado para tu dispositivo**, y sus botones siempre apuntan a la última versión estable. También puedes elegirlo tú en [GitHub Releases](https://github.com/FoxSensei001/LoveIwara/releases/latest).

| Plataforma | Requisitos | Paquete | |
|:---|:---|:---|:---:|
| 🤖 **Android** | Android 7.0 o posterior | `arm64-v8a` · `armeabi-v7a` · `x86_64` · Universal `.apk` | [Descargar](https://foxsensei001.github.io/LoveIwara/#pf-android) |
| 🥽 **Meta Quest** | Horizon OS · versión específica para Quest | `quest-arm64-v8a.apk` | [Descargar](https://foxsensei001.github.io/LoveIwara/#pf-quest) |
| 📱 **iOS / iPadOS** | iOS / iPadOS 15 o posterior | `.ipa` (fírmalo tú mismo) | [Descargar](https://foxsensei001.github.io/LoveIwara/#pf-ios) |
| 💻 **macOS** | macOS 12 o posterior | `.dmg` | [Descargar](https://foxsensei001.github.io/LoveIwara/#pf-macos) |
| 🪟 **Windows** | Windows 10 / 11 · x64 | Instalador `.exe` | [Descargar](https://foxsensei001.github.io/LoveIwara/#pf-windows) |
| 🐧 **Linux** | x64 · poco probada | `.tar.gz` | [Descargar](https://foxsensei001.github.io/LoveIwara/#pf-linux) |

<details>
<summary><b>Cómo instalar</b></summary>

- **Android** — Descárgalo en el navegador y ábrelo. La primera vez, Android te pedirá permitir que el navegador «instale aplicaciones desconocidas»: acéptalo y vuelve atrás.
  - `arm64-v8a` — Casi cualquier móvil reciente
  - `armeabi-v7a` — Móviles antiguos de 32 bits y TV box
  - `x86_64` — Emuladores en PC, algunos Chromebook
  - Universal — ¿No estás seguro? Elige esta: solo pesa más
- **Meta Quest** — Activa el modo desarrollador en las gafas e instala con SideQuest o `adb install`. La versión normal de Android solo funciona como ventana plana, sin las funciones espaciales.
- **iOS / iPadOS** — El IPA no está firmado, así que no se puede instalar directamente. Instálalo con AltStore, SideStore u otra herramienta similar, que lo firma con tu propio ID de Apple.
- **macOS** — Abre el DMG y arrastra la app a Aplicaciones. Si en el primer arranque dice que no se puede verificar al desarrollador, ve a Ajustes del Sistema › Privacidad y seguridad y pulsa «Abrir igualmente».
- **Windows** — El instalador no está firmado, así que SmartScreen muestra «Windows protegió su PC»: pulsa «Más información › Ejecutar de todas formas». Los PC con el Control inteligente de aplicaciones (Smart App Control) activado bloquean sin más las apps sin firmar.
- **Linux** — Descomprime el archivo para obtener el tar.gz, extrae de él la carpeta `bundle` y ejecuta `i_iwara` dentro. No tenemos equipo de pruebas, así que informa de los problemas en GitHub.

</details>

## ✨ Qué hace

Explora, mira, comenta y colecciona: todo lo que haces en Iwara, en una app.

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/video_preview.png" alt="Un reproductor fluido">
      <h3>🎬 Un reproductor fluido</h3>
      Basado en libmpv: calidad, velocidad, vistas previas en la barra de progreso, marcas de tiempo clicables y «A continuación». Los vídeos VR180 / 360° se convierten en una ventana que puedes arrastrar en una pantalla plana.
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/vr_video.jpg" alt="Míralo en Meta Quest">
      <h3>🥽 Míralo en Meta Quest</h3>
      Una versión específica para Quest: toda la app vive en una sala espacial y los vídeos se reproducen en una pantalla cuya distancia, curvatura y formato controlas, con las manos o con el mando.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/search_result_page.png" alt="Búsqueda y filtros">
      <h3>🔍 Búsqueda y filtros</h3>
      Busca vídeos, galerías, publicaciones, usuarios y el foro con filtros detallados, y cambia entre iwara.tv e iwara.ai.
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/gallery_detail.png" alt="Galerías">
      <h3>🖼️ Galerías</h3>
      Zoom y desplazamiento fluidos, con ajuste de calidad.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/forum_page.png" alt="Comunidad">
      <h3>💬 Comunidad</h3>
      Publica y responde en el foro, comenta y gestiona mensajes y notificaciones dentro de la app.
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/local_page.png" alt="Local y descargas">
      <h3>📂 Local y descargas</h3>
      Descarga vídeos y galerías; los favoritos locales y el historial se quedan en tu dispositivo.
    </td>
  </tr>
</table>

| **🌍 12 idiomas de interfaz** | **🈯 Traducción** | **⭐ Favoritos locales** |
|:---|:---|:---|
| Incluidos los paneles espaciales de Quest. | Descripciones, comentarios, publicaciones y mensajes. | Carpetas personalizadas, filtro por etiqueta. |
| **💾 Copia de seguridad y restauración** | **🔒 Bloqueo de la aplicación** | **🖥️ Pensada también para el escritorio** |
| Exporta e importa ajustes e historial. | PIN o biometría. | Diseños adaptables, atajos, suelta un archivo para reproducirlo. |

> [!TIP]
> **¿Prefieres la web?** Si eres **creador de contenido**, o prefieres seguir usando el sitio de Iwara, prueba nuestra extensión de navegador **[Iwara Enhanced](https://github.com/FoxSensei001/iwara-enhanced)**. Incluye un sistema de gestión de contenido pensado para creadores (publicación por pasos, borradores, plantillas, etiquetas multilingües y un muro con todas tus obras), además de muchas mejoras en búsqueda, filtros, traducción, vista previa de tarjetas y más, y el sitio se sigue usando igual que siempre. [Descarga e instalación →](https://foxsensei001.github.io/iwara-enhanced/)

<details>
<summary><b>📋 Lista completa de funciones</b></summary>

### 🎥 Vídeo
- Reproducción fluida gracias a **media_kit** (libmpv)
- Selección de calidad · control de velocidad de reproducción (incluida una velocidad predeterminada/automática) · pantalla completa
- Miniaturas de **vista previa al buscar** al pasar el cursor o arrastrar la barra de progreso
- **Marcas de tiempo pulsables**: salta directamente a un momento concreto desde las marcas de tiempo resaltadas en descripciones y comentarios
- Panel de **"Continuar viendo"** + reproducción automática opcional al entrar en un vídeo
- Indicador de velocidad de carga en tiempo real
- **Visor panorámico en pantallas planas**: un archivo VR180 / 360° normalmente se muestra como dos mitades aplastadas; aquí obtienes una vista con las proporciones correctas que puedes arrastrar para mirar alrededor. Los archivos de Iwara no llevan ningún metadato esférico, así que el formato se adivina de forma heurística; corrígelo manualmente y la corrección se recordará para ese vídeo
- **"Distancia de visión"**: mantén pulsado para alejar o acercar la imagen (zoom de imagen para vídeo plano, campo de visión para panorámico)
- **Abrir en otra app**: envía el vídeo actual a MX Player / VLC, a un reproductor VR como Skybox o Pigasus, o a un reproductor externo personalizado en escritorio; prioriza un archivo local o ya descargado, con "copiar enlace" como alternativa
- Escritorio: **arrastra y suelta** archivos de vídeo locales sobre la ventana para reproducirlos al instante

### 🌐 Explorar y descubrir
- **Búsqueda** multicategoría: vídeos · galerías · publicaciones · usuarios · foros
- **Cambio de sitio** entre `iwara.tv` e `iwara.ai` en tiempo real
- Integración del feed de **noticias** (`news.iwara.tv`)
- Integración de la fuente de etiquetas de **Oreno3d** para un etiquetado de vídeo más completo
- Suscripciones, filtrado avanzado y diseños adaptables para escritorio/tablet

### 🖼️ Galería
- Navegación de imágenes con zoom y desplazamiento fluidos
- Visor de galería con ajustes de calidad

### 💬 Comunidad
- **Foro**: crear y editar hilos y respuestas
- **Publicaciones**: explorar y comentar
- **Comentarios**: explorar y responder
- **Mensajes privados**: explorar y responder
- **Notificaciones en la app**: explorar y responder

### 👤 Cuenta y compartir
- Autenticación de usuario, gestión de perfil, sistema de seguimiento
- **Compartir** vídeos / galerías / publicaciones / hilos / usuarios
- Transferencia de enlaces profundos en Android: al abrir un enlace de Iwara en otra app, vuelves directamente a 2i

### 🗂️ Datos locales y utilidades
- **Historial** (local): vídeos · galerías · publicaciones · foros
- **Favoritos locales** con carpetas de favoritos personalizadas
- **Descargas** *(beta)*: vídeos / galerías / archivos individuales, con rutas personalizadas (incluida tarjeta SD/TF externa en Android)
- **Copia de seguridad y restauración**: exportar/importar configuración e historial
- **Traducción** de descripciones, publicaciones, comentarios, foros, conversaciones y más
- **Bloqueo de la app** con PIN / biometría
- Opción "Recordar el último volumen" (PC)

### 🌍 Multilingüe
**UI disponible en 12 idiomas** — English · 简体中文 · 繁體中文 · 日本語 · 한국어 · ภาษาไทย · Bahasa Indonesia · Tiếng Việt · Español · Русский · Français · Deutsch — incluidos los paneles espaciales en Quest, que siguen el idioma de la app en lugar del del sistema. Los nombres de etiquetas de Iwara/Oreno3d están traducidos para un subconjunto menor de estos idiomas — ver [más abajo](#-internacionalización).

> ¿Has encontrado algo más? Hay más joyas ocultas por descubrir, y más en camino. ¿Tienes una idea? Abre un [Issue](https://github.com/FoxSensei001/LoveIwara/issues) o pásate por el [grupo de Telegram](https://t.me/+ITH4CV6Z_sc2ZWVl).

</details>

## 🥽 Meta Quest / VR

<table>
  <tr>
    <td width="50%"><img src="../imgs/vr_video.jpg" alt="La pantalla y su panel de control"></td>
    <td width="50%"><img src="../imgs/gallery_quest.jpg" alt="Una galería: un escenario más una tira de miniaturas"></td>
  </tr>
  <tr>
    <td align="center"><b>La pantalla y su panel de control</b></td>
    <td align="center"><b>Una galería: un escenario más una tira de miniaturas</b></td>
  </tr>
</table>

*Se distribuye como un APK `quest` independiente, construido sobre el Meta Spatial SDK. La compilación normal de Android no depende de él en absoluto y su `minSdk` se mantiene igual.*

**La app vive en un entorno espacial.** Al iniciarla desde el menú de inicio de Quest, entras directamente en un espacio inmersivo residente. Toda la app —navegación, búsqueda, comentarios, teclado en pantalla— flota ante ti como un panel 2D; nada se recorta. El panel está **ligeramente curvado** (un arco de 30°, aproximadamente un monitor de curvatura "3000R" en su anchura predeterminada de 1,6 m). Lo que es fijo es el arco, no el radio, así que la curva se ve igual sin importar cuánto amplíes o estreches la ventana.

<details>
<summary><b>Ventanas, pantalla, galería y controles</b></summary>

**Tres ventanas, un mismo conjunto de gestos.** El panel de la app, la pantalla y el panel de control tienen cada uno su propio marco: el gatillo de agarre arrastra una ventana por su cuerpo, los bordes la mueven y las esquinas la redimensionan en torno a su centro, y las ventanas siempre se orientan hacia ti. El tamaño y la posición se recuerdan. Nada aparece hasta que el seguimiento de cabeza se estabiliza, para que ninguna ventana aparezca en el lugar equivocado y luego salte.

**El reproductor se convierte en una pantalla en el espacio.** Al abrir un vídeo, la transición ocurre automáticamente (opcional).
- **Forma de la pantalla**: plana, o tres grados de curvatura. La distancia, el ancho y la relación de aspecto son ajustables y se recuerdan *por cada relación de aspecto*, así que al volver a un clip en 4:3 se restaura el diseño que configuraste para 4:3.
- **Formatos de vídeo**: 2D / 3D, side-by-side medio y completo, over-under medio y completo, equirrectangular 180° y 360°; se detectan automáticamente a partir del archivo y pueden corregirse a mano. EAC y fisheye se reconocen, se marcan como no compatibles y se ofrecen a un reproductor externo en su lugar.
- **Reproducción**: velocidad de 0,5×–3,0×, bucle, volumen, una vista previa de desplazamiento que muestra el tiempo objetivo y la diferencia, un indicador de búfer en la propia pantalla, además del reloj y la batería en el panel.
- **"Continuar viendo", dentro del espacio**: los mismos grupos de vídeos por secciones que en la app 2D (lista de orígenes, suscripciones, listas de reproducción, favoritos, descargas, ver más tarde), con portadas. Cambia de vídeo sin salir del espacio; el panel muestra un estado de carga y restaura el vídeo anterior si el siguiente no logra cargarse.
- **Gestión de enlaces que caducan**: los orígenes se renuevan antes de caducar, y un error 404 a mitad de reproducción activa una renovación y retoma desde donde te quedaste.
- **Escenas**: paso a través (passthrough) o vacío.

**Galería espacial.** Una galería se abre como un único escenario grande más una tira de miniaturas, de modo que un conjunto de decenas de imágenes —y los vídeos mezclados entre ellas— se mantiene como un solo objeto en lugar de decenas de capas. Presentación de diapositivas a 3 / 5 / 10 / 20 s, calidad estándar u original, y un arrastre lateral sobre el escenario para pasar de una a otra. Las imágenes en vertical se ajustan a un marco 16:9 para que una ilustración 9:16 no se imponga sobre ti.

**Manos o mandos.**
- *Manos*: el rayo y el pellizco oficiales. Un pellizco en cualquier punto fuera de los paneles activa o desactiva el panel de control.
- *Mandos*: A/X reproduce/pausa, B/Y cierra el panel o vuelve a la app, Menu abre los ajustes. El gatillo de agarre atrapa la pantalla sin necesidad de apuntar a ella. El stick desplaza hacia izquierda/derecha con aceleración (un toque son 5 s; mantenido, aumenta hasta 15 minutos por segundo) y empuja la pantalla más cerca o más lejos hacia arriba/abajo.
- Quitarse el visor pausa la reproducción y volver a ponérselo la reanuda; un recentrado del sistema vuelve a colocar todo delante de ti.

**El primer inicio comienza con una lección.** La guía inicial del visor no es la versión de pantalla táctil heredada ("pellizca para hacer zoom, mantén pulsado para la velocidad"); no hay ninguna imagen táctil en el espacio. En su lugar hay dos cursos, **vídeo espacial** y **galería espacial**: una ilustración de mando se anima fotograma a fotograma junto con sus botones y su stick, la pantalla, los paneles y los rayos se sitúan en su geometría real, y cada movimiento se muestra tanto para mandos como para manos desnudas. Con la opción del sistema "reducir movimiento" activada, se dibuja en su lugar un único fotograma estático informativo. Se puede volver a reproducir en cualquier momento desde los ajustes.

</details>

## 📸 Más capturas de pantalla

<p align="center"><img src="../imgs/home_screen.png" alt="Love Iwara" width="860"></p>

| | |
|:---:|:---:|
|<img src="../imgs/gallery.png" alt="Gallery list" width="420">|<img src="../imgs/search_page.png" alt="Search" width="420">|
|<img src="../imgs/sub_page.png" alt="Subscriptions" width="420">|<img src="../imgs/thread_detail.png" alt="Thread detail" width="420">|
|<img src="../imgs/user_detail_page.png" alt="Profile" width="420">|<img src="../imgs/settings_page.png" alt="Theme settings" width="420">|

## ❓ Preguntas

<details>
<summary><b>¿Es gratis? ¿Es oficial?</b></summary>

Gratis, con el código fuente disponible bajo MITNC-1.1. Es un cliente comunitario no oficial, sin relación con Iwara, y no aloja ningún contenido.

</details>

<details>
<summary><b>¿Recopila mis datos?</b></summary>

No. La app no incluye analíticas ni informes de fallos. Solo se conecta para cargar el contenido de Iwara y para las funciones que uses: comprobación de actualizaciones (GitHub), diccionario de etiquetas (jsDelivr), traducción (el servicio que elijas), etiquetas de Oreno3d, etc. El historial, los favoritos y las descargas se quedan en tu dispositivo.

</details>

<details>
<summary><b>¿Cómo actualizo?</b></summary>

Por defecto, la app busca una versión nueva cada 24 horas (puedes desactivarlo en los ajustes), o puedes comprobarlo a mano en «Acerca de». Si hay una, descarga el paquete nuevo e instálalo sobre el anterior.

[Notas de la versión →](https://foxsensei001.github.io/LoveIwara/releases.html)

</details>

<details>
<summary><b>¿Por qué me avisa mi sistema?</b></summary>

Los paquetes no se distribuyen por una tienda de apps ni están firmados con un certificado comercial, así que Android, Windows y macOS avisan una vez. Se compilan con GitHub Actions a partir del código fuente público: compruébalos en la página de versiones.

[GitHub Releases →](https://github.com/FoxSensei001/LoveIwara/releases)

</details>

## 🛠️ Desarrollo

> [!NOTE]
> Esto empezó como un proyecto de aprendizaje: mi primer intento de crear una app multiplataforma con Flutter. Puede que parte del código no esté perfectamente pulido, pero se mantiene activamente y está repleto de funciones. Si tú también estás aprendiendo Flutter, espero que podamos crecer juntos. ¡Los PR y comentarios siempre son bienvenidos!

### 🧰 Stack tecnológico

| Área | Librería |
|---|---|
| Framework | **Flutter** + Dart |
| Gestión de estado | **GetX** (`get`) |
| Enrutamiento | **go_router** |
| Red | **Dio** (+ interceptores CookieJar / Cloudflare) |
| Vídeo | **media_kit** (libmpv) |
| Persistencia | **sqlite3** · **get_storage** · **flutter_secure_storage** |
| i18n | **slang** |
| Shell de escritorio | **window_manager** (barra de título personalizada, arrastrar y soltar) |

### 🚀 Inicio rápido

```bash
# 1. Clonar
git clone https://github.com/FoxSensei001/LoveIwara.git
cd LoveIwara

# 2. Verifica tu toolchain
flutter doctor

# 3. Instala las dependencias
flutter pub get

# 4. Ejecutar (selecciona automáticamente un dispositivo conectado)
flutter run --flavor standard   # Android requiere un flavor — ver la nota más abajo
# …o especifica una plataforma (escritorio/iOS no necesitan flavor):
flutter run -d windows   # macos / linux / ios
```

> [!IMPORTANT]
> **Android se distribuye con dos flavors de producto.** `standard` es la compilación normal para teléfonos/tablets (`minSdk 24`,
> todas las ABI); `quest` es la compilación para Meta Quest / Horizon OS (`minSdk 34`, solo arm64, incluye
> ~50 MB del Meta Spatial SDK). Una vez que existen flavors, AGP ya no tiene una variante "sin flavor", así que
> **todo comando `flutter run` / `flutter build` en Android debe incluir `--flavor`**; un comando sin él falla directamente.

> [!TIP]
> Después de editar cualquier `lib/i18n/*.i18n.yaml`, regenera las cadenas de localización con `dart run slang`.
> Consulta [`pubspec.yaml`](../../pubspec.yaml) para ver la lista completa de dependencias — algunos paquetes requieren pasos de configuración adicionales.

<details>
<summary><b>🛠️ Configuración completa del entorno de desarrollo</b></summary>

### Requisitos previos
- Flutter SDK (se recomienda la última versión estable) · Dart SDK · Git
- IDE recomendado: Android Studio / VS Code / Cursor + plugin de Flutter

### Requisitos específicos por plataforma

**Windows**
- Windows 10+ (64 bits), Visual Studio 2022+, Windows 10 SDK
```bash
flutter doctor -v
```

**macOS**
- macOS más reciente + Xcode + CocoaPods
```bash
sudo gem install cocoapods
```

**Linux**
```bash
# Ubuntu/Debian
sudo apt-get install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev
# Fedora
sudo dnf install clang cmake ninja-build gtk3-devel
```

**Android** — Android Studio + Android SDK + emulador/dispositivo
**iOS** — Xcode + simulador/dispositivo + cuenta de Apple Developer (para publicar)

### Compilar binarios de release
```bash
flutter build apk --release --flavor standard         # APK de Android (teléfonos / tablets)
flutter build appbundle --release --flavor standard   # AAB de Android
flutter build apk --release --flavor quest --target-platform android-arm64   # APK de Meta Quest
flutter build ios --release          # iOS
flutter build windows --release      # Windows
flutter build macos --release        # macOS
flutter build linux --release        # Linux
```

### Comandos útiles
```bash
dart run slang     # regenerar cadenas i18n
flutter analyze    # lint
flutter test       # ejecutar tests
flutter clean      # limpiar la caché de compilación
flutter devices    # listar dispositivos conectados
```

### Solución de problemas
```bash
# Conflictos de dependencias
flutter pub cache repair && flutter clean && flutter pub get
# Emulador
flutter emulators && flutter emulators --launch <emulator_id>
```

### Capturas de pantalla
Las capturas usan datos de ejemplo e imágenes de muestra. [Regenerar las capturas](../imgs/README.md).

</details>

<details>
<summary><b>🔐 Configuración de firma en Android</b></summary>

Para compilar un APK de release firmado:

**1. Genera un keystore** (ejecuta dentro de `android/app`):
```bash
keytool -genkeypair -v -keystore keystore.jks -alias <your_key_alias> -keyalg RSA -keysize 2048 -validity 10000
```
Asegúrate de que `keystore.jks` termine dentro de `android/app`.

**2. Configura la firma** en `android/app/build.gradle`:
```groovy
signingConfigs {
    release {
        storeFile file("keystore.jks")
        storePassword System.getenv("KEYSTORE_PASSWORD") ?: project.findProperty("MY_KEYSTORE_PASSWORD")
        keyAlias System.getenv("KEY_ALIAS") ?: project.findProperty("MY_KEY_ALIAS")
        keyPassword System.getenv("KEY_PASSWORD") ?: project.findProperty("MY_KEY_PASSWORD")
    }
}
```
Y añade los marcadores de posición en `android/gradle.properties`:
```properties
MY_KEYSTORE_PASSWORD=${KEYSTORE_PASSWORD}
MY_KEY_ALIAS=${KEY_ALIAS}
MY_KEY_PASSWORD=${KEY_PASSWORD}
```

**3. GitHub Actions** — añade los Secrets del repositorio: `KEYSTORE_BASE64` (base64 de `keystore.jks`), `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`. Luego, en `.github/workflows/build.yml`:
```yaml
env:
  KEYSTORE_PASSWORD: ${{ secrets.KEYSTORE_PASSWORD }}
  KEY_ALIAS: ${{ secrets.KEY_ALIAS }}
  KEY_PASSWORD: ${{ secrets.KEY_PASSWORD }}

steps:
  - name: Setup Keystore
    run: |
      echo "${{ secrets.KEYSTORE_BASE64 }}" | base64 --decode > android/app/keystore.jks
    shell: bash
```

**4. Compilar** — `flutter build apk --release --flavor standard` → el resultado queda en `build/app/outputs/flutter-apk/app-standard-release.apk`. Para la compilación de Quest, `flutter build apk --release --flavor quest --target-platform android-arm64` → `app-arm64-v8a-quest-release.apk`.

</details>

### 🗺️ Hoja de ruta

**El soporte para Quest ya está aquí** — ver [Meta Quest / VR](#-meta-quest--vr) más arriba. Se distribuye como su propio APK, generado por su propio trabajo de CI, y la compilación normal de Android no se ve afectada.

Lo que sigue pendiente en el lado del visor:

- La liberación de memoria de GPU para los paneles espaciales aún no es eficaz.
- La escena espacial comparte el hilo principal con Flutter; el coste por fotograma de esto nunca se ha medido.
- El panel de la app está basado en Activity y debería migrarse a un panel basado en View, que la guía oficial considera la opción más ligera.
- Las proyecciones EAC y fisheye se detectan, pero se derivan a un reproductor externo en lugar de renderizarse.

Aparte de eso: las descargas siguen marcadas como beta, y Linux se compila pero no se ha probado por falta de un equipo de pruebas.

## 🌍 Internacionalización

La interfaz ya está disponible en **12 idiomas**; las traducciones son en su mayoría generadas por máquina, salvo los cuatro originales (English / 简体中文 / 繁體中文 / 日本語), que han sido revisados por humanos. Si quieres ayudar a mejorar una traducción, empieza por la plantilla en chino simplificado: [`lib/i18n/zh-CN.i18n.yaml`](../../lib/i18n/zh-CN.i18n.yaml), y luego ejecuta `dart run slang`. Consulta **[`docs/i18n/README.md`](../i18n/README.md)** (en chino) para ver el estado completo por idioma y los comandos de mantenimiento.

<details>
<summary><b>🏷️ Localización de etiquetas de Iwara</b></summary>

Las etiquetas originales de Iwara son claves con aspecto de inglés (por ejemplo, `mother`, `blue_archive`). La app incluye un diccionario mantenido por la comunidad que asigna a cada etiqueta una traducción en **chino simplificado / chino tradicional / japonés / inglés**, de modo que las etiquetas se muestran en tu idioma actual en las páginas de detalle, la búsqueda y la página de lista de etiquetas.

Cómo funciona:

- **Diccionario**: se encuentra en [`tool/data/iwara_tags/`](../../tool/data/iwara_tags/). La app usa el archivo combinado y minificado [`iwara_tags.min.json`](../../tool/data/iwara_tags/iwara_tags.min.json).
- **Distribución**: se incluye como respaldo sin conexión (`assets/data/iwara_tags.min.json`) y se actualiza en caliente desde la CDN de jsDelivr, de modo que la redacción puede mejorar **sin publicar una nueva versión de la app**.
- **Dentro de la app**: los chips de etiquetas muestran el nombre localizado. En la tarjeta de etiquetas de la página de detalle, la fila de expandir/contraer tiene un botón de icono para alternar entre **clave original ⇄ traducción**; mantener pulsado o hacer clic derecho en una etiqueta (o tocar el título de la etiqueta en la página de lista de etiquetas) abre un diálogo con la traducción y la clave original, botones de copiar y un enlace para enviar comentarios.

Se trata de traducciones hechas con el mayor esfuerzo posible de más de 2600 términos de ACG / Vtuber / NSFW, y pueden contener errores.

> **¿Has detectado una traducción incorrecta o poco natural?** Repórtala en el issue dedicado: **https://github.com/FoxSensei001/LoveIwara/issues/98** (el diálogo de etiquetas dentro de la app también enlaza aquí).

**Contribuir con una corrección** (para mantenedores/colaboradores):

1. Edita el archivo legible [`iwara_tags_localized.json`](../../tool/data/iwara_tags/iwara_tags_localized.json) (por cada etiqueta, `zh-CN` / `zh-TW` / `ja` / `en`).
2. Regenera el artefacto combinado y el asset incluido: `dart run tool/data/iwara_tags/build_localized_min.dart`.
3. Haz commit tanto del origen como del `iwara_tags.min.json` generado (ver [`tool/data/iwara_tags/README.md`](../../tool/data/iwara_tags/README.md)).

Los metadatos de terceros de **Oreno3d** (obras originales / personajes / etiquetas) se localizan de la misma manera: el diccionario está en [`tool/data/oreno3d_tags/`](../../tool/data/oreno3d_tags/), como asset incluido + CDN de jsDelivr, y se muestra en tu idioma actual en la página de detalle del vídeo y en las tarjetas de búsqueda.

> [!NOTE]
> Ambos diccionarios de etiquetas anteriores se mantienen **únicamente para zh-CN / zh-TW / ja / en**; *no* se han ampliado a los otros 8 idiomas de la interfaz (ko / th / id / vi / es / ru / fr / de). Se trata de más de 2600 términos de ACG / Vtuber / jerga dōjin que dependen de expresiones propias de la subcultura en lugar de una traducción literal; ampliar la traducción automática a 12 idiomas sin que nadie pueda revisar el resultado corre el riesgo de dejar etiquetas mal traducidas que nadie detecte. En los idiomas de interfaz fuera de esos cuatro, las etiquetas no se traducen a ese idioma: en su lugar, recurren al nombre en **inglés** del diccionario (por ejemplo, `mother` → `Mother`). Solo una etiqueta que falte por completo en el diccionario recae en su clave original, y eso ocurre independientemente del idioma de la interfaz. Detalles y motivos: [`docs/i18n/README.md`](../i18n/README.md).

</details>

## 🙏 Agradecimientos

Este proyecto se inspiró y aprendió muchas buenas prácticas de estos excelentes repositorios:

<div align="center">

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/iwrqk/iwrqk">
        <img src="https://opengraph.githubassets.com/1/iwrqk/iwrqk" alt="iwrqk/iwrqk" style="width: 100%; max-width: 500px;">
      </a>
      <br />
      <b>iwrqk/iwrqk</b> — Excelente cliente de Iwara implementado en Flutter
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/wgh136/PicaComic">
        <img src="https://opengraph.githubassets.com/1/wgh136/PicaComic" alt="wgh136/PicaComic" style="width: 100%; max-width: 500px;">
      </a>
      <br />
      <b>wgh136/PicaComic</b> — Aplicación de cómics en Flutter bien estructurada
    </td>
  </tr>
</table>

</div>

### Colaboradores

¡Gracias a todos los que han contribuido! 🎉

<div align="center">

<a href="https://github.com/FoxSensei001/LoveIwara/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=FoxSensei001/LoveIwara&max=100" alt="Contributors" />
</a>

</div>

## 🤝 Contribuir

¡Los pull requests son bienvenidos! Para cambios importantes, abre primero un issue para discutir qué te gustaría cambiar. Antes de reportar un nuevo issue, revisa los [issues](https://github.com/FoxSensei001/LoveIwara/issues) existentes. ¿Tienes preguntas? Únete a nuestro [grupo de Telegram](https://t.me/+ITH4CV6Z_sc2ZWVl).

## 💬 Comunidad

Únete a nosotros en Telegram: **[Haz clic aquí para unirte al grupo](https://t.me/+ITH4CV6Z_sc2ZWVl)**.

---

<div align="center">

**[Web](https://foxsensei001.github.io/LoveIwara/)** · **[Notas de la versión](https://foxsensei001.github.io/LoveIwara/releases.html)** · **[Releases](https://github.com/FoxSensei001/LoveIwara/releases)** · **[Issues](https://github.com/FoxSensei001/LoveIwara/issues)** · **[Telegram](https://t.me/+ITH4CV6Z_sc2ZWVl)**

Hecho con ❤️ y Flutter · Este es un cliente hecho por fans — apoya al Iwara oficial.

</div>
