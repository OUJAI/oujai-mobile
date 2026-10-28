import '../models/bed_model.dart';

class BedActionValidator {
  static List<String> allowedNextStates(BedModel bed, String userRole) {
    if (!BedModel.canMutateBedState(userRole)) {
      return const [];
    }
    switch (bed.operationalState) {
      case 'CLEANING':
        return const ['AVAILABLE', 'MAINTENANCE'];
      case 'AVAILABLE':
        return const ['RESERVED', 'MAINTENANCE'];
      case 'RESERVED':
        return const ['OCCUPIED', 'AVAILABLE'];
      default:
        return const ['CLEANING', 'AVAILABLE', 'MAINTENANCE'];
    }
  }
}
