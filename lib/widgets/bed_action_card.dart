import '../models/bed_model.dart';

class BedActionValidator {
  /// Approved-schema bed writes are not exposed yet; keep the UI read-only.
  /// Do not reuse the legacy state-transition matrix against the new schema.
  static List<String> allowedNextStates(BedModel bed, String userRole) {
    return const [];
  }
}
