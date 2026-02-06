// abstract class MorphemeEndpoints {
//   static Uri _createUriBaseUrl(String path) => Uri.parse(
//         '${const String.fromEnvironment('BASE_URL')}$path',
//       );

//   static Uri login = _createUriBaseUrl(
//     '/login',
//   );
//   static Uri register = _createUriBaseUrl(
//     '/register',
//   );
//   static Uri forgotPassword = _createUriBaseUrl(
//     '/forgot_password',
//   );
// }

abstract class MorphemeEndpoints {
  // Hardcode IP emulator Android untuk koneksi ke localhost Node.js
  static const String _baseUrl = 'http://10.0.2.2:3000';

  static Uri _createUriBaseUrl(String path) => Uri.parse('$_baseUrl$path');

  static Uri login = _createUriBaseUrl('/login');
  static Uri register = _createUriBaseUrl('/register');
  static Uri forgotPassword = _createUriBaseUrl('/forgot_password');
  static Uri resetPassword = _createUriBaseUrl('/reset_password');
}
