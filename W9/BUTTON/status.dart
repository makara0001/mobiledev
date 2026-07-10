class ButtonStatus {
  final String name;
  final bool selected;

  ButtonStatus({required this.name, required this.selected});

  ButtonStatus.fromJson(Map<String, dynamic> json)
    : name = json['name'] ?? '',
      selected = json['selected'] ?? false;
}
