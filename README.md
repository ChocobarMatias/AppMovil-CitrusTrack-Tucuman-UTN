# 🍊 CitrusTrack Mobile - UTN FRT# AppMovil CitrusTrack (Tucumán - UTN)



> Aplicación móvil para trazabilidad de cajas de naranjas en TucumánEste repositorio contiene el esqueleto para iniciar una aplicación móvil en Flutter (Dart) que consume una API backend hecha en Node.js.



## 📋 Descripción## Objetivo

Crear una app Flutter que consuma endpoints REST de una API Node. Este README contiene los pasos de instalación, configuración y ejecución tanto para el backend Node como para la app Flutter.

**CitrusTrack Mobile** es una aplicación Flutter desarrollada para la **Universidad Tecnológica Nacional - Facultad Regional Tucumán (UTN FRT)** que permite el seguimiento en tiempo real de cajas de naranjas desde la recolección hasta la entrega.

---

### 🎯 Funcionalidades Principales

## Requisitos (Windows)

- ✅ **Autenticación**: Login seguro con JWT- Git

- 📸 **Escáner QR**: Registro de cajas mediante código QR- PowerShell (v5+)

- 📍 **Geolocalización**: Tracking GPS en tiempo real- Flutter SDK (estable)

- 🚛 **Gestión de Viajes**: Control de rutas y entregas- Android Studio (para emuladores) o un dispositivo físico

- 🔔 **Alertas en Tiempo Real**: WebSocket para notificaciones instantáneas- Node.js (para correr la API)

- 📊 **Dashboard**: Visualización de estadísticas

### Comandos básicos en PowerShell

---```powershell

# Verificar Flutter instalado

## 🛠️ Tecnologías Utilizadasflutter --version

# Ejecutar diagnóstico

- **Flutter** 3.35.7 (Dart 3.9.2)flutter doctor

- **Provider** (State Management)```

- **Dio** (HTTP Client)

- **WebSocket** (Comunicación en tiempo real)## Crear el proyecto Flutter (opcional)

- **Geolocator** (GPS)Si quieres crear el proyecto desde cero en la carpeta actual:

- **QR Code Scanner** (Escaneo de códigos QR)

- **Flutter Secure Storage** (Almacenamiento seguro)```powershell

- **JWT Decoder** (Autenticación)cd "c:\Users\Matia\OneDrive\Escritorio\Tecnicatura en Programacion\Proyectos-Programacion\appmovil - citrustrack-Tucuman-UTN\AppMovil-CitrusTrack-Tucuman-UTN"

flutter create .

---```



## 📦 Instalación y Configuración> Nota: Si ya has creado el proyecto con `flutter create`, puedes omitir este paso y usar los archivos en `lib/` incluidos aquí.



### Prerequisitos## Dependencias principales

Edita `pubspec.yaml` e incluye:

