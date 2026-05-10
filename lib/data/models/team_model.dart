class TeamModel {
  final String id;
  final String name;
  final String description;
  final List<String> memberIds;
  final String leaderId;

  TeamModel({
    required this.id,
    required this.name,
    required this.description,
    required this.memberIds,
    required this.leaderId,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'description': description,
        'memberIds': memberIds,
        'leaderId': leaderId,
      };

  factory TeamModel.fromMap(Map<String, dynamic> map) => TeamModel(
        id: map['id'] ?? '',
        name: map['name'] ?? '',
        description: map['description'] ?? '',
        memberIds: List<String>.from(map['memberIds'] ?? []),
        leaderId: map['leaderId'] ?? '',
      );
}
