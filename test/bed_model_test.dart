import '../lib/models/bed_model.dart';
import '../lib/widgets/bed_action_card.dart';

void main() {
  const bed = BedModel(
    bedId: 17,
    bedCode: 'ER-03',
    departmentCode: 'ER',
    status: 'CLEANING',
    roomNumber: 'SYN-ER-01',
    floor: 0,
  );

  assert(bed.bedId == 17);
  assert(bed.bedCode == 'ER-03');
  assert(bed.departmentCode == 'ER');
  assert(bed.hasSupportedStatus);
  assert(BedModel.approvedStatuses.length == 6);
  assert(!BedModel.canMutateBedState('ER_OPERATOR'));
  assert(BedActionValidator.allowedNextStates(bed, 'ER_OPERATOR').isEmpty);
  assert(!BedModel.approvedStatuses.contains('OUT_OF_SERVICE'));
}
