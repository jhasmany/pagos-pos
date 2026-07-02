# PagosPOS — Aplicación Flutter de Punto de Venta (POS)

Una aplicación móvil moderna y elegante para aceptar pagos como punto de venta. **PagosPOS** permite a comercios cobrar de dos formas: mediante **tarjeta contactless (NFC)** y **código QR**, con un diseño fintech profesional inspirado en aplicaciones de pago modernas.

---

## ¿Qué es PagosPOS?

**PagosPOS** es un sistema de punto de venta virtual que funciona como una aplicación móvil en Android/iOS. Está diseñada para pequeños y medianos comercios que necesitan:

- Cobrar pagos con tarjetas contactless (Visa, Mastercard)
- Generar códigos QR para pagos instantáneos
- Gestionar transacciones de forma segura
- Interfaz moderna y fácil de usar (sin necesidad de capacitación)

### Características principales

| Característica | Descripción |
|---|---|
| **Pago por Tarjeta (NFC)** | Lee tarjetas contactless acercándolas al teléfono. Incluye animación visual del proceso. |
| **Pago por QR** | Genera un código QR dinámico con monto y referencia. El cliente escanea con su banco/billetera. |
| **Onboarding interactivo** | Carrusel de 5 slides explicando el funcionamiento de la app. |
| **Solicitud de permisos** | Pide GPS y NFC antes de comenzar. |
| **Dashboard limpio** | Home con 2 opciones principales: Tarjeta y QR. |
| **Animaciones suaves** | Micro-interacciones en botones, cards y pantallas. |
| **Diseño moderno** | Sistema de diseño fintech con colores naranja + azul marino. |

---

## Diseño Visual

### Paleta de Colores

| Color | Hex | Uso |
|---|---|---|
| **Naranja Principal** | `#FF6B35` | Botones, headers, elementos destacados |
| **Azul Marino** | `#1A1F3C` | Textos principales, fondos secundarios |
| **Verde Éxito** | `#00C48C` | Indicador de transacción completada |
| **Rojo Error** | `#FF4757` | Cancelación, estados fallidos |
| **Gris Fondo** | `#FAFAFB` | Fondo general de la app |

### Tipografía

- **Headings**: Poppins Bold (28-40px) — clara y moderna
- **Body**: Inter Regular (12-16px) — legible y accesible
- Fuentes descargadas dinámicamente via `google_fonts`

### Características de Diseño

- **Bordes redondeados**: 16-28px para un look suave
- **Sombras sutiles**: Efecto de profundidad en tarjetas
- **Animaciones**: Escala, fade, pulso en elementos interactivos
- **Responsive**: Adapta a cualquier tamaño de pantalla

---

## Pantallas de la Aplicación

### 1. **SplashScreen** (Pantalla de Inicio)
- Pantalla de presentación con gradiente naranja
- Logo "PagosPOS" + tagline "Pagos y más"
- Duración: 2-3 segundos, luego navega automáticamente
- **Ubicación**: `lib/features/onboarding/screens/splash_screen.dart`

### 2. **OnboardingScreen** (Tutorial)
- Carrusel interactivo con 5 slides
- Cada slide explica una característica (NFC, QR, Conciliación, etc.)
- Indicador de puntos (dots) para navegar visualmente
- Botones "Omitir" y "Continuar"
- **Ubicación**: `lib/features/onboarding/screens/onboarding_screen.dart`

### 3. **PermissionsScreen** (Permisos)
- Solicita acceso a GPS (ubicación)
- Solicita acceso a NFC (lectura de tarjetas)
- Botón "Obtener ID" para proceder
- Muestra checkmarks cuando se otorgan permisos
- **Ubicación**: `lib/features/onboarding/screens/permissions_screen.dart`

### 4. **HomeScreen** (Dashboard Principal)
- Header con gradiente naranja
- Información del usuario (nombre, ID del comercio)
- 2 tarjetas de servicio principales:
  - **Venta por Tarjeta** (NFC)
  - **Venta por QR**
- Bottom navigation bar con 2 opciones (Cobros, Perfil)
- **Ubicación**: `lib/features/home/screens/home_screen.dart`

### 5. **VentaTarjetaAmountScreen** (Ingreso de Monto - Tarjeta)
- Teclado numérico interactivo (0-9, punto decimal, borrar)
- Display grande del monto en tiempo real
- 3 tabs: Teclado (activo), Calculadora, Tarifa
- Botón "Cobrar" (deshabilitado si monto = 0)
- **Ubicación**: `lib/features/venta_tarjeta/screens/amount_screen.dart`

