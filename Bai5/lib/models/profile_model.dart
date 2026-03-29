class ProfileModel {
  final String fullName;
  final String email;
  final String? cvFilePath;
  final String? cvFileName;
  final bool isConfirmed;

  ProfileModel({
    required this.fullName,
    required this.email,
    this.cvFilePath,
    this.cvFileName,
    required this.isConfirmed,
  });

  @override
  String toString() {
    return 'ProfileModel(fullName: $fullName, email: $email, cvFileName: $cvFileName, isConfirmed: $isConfirmed)';
  }
}