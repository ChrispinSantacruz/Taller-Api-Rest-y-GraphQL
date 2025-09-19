class Launch {
  final String? missionName;
  final String? launchDateLocal;
  final String? rocketName;

  Launch({this.missionName, this.launchDateLocal, this.rocketName});

  factory Launch.fromJson(Map<String, dynamic> json) {
    return Launch(
      missionName: json['mission_name'] as String?,
      launchDateLocal: json['launch_date_local'] as String?,
      rocketName: json['rocket'] != null ? (json['rocket']['rocket_name'] as String?) : null,
    );
  }
}
