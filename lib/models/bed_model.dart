class BedModel {
  final String bedId;
  final String department;
  final String operationalState;
  final String sensorState;
  final String? activeEpisodeId;

  const BedModel({
    required this.bedId,
    required this.department,
    required this.operationalState,
    required this.sensorState,
    this.activeEpisodeId,
  });

  bool get hasSensorDiscrepancy {
    if (sensorState == 'SENSOR_FAULT') return true;
    if ((operationalState == 'CLEANING' ||
            operationalState == 'MAINTENANCE' ||
            operationalState == 'AVAILABLE') &&
        sensorState == 'OCCUPIED_SIGNAL') {
      return true;
    }
    return false;
  }

  static bool canMutateBedState(String role) {
    return role == 'Admin' || role == 'Bed Manager' || role == 'Nurse';
  }
}
