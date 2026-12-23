class DeliveryTask {
  final String id;
  final String customerName;
  final String phone;
  final String address;
  final String routeZone;
  final String distance;
  final String eta;
  final String packageInfo;
  String status; // Pending, In Transit, Delivered, Exception
  String? podNote;
  String? podReceiver;
  String? exceptionReason;

  DeliveryTask({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.routeZone,
    required this.distance,
    required this.eta,
    required this.packageInfo,
    this.status = 'Pending',
    this.podNote,
    this.podReceiver,
    this.exceptionReason,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'customerName': customerName,
    'phone': phone,
    'address': address,
    'routeZone': routeZone,
    'distance': distance,
    'eta': eta,
    'packageInfo': packageInfo,
    'status': status,
    'podNote': podNote,
    'podReceiver': podReceiver,
    'exceptionReason': exceptionReason,
  };

  factory DeliveryTask.fromJson(Map<String, dynamic> json) => DeliveryTask(
    id: json['id'],
    customerName: json['customerName'],
    phone: json['phone'],
    address: json['address'],
    routeZone: json['routeZone'],
    distance: json['distance'],
    eta: json['eta'] ?? '15 mins',
    packageInfo: json['packageInfo'],
    status: json['status'] ?? 'Pending',
    podNote: json['podNote'],
    podReceiver: json['podReceiver'],
    exceptionReason: json['exceptionReason'],
  );
}
