class BusModel {
  final String id;
  final String driverID;
  final String model;
  final String licenseNumber;
  final String price;
  final String image;
  final String year;

  BusModel({
    required this.id,
    required this.driverID,
    required this.model,
    required this.licenseNumber,
    required this.price,
    required this.image,
    required this.year,
  });

  factory BusModel.fromJson(jsonData) {
    return BusModel(
      id: jsonData['id'],
      driverID: jsonData['driverID'],
      model: jsonData['model'],
      licenseNumber: jsonData['licenseNumber'],
      price: jsonData['price'],
      image: jsonData['image'],
      year: jsonData['year'],
    );
  }
}
