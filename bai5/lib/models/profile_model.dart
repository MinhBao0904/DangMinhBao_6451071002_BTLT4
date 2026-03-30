class ProfileModel {
  String name;
  String email;
  String? cvFileName;
  bool isConfirmed;

  ProfileModel({
    this.name = '',
    this.email = '',
    this.cvFileName,
    this.isConfirmed = false,
  });
}