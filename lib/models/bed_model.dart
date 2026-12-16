class BedModel {
  /// Integer primary key from the approved physical database schema.
  final int bedId;

  /// Human-readable identifier sourced from bed.bed_number (for example ER-01).
  final String bedCode;
  final String departmentCode;
  final String status;
  final String roomNumber;
  final int floor;

  const BedModel({
    required this.bedId,
    required this.bedCode,
    required this.departmentCode,
    required this.status,
    required this.roomNumber,
    required this.floor,
  });

  static const Set<String> approvedStatuses = {
    'Available',
    'Reserved',
    'Occupied',
    'Unavailable',
    'CLEANING',
    'MAINTENANCE',
  };

  bool get hasSupportedStatus => approvedStatuses.contains(status);

  /// Bed mutations remain disabled until the approved backend lifecycle API exists.
  /// Authorization will ultimately be enforced by the backend, never by this helper.
  static bool canMutateBedState(String role) => false;
}
