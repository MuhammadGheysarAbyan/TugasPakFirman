import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthResult {
  final bool success;
  final String message;
  final Map<String, dynamic>? data;

  AuthResult({
    required this.success,
    required this.message,
    this.data,
  });
}

class AuthService {
  static const String baseUrl = 'http://localhost/api'; 
  // Emulator Android: 'http://10.0.2.2/api'
  // HP fisik: 'http://192.168.x.x/api' (IP PC yang jalanin XAMPP)

  static Future<AuthResult> login(String username, String password) async {
    final url = Uri.parse('$baseUrl/login.php');
    try {
      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      final body = jsonDecode(res.body);

      if (res.statusCode == 200 && body['success']) {
        return AuthResult(
          success: true,
          message: body['message'],
          data: body['data'],
        );
      }

      return AuthResult(
        success: false,
        message: body['message'] ?? 'Login gagal',
      );
    } catch (_) {
      return AuthResult(
        success: false,
        message: 'Tidak bisa terhubung ke server',
      );
    }
  }
}
