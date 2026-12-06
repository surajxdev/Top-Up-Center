/// A DEMO user kept in memory only.
/// A real app would never keep a plain password: the backend would store a
/// bcrypt hash and the app would hold a JWT token instead.
class AppUser {
  const AppUser({
    required this.name,
    required this.email,
    required this.password,
  });

  final String name;
  final String email;
  final String password;
}
