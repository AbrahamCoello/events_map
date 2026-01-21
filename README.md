# Party Map - Flutter App

Una aplicación Flutter para descubrir lugares de entretenimiento en Coro, Venezuela, con funcionalidades de mapa interactivo, favoritos y sistema de calificaciones.

## 🚀 Características Principales

### 🎯 Funcionalidades Core
- **Selección de Mood**: Sistema temporal de selección de ambiente (Chill, Rumba, Cultura, Gastro)
- **Exploración de Venues**: Lista filtrable de 28 lugares con búsqueda por nombre y grid responsive
- **Mapa Interactivo**: MapLibre GL con marcadores personalizados y lazy loading
- **Sistema de Favoritos**: Persistencia local con SharedPreferences
- **Sistema de Calificaciones**: Ratings híbridos (general + personal) con persistencia
- **Navegación GPS**: Integración con Google Maps y Waze para direcciones
- **Galería de Imágenes**: Visualización de múltiples fotos por venue
- **Información de Contacto**: Enlaces directos a teléfono, WhatsApp, redes sociales

### 🎨 Diseño y UX
- **Tema Oscuro**: Colores slate-950 con gradientes cyan-purple
- **Tipografía**: Google Fonts Inter
- **Navegación**: IndexedStack con bottom navigation para mejor rendimiento
- **Responsive Design**: Grid de 2 columnas en tablets, layout optimizado
- **Lazy Loading**: Carga diferida del mapa para optimizar recursos
- **Animaciones**: Transiciones suaves y feedback visual

### 📱 Arquitectura Técnica
- **Clean Architecture**: Separación clara de capas (domain, data, presentation)
- **BLoC Pattern**: Gestión de estado reactiva
- **Servicios**: FavoritesService, RatingService, PreferencesService
- **Persistencia**: SharedPreferences para datos locales
- **Mapas**: MapLibre GL con OpenStreetMap tiles
- **Geolocalización**: Ubicación actual como punto inicial del mapa
- **Métodos de Pago**: Punto de venta, efectivo, pago móvil venezolano

## 🏗️ Estructura del Proyecto

```
lib/
├── core/
│   ├── constants/app_constants.dart      # Constantes de la app
│   ├── theme/app_theme.dart              # Tema oscuro personalizado
│   ├── services/                         # Servicios de persistencia
│   └── widgets/                          # Widgets reutilizables
├── features/
│   ├── events/
│   │   ├── domain/entities/venue.dart    # Entidad Venue y VenueContact
│   │   ├── data/venue_data.dart          # 27 venues con datos completos
│   │   └── presentation/pages/           # Páginas principales
│   ├── navigation/                       # Navegación con IndexedStack
│   └── auth/                            # Login admin (no implementado)
└── main.dart                            # Punto de entrada
```

## 📊 Datos de Venues

### Información Completa por Venue
- **Básica**: ID, nombre, tipo, área, mood, descripción
- **Ubicación**: Coordenadas GPS precisas de Coro, Venezuela
- **Contacto**: Teléfono, WhatsApp, Instagram, Facebook, email
- **Visual**: Imagen principal + galería opcional
- **Horarios**: Información de funcionamiento
- **Características**: Tags descriptivos y features

### 28 Venues Incluidos
Desde bares y discotecas hasta cafeterías y centros recreativos, cubriendo todos los moods:
- **Chill**: Cafeterías, lounges, espacios relajados
- **Rumba**: Discotecas, bares con música en vivo, centros de diversión
- **Cultural**: Espacios culturales y artísticos  
- **Gastro**: Restaurantes y experiencias culinarias

## 🛠️ Dependencias Principales

```yaml
dependencies:
  flutter_bloc: ^8.1.3           # Gestión de estado
  shared_preferences: ^2.2.2     # Persistencia local
  maplibre_gl: ^0.19.0+2        # Mapas interactivos
  google_fonts: ^6.1.0          # Tipografía Inter
  geolocator: ^10.1.0           # Geolocalización
  permission_handler: ^11.1.0    # Permisos
  url_launcher: ^6.2.1          # Enlaces externos
  uuid: ^4.2.1                  # IDs únicos
```

## 🚀 Instalación y Ejecución

### Prerrequisitos
- Flutter SDK 3.10.5+
- Dart SDK 3.0.0+
- Android Studio / VS Code
- Dispositivo Android o emulador

### Pasos de Instalación
```bash
# Clonar repositorio
git clone <repository-url>
cd party_app

# Instalar dependencias
flutter pub get

# Ejecutar en modo debug
flutter run

# Generar APK de release
flutter build apk --release
```

## 📱 Funcionalidades Detalladas

### 🎭 Sistema de Moods
- **Temporal**: No persiste, se solicita en cada inicio
- **Filtrado**: Venues se filtran automáticamente por mood seleccionado
- **Cambio**: Botón "Cambiar" para regresar a selección de mood

### 🗺️ Mapa Interactivo
- **Lazy Loading**: Solo se carga cuando se visita por primera vez
- **Marcadores Personalizados**: assets/symbols/custom-marker.png
- **Interacción**: Tap en marcadores muestra card con información
- **Navegación**: Gestos de mapa no interfieren con navegación

