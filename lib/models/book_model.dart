class BookModel {
  final String userId;
  final String driverId;
  final String location;
  final String state;
  final String userPhon;
  final String username;
  final String licenseNumber;



  factory BookModel.fromJson(jsonData) {
    return BookModel(
      licenseNumber:jsonData['licenseNumber'] ,
      userId: jsonData['userId'],
      driverId: jsonData['driverId'],
      location: jsonData['location'],
      state:jsonData ['state'],
      username: jsonData['username'],
      userPhon: jsonData ['userPhon'],

    );
  }

  BookModel({required this.userId, required this.driverId, required this.location, required this.state, required this.userPhon, required this.username, required this.licenseNumber});

}
