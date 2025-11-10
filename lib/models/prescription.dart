class RxLine {
  String name;
  String dose;
  String form;
  String usage;
  String duration;
  String source; // олгосон газар

  RxLine({
    this.name = '',
    this.dose = '',
    this.form = '',
    this.usage = '',
    this.duration = '',
    this.source = '',
  });
}

class Prescription {
  String patientLastName = '';
  String patientFirstName = '';
  String age = '';
  String sex = '';
  String diagnosis = '';
  String regNumber = '';
  String doctorName = '';
  String doctorPhone = '';
  String clinicName = '';
  List<RxLine> rxLines = [];

  Prescription({List<RxLine>? rxLines}) {
    this.rxLines = rxLines ?? [RxLine()];
  }
}