### 6. **NfcPaymentScreen** (Lectura NFC)
- Animación de pulso concéntrico (círculos expandiéndose)
- Ícono de mano acercando tarjeta
- Instrucción: "Acerca la tarjeta al teléfono"
- Muestra logos de tarjetas aceptadas (Visa, Mastercard)
- Botón "Cancelar" (rojo) para volver
- **Ubicación**: `lib/features/venta_tarjeta/screens/nfc_payment_screen.dart`

### 7. **VentaQrFormScreen** (Formulario QR)
- Campo de entrada para monto
- Campo de entrada para referencia (descripción del cobro)
- Dropdown para seleccionar moneda (Bolivianos, Dólares)
- Botón "Generar QR"
- **Ubicación**: `lib/features/venta_qr/screens/qr_form_screen.dart`

### 8. **QrDisplayScreen** (Código QR)
- Muestra el código QR generado (imagen)
- Display del monto y referencia
- Indicador de estado:
  - **Esperando pago...** (primeros 8 segundos)
  - **¡Pago recibido!** (después de 8 segundos - simulado)
- Botón "Finalizar" una vez pagado
- **Ubicación**: `lib/features/venta_qr/screens/qr_display_screen.dart`

---

## Estructura del Proyecto

```
pos_application/
├── lib/
│   ├── core/
│   │   ├── theme/
│   │   │   ├── app_colors.dart        # Definición de colores
│   │   │   ├── text_styles.dart       # Estilos de texto (Poppins/Inter)
│   │   │   └── app_theme.dart         # Tema global Material 3
│   │   └── constants/
│   │       └── routes.dart            # Rutas nombradas de navegación (8 rutas)
│   │
│   ├── features/
│   │   ├── onboarding/
│   │   │   └── screens/
│   │   │       ├── splash_screen.dart
│   │   │       ├── onboarding_screen.dart
│   │   │       └── permissions_screen.dart
│   │   │
│   │   ├── home/
│   │   │   ├── screens/
│   │   │   │   └── home_screen.dart
│   │   │   └── widgets/
│   │   │       └── service_card.dart   # Tarjeta animada de servicio
│   │   │
│   │   ├── venta_tarjeta/
│   │   │   └── screens/
│   │   │       ├── amount_screen.dart  # Teclado numérico
│   │   │       └── nfc_payment_screen.dart  # Animación NFC
│   │   │
│   │   └── venta_qr/
│   │       └── screens/
│   │           ├── qr_form_screen.dart     # Formulario
│   │           └── qr_display_screen.dart  # Display QR
│   │
│   └── main.dart                       # Punto de entrada + configuración
│
├── pubspec.yaml                        # Dependencias del proyecto
├── pubspec.lock                        # Lock file de versiones
├── android/                            # Configuración Android
├── ios/                                # Configuración iOS
└── README.md                           # Este archivo
```

---

## Instalación y Uso

### Requisitos Previos

Antes de instalar, asegúrate de tener instalado:

