# Party Map - Documentación Técnica

## 📱 Información General
- **Nombre**: Party Map
- **Descripción**: App para mostrar venues de entretenimiento y fiestas en un mapa interactivo
- **Plataforma**: Flutter (Android/iOS)
- **Versión**: 1.0.3+4
- **Arquitectura**: Clean Architecture + BLoC Pattern

## 🏗️ Arquitectura del Proyecto

### Estructura de Carpetas
```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart          # Constantes globales
│   ├── services/
│   │   ├── favorites_service.dart      # Gestión de favoritos
│   │   ├── preferences_service.dart    # Gestión de preferencias
│   │   └── rating_service.dart         # Gestión de ratings personales
│   ├── theme/
│   │   └── app_theme.dart             # Tema oscuro de la app
│   └── widgets/
│       ├── network_image_with_placeholder.dart  # Widget de imágenes
│       └── rating_widgets.dart        # Widgets de calificación
├── features/
│   ├── auth/
│   │   └── presentation/pages/
│   │       └── login_page.dart        # Login de administrador
│   ├── events/
│   │   ├── data/
│   │   │   └── venue_data.dart        # Datos de venues
│   │   ├── domain/entities/
│   │   │   └── venue.dart             # Entidades de dominio
│   │   └── presentation/pages/
│   │       ├── favorites_page.dart    # Página de favoritos
│   │       ├── home_page.dart         # Página principal (Explorar)
│   │       ├── map_page.dart          # Mapa interactivo
│   │       ├── onboarding_page.dart   # Selección de mood
│   │       └── venue_detail_page.dart # Detalles de venue
│   └── navigation/
│       └── main_navigation_wrapper.dart  # Navegación principal
└── main.dart                          # Punto de entrada
```

## 🎯 Funcionalidades Principales

### 1. **Sistema de Mood Temporal**
- **Onboarding**: Selección de mood al iniciar la app
- **Moods disponibles**: Chill, Rumba, Cultural, Gastro
- **Persistencia**: NO persiste - se solicita en cada inicio
- **Filtrado**: Los venues se filtran automáticamente por mood seleccionado

### 2. **Explorar Venues (Home)**
- **Título**: "EXPLORAR"
- **Búsqueda**: Por nombre de venue
- **Filtros simplificados**:
  - **Tipo**: Filtrado por mood seleccionado
  - **Tags**: Filtrado por mood seleccionado
- **Funcionalidades**:
  - Sistema de favoritos con persistencia y actualización automática
  - Sistema de ratings híbridos (general + personal)
  - Tarjetas de venue con imagen, rating, ubicación
  - Navegación a detalles completos
  - Actualización en tiempo real con ValueKey

### 3. **Mapa Interactivo**
- **Tecnología**: MapLibre GL v0.19.0+2
- **Proveedor**: OpenStreetMap
- **Lazy Loading**: Solo se inicializa cuando se visita por primera vez
- **Características**:
  - 27 marcadores personalizados con GPS real de Coro, Venezuela
  - Detección de taps en marcadores
  - Tarjetas emergentes con información del venue
  - Navegación directa a detalles del venue
  - Optimización de recursos con IndexedStack

### 4. **Detalles de Venue**
- **Información completa**: Nombre, tipo, área, descripción, rating
- **Sistema de ratings híbrido**: Rating general (amarillo) + rating personal (cyan)
- **Galería de imágenes**: Múltiples fotos con navegación horizontal
- **Infraestructura**: Planta eléctrica, A/C, Zelle, Parking
- **Contacto**: Teléfono, WhatsApp, Instagram, Facebook, Email
- **Funcionalidad de contacto**:
  - **Teléfono**: Abre app de llamadas (dispositivos físicos) o copia al portapapeles (emuladores)
  - **Enlaces externos**: WhatsApp, redes sociales, email

### 5. **Sistema de Favoritos**
- **Persistencia**: SharedPreferences
- **Funcionalidad**: Agregar/quitar favoritos desde cualquier vista
- **Actualización automática**: Sincronización entre todas las pantallas
- **Página dedicada**: Lista completa de venues favoritos con actualización en tiempo real

### 6. **Navegación**
- **Bottom Navigation**: 3 pestañas (Explorar, Mapa, Favoritos)
- **IndexedStack**: Navegación optimizada sin recrear widgets
- **Lazy Loading**: Mapa solo se carga cuando se visita
- **Botón cambiar**: Permite volver al onboarding para cambiar mood

## 📊 Datos de Venues

### Estructura de Datos
```dart
class Venue {
  final int id;
  final String name;
  final String type;
  final String area;
  final String mood;
  final String description;
  final double rating;
  final VenueFeatures features;
  final String image;
  final List<String>? gallery;  // Galería opcional
  final List<String> tags;
  final double latitude;
  final double longitude;
  final String address;
  final String schedule;
  final VenueContact? contact;
}

class VenueContact {
  final String? phone;
  final String? whatsapp;
  final String? instagram;
  final String? facebook;
  final String? email;
  final String? website;
}
```

