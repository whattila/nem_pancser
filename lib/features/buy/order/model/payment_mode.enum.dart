enum PaymentMode {
  cash('Készpénz'),
  bigCash('Nagy címletű készpénz'),
  card('Bankkártya'),
  otpSzep('OTP SZÉP kártya'),
  mbhSzep('MBH SZÉP kártya'),
  knhSzep('K&H SZÉP kártya');

  final String label;

  const PaymentMode(this.label);
}