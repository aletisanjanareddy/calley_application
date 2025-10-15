class CallModel {
  final String id;
  final String? callerName;
  final String? status;
  final String? duration;

  CallModel({
    required this.id,
    this.callerName,
    this.status,
    this.duration,
  });

  factory CallModel.fromJson(Map<String, dynamic> json) {
    return CallModel(
      id: json['id'].toString(),
      callerName: json['caller_name'] ?? json['from'] ?? '',
      status: json['status'] ?? '',
      duration: json['duration']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'caller_name': callerName,
      'status': status,
      'duration': duration,
    };
  }
}
