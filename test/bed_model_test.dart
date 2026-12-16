import 'package:flutter_test/flutter_test.dart';

import '../lib/models/bed_model.dart';
import '../lib/widgets/bed_action_card.dart';

void main() {
  group('Approved bed API model', () {
    const bed = BedModel(
      bedId: 17,
      bedCode: 'ER-03',
      departmentCode: 'ER',
      status: 'CLEANING',
      roomNumber: 'SYN-ER-01',
      floor: 0,
    );

    test('uses integer database ID and separate display code', () {
      expect(bed.bedId, 17);
      expect(bed.bedCode, 'ER-03');
      expect(bed.departmentCode, 'ER');
      expect(bed.roomNumber, 'SYN-ER-01');
      expect(bed.floor, 0);
    });

    test('accepts the six approved bed statuses only', () {
      expect(BedModel.approvedStatuses, hasLength(6));
      expect(bed.hasSupportedStatus, isTrue);
      expect(BedModel.approvedStatuses, contains('Available'));
      expect(BedModel.approvedStatuses, contains('Reserved'));
      expect(BedModel.approvedStatuses, contains('Occupied'));
      expect(BedModel.approvedStatuses, contains('Unavailable'));
      expect(BedModel.approvedStatuses, contains('CLEANING'));
      expect(BedModel.approvedStatuses, contains('MAINTENANCE'));
      expect(BedModel.approvedStatuses, isNot(contains('OUT_OF_SERVICE')));
    });

    test('keeps bed mutations disabled until approved lifecycle API exists', () {
      expect(BedModel.canMutateBedState('ER_OPERATOR'), isFalse);
      expect(
        BedActionValidator.allowedNextStates(bed, 'ER_OPERATOR'),
        isEmpty,
      );
    });
  });
}
