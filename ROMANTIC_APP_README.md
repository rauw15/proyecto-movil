# 💕 Aplicación Romántica de Recuerdos 💕

Una aplicación móvil en Flutter que implementa el patrón arquitectónico MVVM con Provider, diseñada como un regalo romántico especial.

## 🌟 Características

### Arquitectura MVVM
- **Models**: `lib/models/memory.dart` - Definición de entidades
- **ViewModels**: `lib/viewmodels/memories_viewmodel.dart` - Lógica de negocio
- **Views**: `lib/views/` - Interfaz de usuario

### Gestión de Estado
- Uso de **Provider** para comunicación entre View y ViewModel
- Estado reactivo con `ChangeNotifier`

### Interfaz Romántica
- **Colores**: Rosa, coral, marfil con gradientes suaves
- **Tipografías**: Dancing Script para títulos, Quicksand para texto
- **Animaciones**: AnimatedContainer, Hero, FadeTransition
- **Widgets avanzados**: GridView, Stack, ClipRRect, ShaderMask

### Funcionalidades
- 📱 Grid de recuerdos interactivo
- ❤️ Sistema de favoritos con animación de latido
- 🎁 Botón de sorpresa con confetti
- 📖 Expansión de tarjetas para leer detalles
- 🎨 Interfaz visualmente rica

## 🚀 Cómo Ejecutar

1. **Instalar dependencias**:
   ```bash
   flutter pub get
   ```

2. **Agregar imágenes** (opcional):
   - Coloca imágenes románticas en `assets/images/`
   - Nombres: `memory1.jpg`, `memory2.jpg`, etc.
   - La app funciona sin imágenes (muestra placeholders)

3. **Ejecutar la aplicación**:
   ```bash
   flutter run
   ```

## 📁 Estructura del Proyecto

```
lib/
├── models/
│   └── memory.dart              # Modelo de datos
├── viewmodels/
│   └── memories_viewmodel.dart  # Lógica de negocio
├── views/
│   ├── home_view.dart           # Pantalla principal
│   └── widgets/
│       ├── memory_card.dart     # Tarjeta de recuerdo
│       └── surprise_button.dart # Botón con confetti
└── main.dart                    # Punto de entrada

assets/
├── data/
│   └── memories.json           # Datos de ejemplo
└── images/                     # Imágenes románticas
```

## 🎨 Personalización

### Modificar Recuerdos
Edita `assets/data/memories.json` para cambiar:
- Títulos de recuerdos
- Fechas especiales
- Descripciones románticas
- Rutas de imágenes

### Cambiar Colores
Modifica los colores en:
- `main.dart` - Tema principal
- `home_view.dart` - Gradientes de fondo
- `memory_card.dart` - Colores de tarjetas

### Agregar Nuevas Funcionalidades
- Nuevas animaciones en `memory_card.dart`
- Mensajes de sorpresa en `memories_viewmodel.dart`
- Widgets adicionales en `views/widgets/`

## 💝 Características Románticas

- **Mensajes de amor**: Mensajes aleatorios al presionar "Sorpresa"
- **Animaciones suaves**: Transiciones elegantes
- **Colores cálidos**: Paleta romántica
- **Interacciones táctiles**: Doble tap para favoritos
- **Efectos visuales**: Confetti y gradientes

## 🔧 Dependencias

- `provider: ^6.1.2` - Gestión de estado
- `confetti: ^0.7.0` - Efectos de confetti
- `google_fonts: ^6.2.1` - Tipografías elegantes

## 📱 Compatibilidad

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Desktop (Windows, macOS, Linux)

## 💌 Mensaje Especial

Esta aplicación fue creada con mucho amor y cuidado para ser un regalo especial. Cada detalle fue pensado para crear una experiencia romántica y memorable.

¡Que disfruten de todos sus recuerdos juntos! 💕

---

**Desarrollado con ❤️ usando Flutter**
