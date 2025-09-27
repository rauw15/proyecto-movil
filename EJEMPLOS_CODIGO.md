# 💻 Ejemplos de Código Detallados

## 📋 **Índice de Ejemplos**

1. [Configuración Completa del Provider](#1-configuración-completa-del-provider)
2. [Implementación de Animaciones](#2-implementación-de-animaciones)
3. [Widgets Personalizados](#3-widgets-personalizados)
4. [Gestión de Estado Avanzada](#4-gestión-de-estado-avanzada)
5. [Efectos Visuales](#5-efectos-visuales)

---

## 1. Configuración Completa del Provider

### **1.1 Provider con Múltiples ViewModels**

```dart
// main.dart - Configuración completa con múltiples providers
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/memories_viewmodel.dart';
import 'viewmodels/theme_viewmodel.dart';
import 'viewmodels/settings_viewmodel.dart';

void main() {
  runApp(const RomanticMemoriesApp());
}

class RomanticMemoriesApp extends StatelessWidget {
  const RomanticMemoriesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provider principal para recuerdos
        ChangeNotifierProvider(
          create: (context) => MemoriesViewModel(),
        ),
        // Provider para tema
        ChangeNotifierProvider(
          create: (context) => ThemeViewModel(),
        ),
        // Provider para configuraciones
        ChangeNotifierProvider(
          create: (context) => SettingsViewModel(),
        ),
      ],
      child: Consumer<ThemeViewModel>(
        builder: (context, themeViewModel, child) {
          return MaterialApp(
            title: 'Nuestros Recuerdos',
            theme: themeViewModel.lightTheme,
            darkTheme: themeViewModel.darkTheme,
            themeMode: themeViewModel.themeMode,
            home: const HomeView(),
          );
        },
      ),
    );
  }
}
```

### **1.2 Consumer Selector para Optimización**

```dart
// Uso de Selector para escuchar solo cambios específicos
class MemoryCard extends StatelessWidget {
  final String memoryId;

  const MemoryCard({super.key, required this.memoryId});

  @override
  Widget build(BuildContext context) {
    return Selector<MemoriesViewModel, bool>(
      selector: (context, viewModel) => 
          viewModel.getMemoryById(memoryId)?.isFavorite ?? false,
      builder: (context, isFavorite, child) {
        return Card(
          child: Column(
            children: [
              // Contenido de la tarjeta
              Text('Recuerdo'),
              Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.grey,
              ),
            ],
          ),
        );
      },
    );
  }
}
```

---

## 2. Implementación de Animaciones

### **2.1 Animación Compleja con Múltiples Controllers**

```dart
class AnimatedMemoryCard extends StatefulWidget {
  final Memory memory;

  const AnimatedMemoryCard({super.key, required this.memory});

  @override
  State<AnimatedMemoryCard> createState() => _AnimatedMemoryCardState();
}

class _AnimatedMemoryCardState extends State<AnimatedMemoryCard>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    
    // Controller para animación de escala
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    // Controller para animación de desvanecimiento
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    // Controller para animación de deslizamiento
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    // Configuración de animaciones
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutBack,
    ));

    // Iniciar animaciones secuencialmente
    _startAnimations();
  }

  void _startAnimations() async {
    await _fadeController.forward();
    await _slideController.forward();
    await _scaleController.forward();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _scaleAnimation,
        _fadeAnimation,
        _slideAnimation,
      ]),
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: Card(
                child: Column(
                  children: [
                    // Contenido de la tarjeta
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
```

### **2.2 Hero Animation Personalizada**

```dart
class HeroMemoryCard extends StatelessWidget {
  final Memory memory;

  const HeroMemoryCard({super.key, required this.memory});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'memory_${memory.id}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    MemoryDetailPage(memory: memory),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  const begin = Offset(0.0, 1.0);
                  const end = Offset.zero;
                  const curve = Curves.easeInOut;

                  var tween = Tween(begin: begin, end: end).chain(
                    CurveTween(curve: curve),
                  );

                  return SlideTransition(
                    position: animation.drive(tween),
                    child: child,
                  );
                },
              ),
            );
          },
          child: Card(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    memory.imagePath,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    memory.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

---

## 3. Widgets Personalizados

### **3.1 Widget de Confetti Personalizado**

```dart
class CustomConfettiWidget extends StatefulWidget {
  final VoidCallback onAnimationFinished;
  final Duration duration;

  const CustomConfettiWidget({
    super.key,
    required this.onAnimationFinished,
    this.duration = const Duration(seconds: 3),
  });

  @override
  State<CustomConfettiWidget> createState() => _CustomConfettiWidgetState();
}

class _CustomConfettiWidgetState extends State<CustomConfettiWidget>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<Offset>> _particleAnimations;
  late List<Animation<double>> _rotationAnimations;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    // Crear múltiples partículas animadas
    _particleAnimations = List.generate(20, (index) {
      return Tween<Offset>(
        begin: Offset(
          (index % 4 - 1.5) * 50.0,
          -100.0,
        ),
        end: Offset(
          (index % 4 - 1.5) * 50.0 + (index % 3 - 1) * 100.0,
          500.0,
        ),
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ));
    });

    _rotationAnimations = List.generate(20, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 2 * 3.14159,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Curves.linear,
      ));
    });

    _controller.forward().then((_) {
      widget.onAnimationFinished();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          children: List.generate(20, (index) {
            return Positioned(
              left: MediaQuery.of(context).size.width / 2,
              top: MediaQuery.of(context).size.height / 2,
              child: Transform.translate(
                offset: _particleAnimations[index].value,
                child: Transform.rotate(
                  angle: _rotationAnimations[index].value,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _getRandomColor(),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Color _getRandomColor() {
    final colors = [
      Colors.red,
      Colors.pink,
      Colors.purple,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.orange,
    ];
    return colors[DateTime.now().millisecond % colors.length];
  }
}
```

### **3.2 Widget de Indicador de Progreso Personalizado**

```dart
class CustomProgressIndicator extends StatefulWidget {
  final double progress;
  final Color activeColor;
  final Color inactiveColor;
  final int totalSteps;

  const CustomProgressIndicator({
    super.key,
    required this.progress,
    this.activeColor = Colors.pink,
    this.inactiveColor = Colors.grey,
    this.totalSteps = 5,
  });

  @override
  State<CustomProgressIndicator> createState() => _CustomProgressIndicatorState();
}

class _CustomProgressIndicatorState extends State<CustomProgressIndicator>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.0,
      end: widget.progress,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void didUpdateWidget(CustomProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _animation = Tween<double>(
        begin: oldWidget.progress,
        end: widget.progress,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ));
      _animationController.forward();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Row(
          children: List.generate(widget.totalSteps, (index) {
            final stepProgress = (index + 1) / widget.totalSteps;
            final isActive = _animation.value >= stepProgress;
            
            return Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                height: 4,
                decoration: BoxDecoration(
                  color: isActive ? widget.activeColor : widget.inactiveColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
```

---

## 4. Gestión de Estado Avanzada

### **4.1 ViewModel con Estados Complejos**

```dart
enum MemoryState { loading, loaded, error, empty }

class AdvancedMemoriesViewModel extends ChangeNotifier {
  List<Memory> _memories = [];
  MemoryState _state = MemoryState.loading;
  String? _errorMessage;
  String _searchQuery = '';
  MemorySortType _sortType = MemorySortType.date;

  // Getters
  List<Memory> get memories => _getFilteredMemories();
  MemoryState get state => _state;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  MemorySortType get sortType => _sortType;

  // Métodos privados
  List<Memory> _getFilteredMemories() {
    var filteredMemories = _memories.where((memory) {
      return memory.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             memory.description.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    // Aplicar ordenamiento
    switch (_sortType) {
      case MemorySortType.date:
        filteredMemories.sort((a, b) => b.date.compareTo(a.date));
        break;
      case MemorySortType.title:
        filteredMemories.sort((a, b) => a.title.compareTo(b.title));
        break;
      case MemorySortType.favorites:
        filteredMemories.sort((a, b) {
          if (a.isFavorite && !b.isFavorite) return -1;
          if (!a.isFavorite && b.isFavorite) return 1;
          return 0;
        });
        break;
    }

    return filteredMemories;
  }

  // Métodos públicos
  Future<void> loadMemories() async {
    _setState(MemoryState.loading);
    try {
      final response = await rootBundle.loadString('assets/data/memories.json');
      final data = json.decode(response);
      
      _memories = (data['memories'] as List)
          .map((json) => Memory.fromJson(json))
          .toList();
      
      _setState(_memories.isEmpty ? MemoryState.empty : MemoryState.loaded);
    } catch (e) {
      _errorMessage = 'Error al cargar los recuerdos: $e';
      _setState(MemoryState.error);
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSortType(MemorySortType sortType) {
    _sortType = sortType;
    notifyListeners();
  }

  void toggleFavorite(String memoryId) {
    final index = _memories.indexWhere((memory) => memory.id == memoryId);
    if (index != -1) {
      _memories[index] = _memories[index].copyWith(
        isFavorite: !_memories[index].isFavorite,
      );
      notifyListeners();
    }
  }

  void _setState(MemoryState state) {
    _state = state;
    notifyListeners();
  }
}

enum MemorySortType { date, title, favorites }
```

### **4.2 Provider con Selector Avanzado**

```dart
class MemoryList extends StatelessWidget {
  const MemoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<AdvancedMemoriesViewModel, ({
      List<Memory> memories,
      MemoryState state,
      String? errorMessage,
    })>(
      selector: (context, viewModel) => (
        memories: viewModel.memories,
        state: viewModel.state,
        errorMessage: viewModel.errorMessage,
      ),
      builder: (context, data, child) {
        switch (data.state) {
          case MemoryState.loading:
            return const Center(child: CircularProgressIndicator());
          case MemoryState.error:
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(data.errorMessage ?? 'Error desconocido'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<AdvancedMemoriesViewModel>().loadMemories();
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          case MemoryState.empty:
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.photo_library, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No hay recuerdos disponibles'),
                ],
              ),
            );
          case MemoryState.loaded:
            return ListView.builder(
              itemCount: data.memories.length,
              itemBuilder: (context, index) {
                final memory = data.memories[index];
                return MemoryCard(memory: memory);
              },
            );
        }
      },
    );
  }
}
```

---

## 5. Efectos Visuales

### **5.1 ShaderMask Personalizado**

```dart
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final List<Color> gradientColors;
  final TextAlign? textAlign;

  const GradientText(
    this.text, {
    super.key,
    this.style,
    this.gradientColors = const [Colors.pink, Colors.purple],
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: gradientColors,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bounds),
      child: Text(
        text,
        style: style?.copyWith(color: Colors.white),
        textAlign: textAlign,
      ),
    );
  }
}

// Uso del widget
GradientText(
  'Nuestros Recuerdos',
  style: const TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
  ),
  gradientColors: const [
    Color(0xFFFF6B6B),
    Color(0xFFFF8E53),
    Color(0xFFFFE66D),
  ],
)
```

### **5.2 CustomPaint para Efectos Personalizados**

```dart
class HeartBackground extends CustomPainter {
  final Color color;
  final double opacity;

  HeartBackground({
    this.color = Colors.pink,
    this.opacity = 0.1,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(opacity)
      ..style = PaintingStyle.fill;

    final path = Path();
    
    // Dibujar múltiples corazones de diferentes tamaños
    for (int i = 0; i < 5; i++) {
      final heartSize = 20.0 + (i * 10);
      final x = (i * size.width / 5) + heartSize;
      final y = size.height / 2 + (i % 2 == 0 ? -20 : 20);
      
      _drawHeart(canvas, paint, x, y, heartSize);
    }
  }

  void _drawHeart(Canvas canvas, Paint paint, double x, double y, double size) {
    final path = Path();
    
    // Crear forma de corazón
    path.moveTo(x, y + size / 4);
    path.quadraticBezierTo(x, y, x + size / 4, y);
    path.quadraticBezierTo(x + size / 2, y, x + size / 2, y + size / 4);
    path.quadraticBezierTo(x + size / 2, y + size / 2, x + size / 4, y + size);
    path.quadraticBezierTo(x, y + size / 2, x, y + size / 4);
    path.quadraticBezierTo(x, y, x - size / 4, y);
    path.quadraticBezierTo(x - size / 2, y, x - size / 2, y + size / 4);
    path.quadraticBezierTo(x - size / 2, y + size / 2, x - size / 4, y + size);
    path.quadraticBezierTo(x, y + size / 2, x, y + size / 4);
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Uso del CustomPaint
Container(
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFFFE5E5),
        Color(0xFFFFF0F0),
      ],
    ),
  ),
  child: CustomPaint(
    painter: HeartBackground(
      color: Colors.pink,
      opacity: 0.05,
    ),
    child: const Center(
      child: Text('Contenido'),
    ),
  ),
)
```

### **5.3 Animación de Partículas**

```dart
class ParticleAnimation extends StatefulWidget {
  final Widget child;

  const ParticleAnimation({super.key, required this.child});

  @override
  State<ParticleAnimation> createState() => _ParticleAnimationState();
}

class _ParticleAnimationState extends State<ParticleAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<Particle> _particles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );

    _particles = List.generate(50, (index) => Particle());

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: ParticlePainter(_particles, _controller.value),
          child: widget.child,
        );
      },
    );
  }
}

class Particle {
  late double x;
  late double y;
  late double velocity;
  late double size;
  late Color color;

  Particle() {
    reset();
  }

  void reset() {
    x = Random().nextDouble() * 400;
    y = Random().nextDouble() * 800;
    velocity = Random().nextDouble() * 2 + 0.5;
    size = Random().nextDouble() * 4 + 1;
    color = Colors.white.withOpacity(Random().nextDouble() * 0.5 + 0.2);
  }

  void update() {
    y -= velocity;
    if (y < -10) {
      reset();
    }
  }
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final double animationValue;

  ParticlePainter(this.particles, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      particle.update();
      
      final paint = Paint()
        ..color = particle.color
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(particle.x, particle.y),
        particle.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
```

---

## 📝 **Notas de Implementación**

### **Mejores Prácticas:**

1. **Siempre usar `notifyListeners()`** después de modificar el estado en ViewModels
2. **Disponer los AnimationControllers** en el método `dispose()`
3. **Usar Selector** cuando solo necesites escuchar cambios específicos
4. **Implementar error handling** en métodos asíncronos
5. **Usar `const` constructors** cuando sea posible para optimización

### **Patrones de Optimización:**

- **Consumer vs Selector**: Usar Selector para cambios específicos
- **AnimatedBuilder**: Para animaciones complejas
- **CustomPainter**: Para efectos visuales personalizados
- **Hero animations**: Para transiciones suaves entre pantallas

---

*Este archivo contiene ejemplos avanzados de implementación que complementan el reporte técnico principal.*
