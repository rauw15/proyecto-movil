import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import '../../viewmodels/memories_viewmodel.dart';

class SurpriseButton extends StatefulWidget {
  const SurpriseButton({super.key});

  @override
  State<SurpriseButton> createState() => _SurpriseButtonState();
}

class _SurpriseButtonState extends State<SurpriseButton>
    with TickerProviderStateMixin {
  late AnimationController _buttonAnimationController;
  late AnimationController _pulseAnimationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pulseAnimation;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    
    _buttonAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _buttonAnimationController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseAnimationController,
      curve: Curves.easeInOut,
    ));

    // Iniciar animación de pulso continua
    _pulseAnimationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _buttonAnimationController.dispose();
    _pulseAnimationController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _onPressed() async {
    final viewModel = Provider.of<MemoriesViewModel>(context, listen: false);
    
    // Animación del botón
    _buttonAnimationController.forward().then((_) {
      _buttonAnimationController.reverse();
    });

    // Activar confetti
    _confettiController.play();
    
    // Mostrar sorpresa en el ViewModel
    viewModel.showSurprise();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MemoriesViewModel>(
      builder: (context, viewModel, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Confetti
            if (viewModel.showConfetti)
              Positioned.fill(
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirection: -3.14159 / 2, // Hacia arriba
                  emissionFrequency: 0.05,
                  numberOfParticles: 20,
                  gravity: 0.3,
                  shouldLoop: false,
                  colors: const [
                    Color(0xFFFF6B6B),
                    Color(0xFFFFE66D),
                    Color(0xFFFF8E53),
                    Color(0xFFFF9FF3),
                    Color(0xFF54A0FF),
                  ],
                ),
              ),
            
            // Botón principal
            AnimatedBuilder(
              animation: Listenable.merge([_scaleAnimation, _pulseAnimation]),
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value * _pulseAnimation.value,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF6B6B).withValues(alpha: 0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: _onPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6B6B),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.card_giftcard,
                            size: 24,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Sorpresa',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class SurpriseMessage extends StatelessWidget {
  const SurpriseMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MemoriesViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.showConfetti && viewModel.surpriseMessage.isNotEmpty) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFFFE5E5),
                  const Color(0xFFFFB3BA),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              viewModel.surpriseMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2C3E50),
                height: 1.4,
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
