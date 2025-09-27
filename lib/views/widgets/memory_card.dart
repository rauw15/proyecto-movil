import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/memory.dart';
import '../../viewmodels/memories_viewmodel.dart';

class MemoryCard extends StatefulWidget {
  final Memory memory;

  const MemoryCard({
    super.key,
    required this.memory,
  });

  @override
  State<MemoryCard> createState() => _MemoryCardState();
}

class _MemoryCardState extends State<MemoryCard>
    with TickerProviderStateMixin {
  late AnimationController _heartAnimationController;
  late AnimationController _expandAnimationController;
  late Animation<double> _heartScaleAnimation;
  late Animation<double> _expandAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    // Animación del corazón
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

    // Animación de expansión
    _expandAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _expandAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _expandAnimationController,
      curve: Curves.easeInOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _expandAnimationController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
    ));

    if (widget.memory.isExpanded) {
      _expandAnimationController.forward();
    }
  }

  @override
  void didUpdateWidget(MemoryCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.memory.isExpanded != oldWidget.memory.isExpanded) {
      if (widget.memory.isExpanded) {
        _expandAnimationController.forward();
      } else {
        _expandAnimationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _heartAnimationController.dispose();
    _expandAnimationController.dispose();
    super.dispose();
  }

  void _onDoubleTap() {
    final viewModel = Provider.of<MemoriesViewModel>(context, listen: false);
    viewModel.toggleFavorite(widget.memory.id);
    
    if (!widget.memory.isFavorite) {
      _heartAnimationController.forward().then((_) {
        _heartAnimationController.reverse();
      });
    }
  }

  void _onTap() {
    final viewModel = Provider.of<MemoriesViewModel>(context, listen: false);
    viewModel.toggleExpanded(widget.memory.id);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MemoriesViewModel>(
      builder: (context, viewModel, child) {
        return AnimatedBuilder(
          animation: _expandAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: 1.0 + (_expandAnimation.value * 0.05),
              child: Card(
                elevation: widget.memory.isExpanded ? 12 : 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: widget.memory.isFavorite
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
                        // Imagen con overlay
                        Stack(
                          children: [
                            Container(
                              height: widget.memory.isExpanded ? 200 : 150,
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
                              child: widget.memory.imagePath.contains('memory')
                                  ? _buildPlaceholderImage()
                                  : Image.asset(
                                      widget.memory.imagePath,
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
                              top: 12,
                              right: 12,
                              child: GestureDetector(
                                onTap: _onDoubleTap,
                                child: AnimatedBuilder(
                                  animation: _heartScaleAnimation,
                                  builder: (context, child) {
                                    return Transform.scale(
                                      scale: _heartScaleAnimation.value,
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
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
                                          widget.memory.isFavorite
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          color: widget.memory.isFavorite
                                              ? const Color(0xFFFF6B6B)
                                              : const Color(0xFF666666),
                                          size: 20,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Contenido de la tarjeta
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Título y fecha
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      widget.memory.title,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2C3E50),
                                      ),
                                    ),
                                  ),
                                  Text(
                                    widget.memory.date,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF7F8C8D),
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              
                              // Descripción con animación
                              SizeTransition(
                                sizeFactor: _expandAnimation,
                                child: FadeTransition(
                                  opacity: _fadeAnimation,
                                  child: Text(
                                    widget.memory.description,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF34495E),
                                      height: 1.4,
                                    ),
                                    maxLines: widget.memory.isExpanded ? null : 2,
                                    overflow: widget.memory.isExpanded
                                        ? TextOverflow.visible
                                        : TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              
                              if (widget.memory.isExpanded) ...[
                                const SizedBox(height: 12),
                                // Botón para contraer
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton.icon(
                                    onPressed: _onTap,
                                    icon: const Icon(
                                      Icons.keyboard_arrow_up,
                                      color: Color(0xFFE74C3C),
                                    ),
                                    label: const Text(
                                      'Menos',
                                      style: TextStyle(
                                        color: Color(0xFFE74C3C),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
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
              size: 48,
              color: Colors.white70,
            ),
            SizedBox(height: 8),
            Text(
              'Recuerdo Especial',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
