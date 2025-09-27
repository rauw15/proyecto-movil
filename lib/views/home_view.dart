import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../viewmodels/memories_viewmodel.dart';
import '../models/memory.dart';
import 'widgets/surprise_button.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFE5E5),
              Color(0xFFFFF0F0),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: SafeArea(
          child: Consumer<MemoriesViewModel>(
            builder: (context, viewModel, child) {
              if (viewModel.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF6B6B)),
                  ),
                );
              }

              return Column(
                children: [
                  // Header romántico
                  _buildHeader(context, viewModel),
                  
                  // Mensaje de sorpresa
                  const SurpriseMessage(),
                  
                  // Carrusel de recuerdos
                  Expanded(
                    child: _buildMemoriesCarousel(context, viewModel),
                  ),
                  
                  // Botón de sorpresa
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: const SurpriseButton(),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, MemoriesViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Título principal
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [
                Color(0xFFFF6B6B),
                Color(0xFFFF8E53),
                Color(0xFFFFE66D),
              ],
            ).createShader(bounds),
            child: Text(
              'Nuestros Recuerdos',
              style: GoogleFonts.dancingScript(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Subtítulo
          Text(
            'Cada momento contigo es especial',
            style: GoogleFonts.quicksand(
              fontSize: 16,
              color: const Color(0xFF7F8C8D),
              fontStyle: FontStyle.italic,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Estadísticas
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatCard(
                'Total',
                viewModel.totalMemories.toString(),
                Icons.photo_library,
                const Color(0xFF54A0FF),
              ),
              _buildStatCard(
                'Favoritos',
                viewModel.favoriteCount.toString(),
                Icons.favorite,
                const Color(0xFFFF6B6B),
              ),
              _buildStatCard(
                'Amor',
                '∞',
                Icons.favorite,
                const Color(0xFFFF9FF3),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.quicksand(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.quicksand(
              fontSize: 12,
              color: const Color(0xFF7F8C8D),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemoriesCarousel(BuildContext context, MemoriesViewModel viewModel) {
    return _MemoriesCarouselWidget(
      memories: viewModel.memories,
      viewModel: viewModel,
      onTap: (memory) => _showMemoryDetail(context, memory, viewModel),
    );
  }

  void _showMemoryDetail(BuildContext context, Memory memory, MemoriesViewModel viewModel) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => MemoryDetailModal(
        memory: memory,
        viewModel: viewModel,
      ),
    );
  }
}

// Modal de detalles del recuerdo
class MemoryDetailModal extends StatefulWidget {
  final Memory memory;
  final MemoriesViewModel viewModel;

  const MemoryDetailModal({
    super.key,
    required this.memory,
    required this.viewModel,
  });

  @override
  State<MemoryDetailModal> createState() => _MemoryDetailModalState();
}

class _MemoryDetailModalState extends State<MemoryDetailModal>
    with TickerProviderStateMixin {
  late AnimationController _heartAnimationController;
  late Animation<double> _heartScaleAnimation;

  @override
  void initState() {
    super.initState();
    
    _heartAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _heartScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _heartAnimationController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _heartAnimationController.dispose();
    super.dispose();
  }

  void _toggleFavorite() {
    widget.viewModel.toggleFavorite(widget.memory.id);
    
    if (!widget.memory.isFavorite) {
      _heartAnimationController.forward().then((_) {
        _heartAnimationController.reverse();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: Column(
            children: [
              // Handle para arrastrar
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              // Contenido del modal
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header con título y botón de favorito
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.memory.title,
                              style: GoogleFonts.quicksand(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF2C3E50),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: _toggleFavorite,
                            child: AnimatedBuilder(
                              animation: _heartScaleAnimation,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale: _heartScaleAnimation.value,
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: widget.memory.isFavorite
                                          ? const Color(0xFFFFE5E5)
                                          : Colors.grey[100],
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      widget.memory.isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: widget.memory.isFavorite
                                          ? const Color(0xFFFF6B6B)
                                          : const Color(0xFF666666),
                                      size: 28,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 8),
                      
                      // Fecha
                      Text(
                        widget.memory.date,
                        style: GoogleFonts.quicksand(
                          fontSize: 16,
                          color: const Color(0xFF7F8C8D),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Imagen
                      Container(
                        width: double.infinity,
                        height: 250,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFFF9A9E),
                              const Color(0xFFFECFEF),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            widget.memory.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.photo_library,
                                      size: 80,
                                      color: Colors.white70,
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      'Recuerdo Especial',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Descripción completa
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFFFFF8F8),
                              const Color(0xFFFFF0F0),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          widget.memory.description,
                          style: GoogleFonts.quicksand(
                            fontSize: 16,
                            color: const Color(0xFF2C3E50),
                            height: 1.6,
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Botón de cerrar
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF6B6B),
                                Color(0xFFFF8E53),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Text(
                            'Cerrar',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.quicksand(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Widget del carrusel con indicador dinámico
class _MemoriesCarouselWidget extends StatefulWidget {
  final List<Memory> memories;
  final MemoriesViewModel viewModel;
  final Function(Memory) onTap;

  const _MemoriesCarouselWidget({
    required this.memories,
    required this.viewModel,
    required this.onTap,
  });

  @override
  State<_MemoriesCarouselWidget> createState() => _MemoriesCarouselWidgetState();
}

class _MemoriesCarouselWidgetState extends State<_MemoriesCarouselWidget> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Indicador de página dinámico
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.memories.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: _currentPage == index 
                      ? const Color(0xFFFF6B6B)
                      : const Color(0xFFFFB3BA),
                ),
              ),
            ),
          ),
        ),
        
        // Carrusel horizontal
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.memories.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              final memory = widget.memories[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GestureDetector(
                  onTap: () => widget.onTap(memory),
                  onDoubleTap: () => widget.viewModel.toggleFavorite(memory.id),
                  child: _buildCarouselCard(memory, context),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCarouselCard(Memory memory, BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: memory.isFavorite
                    ? [
                        const Color(0xFFFFE5E5),
                        const Color(0xFFFFB3BA),
                      ]
                    : [
                        const Color(0xFFFFFFFF),
                        const Color(0xFFF8F9FA),
                      ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen principal
                Expanded(
                  flex: 3,
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFFF9A9E),
                              const Color(0xFFFECFEF),
                            ],
                          ),
                        ),
                        child: Image.asset(
                          memory.imagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return _buildPlaceholderImage();
                          },
                        ),
                      ),
                      // Overlay con gradiente
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.3),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Botón de favorito
                      Positioned(
                        top: 15,
                        right: 15,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            memory.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: memory.isFavorite
                                ? const Color(0xFFFF6B6B)
                                : const Color(0xFF666666),
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Contenido de la tarjeta
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Título
                        Text(
                          memory.title,
                          style: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2C3E50),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Fecha
                        Text(
                          memory.date,
                          style: GoogleFonts.quicksand(
                            fontSize: 14,
                            color: const Color(0xFF7F8C8D),
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Descripción corta
                        Expanded(
                          child: Text(
                            memory.description,
                            style: GoogleFonts.quicksand(
                              fontSize: 14,
                              color: const Color(0xFF34495E),
                              height: 1.4,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Botón para ver más
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF6B6B),
                                Color(0xFFFF8E53),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Toca para ver más',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.quicksand(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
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

  Widget _buildPlaceholderImage() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFFF9A9E),
            const Color(0xFFFECFEF),
          ],
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.photo_library,
              size: 64,
              color: Colors.white70,
            ),
            SizedBox(height: 12),
            Text(
              'Recuerdo Especial',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget para mostrar instrucciones
class InstructionsOverlay extends StatelessWidget {
  const InstructionsOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.touch_app,
            size: 48,
            color: const Color(0xFFFF6B6B),
          ),
          const SizedBox(height: 16),
          Text(
            '¡Interactúa con los recuerdos!',
            style: GoogleFonts.quicksand(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '• Toca para expandir\n• Doble toque para marcar como favorito\n• Presiona "Sorpresa" para un mensaje especial',
            style: GoogleFonts.quicksand(
              fontSize: 14,
              color: const Color(0xFF7F8C8D),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B6B),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              '¡Empezar!',
              style: GoogleFonts.quicksand(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
