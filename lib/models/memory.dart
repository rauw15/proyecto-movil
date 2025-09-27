class Memory {
  final String id;
  final String title;
  final String date;
  final String description;
  final String imagePath;
  final bool isFavorite;
  final bool isExpanded;

  Memory({
    required this.id,
    required this.title,
    required this.date,
    required this.description,
    required this.imagePath,
    this.isFavorite = false,
    this.isExpanded = false,
  });

  Memory copyWith({
    String? id,
    String? title,
    String? date,
    String? description,
    String? imagePath,
    bool? isFavorite,
    bool? isExpanded,
  }) {
    return Memory(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      isFavorite: isFavorite ?? this.isFavorite,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }

  factory Memory.fromJson(Map<String, dynamic> json) {
    return Memory(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      date: json['date'] ?? '',
      description: json['description'] ?? '',
      imagePath: json['imagePath'] ?? '',
      isFavorite: json['isFavorite'] ?? false,
      isExpanded: json['isExpanded'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'date': date,
      'description': description,
      'imagePath': imagePath,
      'isFavorite': isFavorite,
      'isExpanded': isExpanded,
    };
  }

  @override
  String toString() {
    return 'Memory(id: $id, title: $title, date: $date, isFavorite: $isFavorite, isExpanded: $isExpanded)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Memory && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
