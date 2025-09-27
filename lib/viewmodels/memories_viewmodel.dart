import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../models/memory.dart';

class MemoriesViewModel extends ChangeNotifier {
  List<Memory> _memories = [];
  bool _isLoading = true;
  bool _showConfetti = false;
  String _surpriseMessage = '';

  List<Memory> get memories => _memories;
  bool get isLoading => _isLoading;
  bool get showConfetti => _showConfetti;
  String get surpriseMessage => _surpriseMessage;

  List<Memory> get favoriteMemories => 
      _memories.where((memory) => memory.isFavorite).toList();

  MemoriesViewModel() {
    _loadMemories();
  }

  Future<void> _loadMemories() async {
    try {
      _isLoading = true;
      notifyListeners();

      final String response = await rootBundle.loadString('assets/data/memories.json');
      final data = await json.decode(response);
      
      _memories = (data['memories'] as List)
          .map((json) => Memory.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint('Error loading memories: $e');
      // Cargar datos de ejemplo si falla el JSON
      _loadDefaultMemories();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _loadDefaultMemories() {
    _memories = [
      Memory(
        id: '1',
        title: 'Nuestro Primer Encuentro',
        date: '14 de Febrero, 2023',
        description: 'El día que nuestros ojos se encontraron por primera vez...',
        imagePath: 'assets/images/memory1.jpg',
      ),
      Memory(
        id: '2',
        title: 'La Primera Cita',
        date: '21 de Febrero, 2023',
        description: 'Nuestra primera cita en el parque bajo las estrellas...',
        imagePath: 'assets/images/memory2.jpg',
      ),
      Memory(
        id: '3',
        title: 'El Día que Dijiste "Sí"',
        date: '15 de Junio, 2023',
        description: 'Cuando me preguntaste si quería ser tu novio oficial...',
        imagePath: 'assets/images/memory3.jpg',
      ),
    ];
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

  void toggleExpanded(String memoryId) {
    final index = _memories.indexWhere((memory) => memory.id == memoryId);
    if (index != -1) {
      _memories[index] = _memories[index].copyWith(
        isExpanded: !_memories[index].isExpanded,
      );
      notifyListeners();
    }
  }

  void showSurprise() {
    final messages = [
      '¡Te amo más que las estrellas en el cielo! ✨',
      'Eres mi razón para sonreír todos los días 😊',
      'Contigo, cada día es una nueva aventura 🚀',
      'Tu amor es mi mayor tesoro 💎',
      'Eres la persona más especial de mi vida 💕',
      'Gracias por hacer mis días perfectos 🌟',
      'Tu sonrisa es mi lugar favorito 🏠',
      'Eres mi media naranja perfecta 🍊',
    ];

    _surpriseMessage = messages[DateTime.now().millisecond % messages.length];
    _showConfetti = true;
    notifyListeners();

    // Ocultar confetti después de 3 segundos
    Future.delayed(const Duration(seconds: 3), () {
      _showConfetti = false;
      notifyListeners();
    });
  }

  void hideConfetti() {
    _showConfetti = false;
    notifyListeners();
  }

  Memory? getMemoryById(String id) {
    try {
      return _memories.firstWhere((memory) => memory.id == id);
    } catch (e) {
      return null;
    }
  }

  int get totalMemories => _memories.length;
  int get favoriteCount => favoriteMemories.length;
}
