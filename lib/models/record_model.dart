class RecordModel {
  final int? id;
  final String title;
  final String description;
  final DateTime dateTime;
  final double latitude;
  final double longitude;

  RecordModel({
    this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory RecordModel.fromMap(Map<String, dynamic> map) {
    return RecordModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      dateTime: DateTime.parse(map['dateTime']),
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }
}