### Venues Incluidos (28 total)
1. **Barra del Jacal** - Gastrobar rústico, after-office
2. **RAIN LOUNGE BAR** - Discoteca con eventos nacionales
3. **La Casona del Viento** - Casa colonial, ambiente relajado
4. **Médanos Club** - Centro de fiesta, reggaeton y electrónica
5. **Patio Los Adoquines** - Café cultural, pet friendly
6. **El Patio Café** - Café familiar con áreas recreativas
7. **El Valera Smoke** - Gastrobar familiar, comida variada
8. **Eco Club** - Restaurante criollo, ambiente rústico
9. **All Grill Lounge & Bar** - Restobar con delivery
10. **Pa Q' Sonia** - Especialidad en carne en vara
11. **La NASA** - Restaurante temático espacial
12. **Asados La Casita del Pollo** - Especialidad en pollo asado
13. **Porzia Grill** - Parrillas, tradición y calidad
14. **El Mestizo Resto Bar** - Centro histórico, ceviches
15. **Lulu Restobar** - Lounge moderno, DJ
16. **Tasca Restaurante** - Menú diario, zona colonial
17. **Rancho Mi Locura** - Granja turística, actividades familiares
18. **Los Solares de Casa Lugo** - Espacio cultural, patrimonio
19. **Casa Grande Ambientación & Diseño** - Centro de eventos
20. **La Floresta Resto Bar** - Karaoke, eventos temáticos
21. **208 Restaurant** - Mariscos, terraza con vista al mar
22. **El Fogón de los Perozos** - Comida criolla tradicional
23. **Players Sport Bar** - Bar deportivo con pantallas
24. **Albores Café** - Café especializado, ambiente tranquilo
25. **Hotel Intercaribe Plaza** - Hotel con servicios gastronómicos
26. **LOLA POPS** - Heladería y postres artesanales
27. **GERAL'S CAFÉ** - Café gourmet, ambiente acogedor
28. **Go Karts Coro** - Centro recreativo con actividades de adrenalina

## 🎨 Diseño y UI

### Tema Visual
- **Colores principales**: 
  - Fondo: `#020617` (slate-950)
  - Secundario: `#0F172A`
  - Acento: `#6366F1` (azul)
  - Gradiente: Cyan (`#06B6D4`) a Púrpura (`#A855F7`)
- **Tipografía**: Inter (Google Fonts)
- **Estilo**: Dark theme, moderno, minimalista

### Iconos y Assets
- **Icono de app**: `assets/icon/icon_logo.jpg`
- **Splash screen**: `assets/icon/icon_splash.jpg`
- **Marcadores**: `assets/symbols/custom-marker.png`
- **Imágenes de venues**: Híbridas (URLs de red + assets locales)

## 🔧 Dependencias Principales

```yaml
dependencies:
  flutter_bloc: ^8.1.3          # Gestión de estado
  shared_preferences: ^2.2.2    # Almacenamiento local
  maplibre_gl: ^0.19.0+2       # Mapas interactivos
  google_fonts: ^6.1.0         # Tipografía Inter
  url_launcher: ^6.2.1         # Enlaces externos
  geolocator: ^10.1.0          # Geolocalización
  permission_handler: ^11.1.0   # Permisos
  uuid: ^4.2.1                 # Generación de IDs únicos

dev_dependencies:
  flutter_launcher_icons: ^0.13.1    # Generación de iconos
  flutter_native_splash: ^2.3.10     # Splash screen nativo
```

## 🚀 Configuración y Deployment

### Configuración de Iconos
```yaml
flutter_icons:
  android: true
  ios: true
  image_path: "assets/icon/icon_logo.jpg"
  adaptive_icon_background: "#020617"
```

### Configuración de Splash Screen
```yaml
flutter_native_splash:
  color: "#020617"
  image: "assets/icon/icon_splash.jpg"
  android_12:
    image: "assets/icon/icon_splash.jpg"
    color: "#020617"
```

### Comandos de Build
```bash
# Instalar dependencias
flutter pub get

# Generar iconos
flutter pub run flutter_launcher_icons

# Generar splash screen
flutter pub run flutter_native_splash:create

# Build APK release
flutter build apk --release

# Análisis de código
flutter analyze
```

## 📍 Ubicaciones GPS (Coro, Venezuela)

Todos los venues tienen coordenadas GPS reales de Coro, Estado Falcón, Venezuela:
- **Centro**: ~11.408°N, -69.677°W
- **Zona Colonial**: ~11.409°N, -69.676°W
- **La Vela**: ~11.454°N, -69.575°W
- **Sectores periféricos**: Coordenadas específicas por zona

## 🔐 Administración

### Login de Admin (Comentado)
- **Credenciales**: admin/admin
- **Funcionalidad**: Actualmente deshabilitada
- **Reemplazo**: Botón de refresh para volver al onboarding

## 📱 Compatibilidad

### Plataformas Soportadas
- **Android**: API 21+ (Android 5.0+)
- **iOS**: iOS 11.0+
- **Funcionalidades específicas**:
  - Enlaces de teléfono: Funcional en dispositivos físicos
  - Mapas: Requiere conexión a internet
  - Geolocalización: Permisos requeridos

### Limitaciones Conocidas
1. **Emuladores**: Enlaces de teléfono copian al portapapeles
2. **Internet**: Requerido para tiles de mapa y algunas imágenes
3. **Lazy Loading**: Mapa se carga solo cuando se visita por primera vez

## 🎯 Próximas Mejoras Sugeridas

1. **Sistema de reseñas**: Comentarios textuales de usuarios
2. **Notificaciones push**: Eventos especiales en venues
3. **Integración social**: Compartir venues en redes sociales
4. **Sistema de recompensas**: Puntos por visitas y reseñas
5. **Modo offline**: Caché de datos básicos
6. **Tests**: Unitarios y de integración
7. **CI/CD**: Pipeline automatizado
8. **Internacionalización**: Soporte multi-idioma

## 📄 Licencia y Créditos

- **Desarrollado con**: Flutter Framework
- **Mapas**: OpenFreeMap (OpenStreetMap contributors)
- **Iconos**: Material Design Icons
- **Tipografía**: Inter (Google Fonts)
- **Datos**: Venues reales de Coro, Venezuela

---

**Última actualización**: Diciembre 2024
**Versión de documentación**: 1.0.3