- **Flutter 3.12+** → [Descargar Flutter](https://flutter.dev/docs/get-started/install)
- **Android SDK** (para compilar para Android) o **Xcode** (para iOS)
- **Un emulador o dispositivo Android/iOS** conectado

Verifica que Flutter esté instalado correctamente:

```bash
flutter --version
flutter doctor
```

### Paso 1: Clonar o Navegar al Proyecto

```bash
# Si tienes el repositorio clonado:
cd C:\workspacejava\red\frontend\pos-movil\pos_application

# O simplemente navega a la carpeta en tu explorador
```

### Paso 2: Instalar Dependencias

```bash
# Descarga e instala todos los paquetes necesarios
flutter pub get
```

Este comando instalará:
- `google_fonts` — Fuentes Poppins e Inter
- `qr_flutter` — Generación de códigos QR
- `permission_handler` — Solicitud de permisos
- `smooth_page_indicator` — Indicador de slides
- `provider` — Gestión de estado (opcional, listo para usar)
- `dio` — Cliente HTTP para API (listo para conectar backend)

### Paso 3: Ejecutar la Aplicación

```bash
# Ejecutar en el emulador o dispositivo conectado
flutter run

# Con salida verbose (para debugging)
flutter run -v
```

**Esperado**: La app inicia con SplashScreen → Onboarding → Permissions → Home

### Paso 4: Compilar APK (Opcional)

Si quieres generar un archivo APK para distribuir:

```bash
# Build release APK
flutter build apk --release

# El APK se genera en: build/app/outputs/flutter-apk/app-release.apk
```

---

## Comandos de Desarrollo Útiles

```bash
# Verificar errores de código
flutter analyze

# Formatear el código automáticamente
dart format lib/

# Limpiar compilaciones previas (si hay problemas)
flutter clean && flutter pub get

# Ver logs en tiempo real
flutter logs

# Ejecutar en modo debug con hot reload
flutter run -v --debug

# Ejecutar tests (si los hay)
flutter test
```

---

## Dependencias Principales

| Paquete | Versión | Para Qué |
|---------|---------|----------|
| `google_fonts` | ^6.0.0 | Descargar fuentes Poppins e Inter dinámicamente |
| `qr_flutter` | ^4.1.0 | Generar códigos QR como imágenes Flutter |
| `permission_handler` | ^11.0.0 | Solicitar permisos GPS y NFC al usuario |
| `smooth_page_indicator` | ^1.1.0 | Indicador visual de slides en onboarding |
| `provider` | ^6.0.0 | Gestión de estado (instalado, no usado aún) |
| `dio` | ^5.3.1 | Cliente HTTP para conectar con backend (instalado, no usado aún) |

---

## Estado Actual de la Aplicación

### Completado (100% funcional)

- Todas las 8 pantallas UI implementadas y navegables
- Sistema de diseño completo (colores, tipografía, temas)
- Navegación con rutas nombradas + argumentos dinámicos
- Animaciones suaves (fade, slide, scale, pulso)
- Teclado numérico interactivo para monto
- Generación de códigos QR
- Indicador de página (onboarding)
- Mock de pagos (simulación 8 segundos en QR)
- Responsive en diferentes tamaños de pantalla

### Pendiente (Para futuras versiones)

- **Integración NFC Real** — Usar paquete `nfc_manager` para leer tarjetas reales
- **Backend API** — Conectar a Spring Boot Gateway (ms-autorizacion, etc.)
- **WebSocket** — Escuchar notificaciones en tiempo real (`stomp_dart_client`)
- **Autenticación Keycloak** — Login seguro con OAuth2/OIDC
- **Gestión de Estado** — Migrar a `Provider` o `BLoC` para datos compartidos
- **Error Handling** — Manejo robusto de fallos y reintentos
- **Persistencia Local** — Guardar historial de transacciones

---

## Flujo de Navegación

```
┌─────────────────────────┐
│   SplashScreen (2-3s)   │
│    [Logo + Gradiente]   │
└────────────┬────────────┘
             ↓
┌─────────────────────────┐
│  OnboardingScreen       │
│   [5 slides - PageView] │
│   [Omitir / Continuar]  │
└────────────┬────────────┘
             ↓
┌─────────────────────────┐
│  PermissionsScreen      │
│  [GPS + NFC]            │
│  [Obtener ID]           │
└────────────┬────────────┘
             ↓
┌─────────────────────────────────────────────────────────────┐
│                    HomeScreen                               │
│             [2 Tarjetas de Servicio]                        │
│  ┌──────────────────┐     ┌──────────────────┐              │
│  │ Venta por        │     │  Venta por QR    │              │
│  │ Tarjeta (NFC)    │     │                  │              │
│  └────────┬─────────┘     └────────┬─────────┘              │
└───────────┼──────────────────────┼──────────────────────────┘
            ↓                      ↓
      ┌──────────────┐      ┌──────────────────┐
      │   Amount     │      │  QR Form         │
      │   Screen     │      │  [Monto +        │
      │ [Teclado]    │      │   Referencia]    │
      └──────┬───────┘      └────────┬─────────┘
             ↓                       ↓
      ┌──────────────┐      ┌──────────────────┐
      │  NFC Payment │      │ QR Display       │
      │  Screen      │      │ [Código QR +     │
      │[Animación]   │      │  Estado]         │
      └──────────────┘      └──────────────────┘
```

---

## Notas Importantes

### Sobre el Código

- **Stateful Widgets**: Todas las pantallas usan `StatefulWidget` con estado local (listo para escalar con Provider/BLoC)
- **Animaciones**: Usan `AnimationController` para controlar micro-interacciones fluidas
- **Sin Backend**: Actualmente todas las interacciones son locales/mocked (no conectadas a servidores)
- **QR Generado Localmente**: El código QR se genera en el cliente con `qr_flutter`

### Sobre el Diseño

- El diseño sigue principios de **fintech moderno** (sin ser muy abigarrado)
- Colores cálidos (naranja) con contrastes claros (azul marino)
- Espaciado generoso para fácil navegación táctil
- Tipografía clara y accesible

### Próximos Pasos Recomendados

1. **Ejecutar la app** en un emulador para ver el flujo completo
2. **Integrar NFC real** si tienes hardware disponible
3. **Conectar a backend** una vez que el API esté listo
4. **Añadir persistencia** para guardar historial de transacciones
5. **Implementar autenticación** con Keycloak

---