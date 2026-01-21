# Party Map - Instrucciones para Desarrollador

## 📋 Información del Proyecto

**Proyecto**: Party Map - App Flutter para venues de entretenimiento en Coro, Venezuela  
**Versión Actual**: 1.0.3 (Build 4)  
**Estado**: Funcional y listo para producción  
**Plataforma**: Android (API 21+)

## 🚀 Configuración Inicial

### Prerrequisitos
- Flutter SDK 3.10.5+
- Dart SDK 3.0.0+
- Android Studio / VS Code
- Git

### Instalación
```bash
# Extraer el proyecto
# Navegar al directorio del proyecto
cd party_app

# Instalar dependencias
flutter pub get

# Generar iconos (opcional)
flutter pub run flutter_launcher_icons

# Generar splash screen (opcional)
flutter pub run flutter_native_splash:create

# Ejecutar en modo debug
flutter run

# Generar APK de release
flutter build apk --release
```

## 📁 Estructura del Proyecto

```
party_app/
├── lib/
│   ├── core/                    # Funcionalidades centrales
│   │   ├── constants/           # Constantes de la app
│   │   ├── services/            # Servicios (favoritos, ratings, preferencias)
│   │   ├── theme/               # Tema oscuro
│   │   └── widgets/             # Widgets reutilizables
│   ├── features/
│   │   ├── events/              # Funcionalidad principal de venues
│   │   │   ├── data/            # Datos de venues (28 venues)
│   │   │   ├── domain/          # Entidades (Venue, VenueContact, VenueFeatures)
│   │   │   └── presentation/    # UI (páginas y widgets)
│   │   ├── navigation/          # Navegación principal
│   │   └── auth/                # Login admin (deshabilitado)
│   └── main.dart
├── assets/                      # Recursos estáticos
│   ├── images/venues/           # Imágenes de venues
│   ├── symbols/                 # Marcadores del mapa
│   └── icon/                    # Iconos de la app
├── android/                     # Configuración Android
├── README.md                    # Documentación principal
├── DOCUMENTATION.md             # Documentación técnica detallada
└── new_venues_raw.txt          # Datos raw de venues para referencia
```

## 🎯 Funcionalidades Implementadas

### ✅ Completadas
- [x] Sistema de mood temporal (no persiste)
- [x] 28 venues con datos completos de Coro, Venezuela
- [x] Mapa interactivo con geolocalización
- [x] Sistema de favoritos con persistencia
- [x] Sistema de ratings híbridos (general + personal)
- [x] Galería de imágenes por venue
- [x] Sistema de contacto (teléfono, WhatsApp, redes sociales)
- [x] Búsqueda y filtros por mood
- [x] Navegación optimizada con IndexedStack
- [x] Lazy loading del mapa
- [x] Métodos de pago venezolanos (punto de venta, efectivo, pago móvil)

### 🔄 En Desarrollo / Pendientes
- [ ] Sistema de reseñas textuales
- [ ] Notificaciones push
- [ ] Modo offline
- [ ] Tests unitarios
- [ ] CRUD de venues (admin)
- [ ] Internacionalización

## 🛠️ Tecnologías Utilizadas

### Core
- **Flutter**: 3.10.5+
- **Dart**: 3.0.0+
- **Arquitectura**: Clean Architecture + BLoC Pattern

### Dependencias Principales
- `flutter_bloc`: Gestión de estado
- `shared_preferences`: Persistencia local
- `maplibre_gl`: Mapas interactivos
- `google_fonts`: Tipografía Inter
- `geolocator`: Geolocalización
- `url_launcher`: Enlaces externos

## 📊 Datos del Proyecto

### Venues
- **Total**: 28 venues
- **Ubicación**: Coro, Estado Falcón, Venezuela
- **Categorías**: Gastrobar, Discoteca, Café Cultural, Centro Recreativo
- **Moods**: Chill, Rumba, Cultural, Gastro

### Características por Venue
- Información básica (nombre, tipo, descripción, rating)
- Ubicación GPS real
- Contacto (teléfono, WhatsApp, Instagram, Facebook, email)
- Galería de imágenes (opcional)
- Features (planta eléctrica, A/C, métodos de pago, parking)
- Horarios de funcionamiento

## 🎨 Diseño

### Tema
- **Estilo**: Dark theme
- **Colores**: Slate-950 background, gradientes cyan-purple
- **Tipografía**: Inter (Google Fonts)
- **Iconos**: Material Design

### Navegación
- Bottom navigation con 3 pestañas
- IndexedStack para optimización
- Lazy loading del mapa

## 🔧 Configuración Importante

### Android
- **applicationId**: `com.partymap.app`
- **minSdk**: 21
- **targetSdk**: 34
- **Permisos**: Internet, ubicación, teléfono

### Archivos Clave
- `lib/features/events/data/venue_data.dart`: Todos los datos de venues
- `lib/core/services/`: Servicios de persistencia
- `lib/features/navigation/main_navigation_wrapper.dart`: Navegación principal

## 🐛 Problemas Conocidos

1. **Emuladores**: Enlaces de teléfono copian al portapapeles
2. **Mapas**: Requiere conexión a internet
3. **Prints de debug**: Algunos prints en map_page.dart (no críticos)

## 📝 Notas para el Desarrollo

### Agregar Nuevos Venues
1. Editar `lib/features/events/data/venue_data.dart`
2. Agregar imágenes en `assets/images/venues/`
3. Actualizar `pubspec.yaml` si es necesario
4. Incrementar versión en `android/app/build.gradle`

### Modificar Features
- Editar `lib/features/events/domain/entities/venue.dart`
- Actualizar UI en `lib/features/events/presentation/pages/venue_detail_page.dart`

### Testing
```bash
flutter analyze          # Análisis de código
flutter test            # Tests unitarios (cuando se implementen)
```

## 📞 Contacto y Soporte

- **Documentación**: Ver `README.md` y `DOCUMENTATION.md`
- **Datos raw**: Ver `new_venues_raw.txt` para información adicional de venues
- **APK**: Disponible en `build/app/outputs/flutter-apk/app-release.apk`

## 🚀 Próximos Pasos Sugeridos

1. **Implementar tests unitarios**
2. **Agregar sistema de reseñas**
3. **Optimizar imágenes y assets**
4. **Implementar CRUD de venues**
5. **Agregar notificaciones push**

---

**¡El proyecto está listo para continuar el desarrollo!**  
**Versión**: 1.0.3 (Build 4)  
**Fecha**: Diciembre 2024