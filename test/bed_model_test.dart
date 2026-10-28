import '../lib/models/bed_model.dart';

void main() {
  const cleaningBed = BedModel(
    bedId: 'ER-03',
    department: 'ER',
    operationalState: 'CLEANING',
    sensorState: 'OCCUPIED_SIGNAL',
  );
  assert(cleaningBed.hasSensorDiscrepancy == true);
  assert(BedModel.canMutateBedState('Nurse') == true);
  assert(BedModel.canMutateBedState('Viewer') == false);
}
