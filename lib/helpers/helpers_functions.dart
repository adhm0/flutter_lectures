bool isValidEmail(String email) {
  final RegExp regex = RegExp(
    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
  );
  return regex.hasMatch(email);
}
bool isValidPassword(String password) {
  // At least 8 characters, contains at least one letter and one symbol
  final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*[^A-Za-z0-9]).{8,}$');
  return regex.hasMatch(password);
}