### ⭐ Sistema de Calificaciones Híbrido
- **Rating General**: Calificación promedio del venue (amarillo)
- **Rating Personal**: Calificación individual del usuario (cyan)
- **Persistencia**: Ratings personales se guardan localmente
- **Actualización**: Cambios se reflejan inmediatamente en todas las pantallas

### 💖 Sistema de Favoritos
- **Persistencia**: SharedPreferences para almacenamiento local
- **Sincronización**: Actualizaciones automáticas entre pantallas
- **Visual**: Corazón lleno/vacío con animaciones

### 🔍 Búsqueda y Filtros
- **Búsqueda**: Por nombre de venue (case-insensitive)
- **Filtros**: Tipo y Tags (filtrados por mood seleccionado)
- **Tiempo Real**: Resultados se actualizan mientras escribes
- **Grid Responsive**: 2 columnas en tablets (>600px), 1 columna en móviles

### 🧭 Navegación GPS
- **Google Maps**: Navegación con app o fallback a versión web
- **Waze**: Integración directa con la app de Waze
- **Modal de Opciones**: Selector visual de app de navegación
- **Coordenadas Precisas**: GPS de cada venue en Coro, Venezuela

### 📞 Sistema de Contacto
- **Teléfono**: Llamada directa (copia a clipboard en emulador)
- **WhatsApp**: Apertura directa de chat
- **Redes Sociales**: Enlaces a Instagram, Facebook
- **Email**: Cliente de email predeterminado

### 🖼️ Galería de Imágenes
- **Múltiples Fotos**: Venues pueden tener galería opcional
- **Navegación**: Thumbnails horizontales + visor full-screen
- **Gestos**: Swipe para navegar entre imágenes

## 🔧 Configuración de Build

### Android (build.gradle)
```gradle
android {
    compileSdkVersion 34
    targetSdkVersion 34
    
    defaultConfig {
        applicationId "com.partymap.app"
        minSdkVersion 21
        versionCode 3
        versionName "1.0.2"
    }
}
```

### Permisos Requeridos
- `INTERNET`: Carga de mapas e imágenes
- `ACCESS_FINE_LOCATION`: Geolocalización
- `CALL_PHONE`: Llamadas telefónicas
- `QUERY_ALL_PACKAGES`: url_launcher en Android 11+

## 📈 Optimizaciones de Rendimiento

### Responsive Design
- **Tablets**: Grid de 2 columnas para lista de venues
- **Detalles**: Max-width 800px para mejor legibilidad
- **Features**: Layout adaptativo (3 columnas en tablet, 2 en móvil)
- **Breakpoint**: 600px para detección de tablets

### Lazy Loading
- **Mapa**: Solo se inicializa cuando se visita
- **IndexedStack**: Mantiene estado sin recrear widgets
- **Imágenes**: NetworkImageWithPlaceholder con fallbacks

### Gestión de Estado
- **ValueKey**: Fuerza recreación de widgets cuando cambian datos
- **Servicios Singleton**: Evita múltiples instancias
- **Async/Await**: Operaciones no bloqueantes

### Memoria
- **Dispose**: Limpieza adecuada de controladores
- **Caché**: Imágenes se cachean automáticamente
- **Lazy Widgets**: Solo se crean cuando son necesarios

## 🎨 Guía de Estilo

### Colores
- **Fondo**: slate-950 (#020617)
- **Superficie**: slate-900 (#0F172A)
- **Primario**: Gradiente cyan-purple
- **Texto**: Blanco y grises slate
- **Acentos**: Colores específicos por mood

### Tipografía
- **Fuente**: Google Fonts Inter
- **Títulos**: FontWeight.w900
- **Subtítulos**: FontWeight.w700
- **Cuerpo**: FontWeight.w400-w600

## 🚀 Próximas Mejoras

### Funcionalidades Pendientes
- [ ] Sistema de reseñas textuales
- [ ] Notificaciones push para eventos
- [ ] Integración con redes sociales
- [ ] Sistema de recompensas/puntos
- [ ] Modo offline básico

### Optimizaciones Técnicas
- [ ] Migración a BLoC completo
- [ ] Tests unitarios y de integración
- [ ] CI/CD pipeline
- [ ] Análisis de performance
- [ ] Internacionalización (i18n)

## 📄 Licencia

Este proyecto es de uso privado y no tiene licencia pública.

## 👥 Contribución

Proyecto desarrollado para uso específico en Coro, Venezuela.

---

**Versión Actual**: 1.0.4 (Build 5)  
**Última Actualización**: Diciembre 2024  
**Tamaño APK**: ~35MB  
**Plataforma**: Android (API 21+)

### Changelog v1.0.4
- ✨ Navegación GPS con Google Maps y Waze
- 📱 UI responsive para tablets (grid 2 columnas)
- 🎨 Mejoras visuales en detalles de venues
- 🔧 Optimizaciones de layout y espaciado