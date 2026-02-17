class Event {
  final String id;
  final String title;
  final String description;
  final String categoryId;
  final DateTime dateTime;
  final String location;

  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.dateTime,
    required this.location,
  });

  Event copyWith({
    String? title,
    String? description,
    String? categoryId,
    DateTime? dateTime,
    String? location,
  }) {
    return Event(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'categoryId': categoryId,
    'dateTime': dateTime.toIso8601String(),
    'location': location,
  };

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      categoryId: json['categoryId'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      location: json['location'] as String? ?? '',
    );
  }
}
