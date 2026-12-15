enum DeliveryMode {
  homeDelivery('Házhozszállítás'),
  takeOut('Elvitel');

  final String label;

  const DeliveryMode(this.label);
}