- ✅ Flutter SDK 3.0+ ([Instalación](https://docs.flutter.dev/get-started/install))- http: para llamadas HTTP

- ✅ Android Studio / Visual Studio Code- opcional: flutter_dotenv para variables de entorno

- ✅ Emulador Android o dispositivo físico

- ✅ Backend Node.js corriendo (puerto 8000)Ejecuta:



### 1️⃣ Clonar el repositorio```powershell

flutter pub get

```powershell```

git clone https://github.com/ChocobarMatias/AppMovil-CitrusTrack-Tucuman-UTN.git

cd AppMovil-CitrusTrack-Tucuman-UTN/citrus_track_mobile## Configuración de la API (development)

```- Si ejecutas la API Node en la misma máquina y usas el emulador de Android, apunta la base URL a `http://10.0.2.2:3000` (Android emulator -> host).

- Para iOS simulator usa `http://localhost:3000`.

### 2️⃣ Instalar dependencias

El valor por defecto en `lib/config.dart` es `http://10.0.2.2:3000`.

```powershell

flutter pub get## Ejecutar la API Node (ejemplo)

``````powershell

cd path\to\node-api

### 3️⃣ Configurar URL del backendnpm install

npm start

Edita el archivo `lib/config/config.dart`:# o

node index.js

```dart```

class Config {

  // Para emulador Android## Ejecutar la app Flutter

  static const String baseUrl = 'http://10.0.2.2:8000';1. Levanta un emulador Android desde Android Studio o conecta un dispositivo.

  2. En la raíz del proyecto Flutter:

  // Para dispositivo físico (cambiar por tu IP local)

  // static const String baseUrl = 'http://192.168.1.100:8000';```powershell

}flutter pub get

```flutter devices   # para ver dispositivos/emuladores

flutter run

### 4️⃣ Ejecutar la aplicación```



**En emulador:**## Notas sobre CORS

```powershellSi tu API Node está detrás de un servidor o cors está deshabilitado, habilita CORS en el backend (ej. `cors` middleware en Express) durante desarrollo:

flutter run

``````js

const cors = require('cors');

**En dispositivo físico:**app.use(cors());

```powershell```

flutter run -d <device-id>

# Ver dispositivos disponibles: flutter devices## Mejores prácticas (siguientes pasos)

```- Para entornos, usa `flutter_dotenv` o flavors de Flutter.

- Implementa manejo de errores y retry en `ApiService`.

---- Agrega tests unitarios para servicios y widgets.



## 📂 Estructura del Proyecto---



```### Archivos añadidos (esqueleto)

citrus_track_mobile/- `pubspec.yaml` – dependencias mínimas

├── lib/- `lib/main.dart` – app de ejemplo

│   ├── main.dart                  # Entry point- `lib/services/api_service.dart` – servicio para llamar la API

│   ├── config/- `lib/config.dart` – configuración de la base URL

│   │   └── config.dart            # Configuración global

│   ├── models/Si querés, puedo generar también un `README` en español más detallado con screenshots o scripts para Windows.

│   │   ├── usuario.dart           # Modelo Usuario
│   │   ├── caja.dart              # Modelo Caja
│   │   └── viaje.dart             # Modelo Viaje
│   ├── providers/
│   │   └── user_provider.dart     # State Management
│   ├── screens/
│   │   ├── login_screen.dart      # Pantalla Login
│   │   ├── home_screen.dart       # Dashboard
│   │   ├── qr_scanner_screen.dart # Escáner QR
│   │   ├── viaje_screen.dart      # Gestión de Viajes
│   │   └── alertas_screen.dart    # Notificaciones
│   ├── services/
│   │   ├── api_service.dart       # API REST Client
│   │   ├── auth_service.dart      # Autenticación
│   │   └── websocket_service.dart # WebSocket
│   └── widgets/
│       ├── boton_principal.dart   # Botón personalizado
│       └── alerta_card.dart       # Card de alertas
├── pubspec.yaml                   # Dependencias
└── README.md                      # Este archivo
```

---

## 🚀 Comandos Útiles

### Desarrollo

```powershell
# Hot reload (recarga rápida)
r

# Hot restart (reinicio completo)
R

# Ver logs
flutter logs

# Verificar estado de Flutter
flutter doctor

# Ver dispositivos conectados
flutter devices
```

### Compilación

```powershell
# Generar APK de producción
flutter build apk --release

# Generar APK de debug
flutter build apk --debug

# Generar App Bundle (para Google Play)
flutter build appbundle --release
```

El APK se genera en: `build/app/outputs/flutter-apk/app-release.apk`

---

## 🔧 Configuración de Permisos

### Android (`android/app/src/main/AndroidManifest.xml`)

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.CAMERA" />
```

---

## 🧪 Testing

```powershell
# Ejecutar tests
flutter test

# Ejecutar tests con coverage
flutter test --coverage
```

---

## 📱 Pantallas

### 1. Login
- Autenticación con email y contraseña
- Validación de JWT
- Almacenamiento seguro de token

### 2. Home (Dashboard)
- Información del usuario
- Accesos rápidos a funcionalidades
- Notificaciones en tiempo real

### 3. Escáner QR
- Escaneo de códigos QR de cajas
- Registro automático en el sistema
- Validación de GPS

### 4. Viajes
- Lista de viajes activos
- Gestión de cajas por viaje
- Tracking en tiempo real

### 5. Alertas
- Notificaciones push
- Alertas de WebSocket
- Histórico de eventos

---

## 🐛 Troubleshooting

### Error: "Unable to locate Android SDK"
```powershell
flutter config --android-sdk "C:\Users\<TU_USUARIO>\AppData\Local\Android\Sdk"
```

### Error: "Building with plugins requires symlink support"
```powershell
# Habilitar modo desarrollador en Windows
start ms-settings:developers
```

### Error de conexión con backend
- Verificar que el backend esté corriendo en puerto 8000
- Para dispositivo físico, cambiar `10.0.2.2` por tu IP local

---

## 👥 Autores

- **Matias Chocobar** - Desarrollo Mobile
- **UTN FRT** - Proyecto Académico 2025

---

## 📄 Licencia

Este proyecto es parte de un trabajo académico de la **UTN - Facultad Regional Tucumán**.

---

## 📞 Contacto

- 🌐 GitHub: [AppMovil-CitrusTrack-Tucuman-UTN](https://github.com/ChocobarMatias/AppMovil-CitrusTrack-Tucuman-UTN)

---

**Desarrollado con ❤️ para la UTN FRT - Tucumán, Argentina** 🇦🇷
