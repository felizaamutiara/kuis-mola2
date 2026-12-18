
import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserService {
  final String apiUrl = 'https://jsonplaceholder.typicode.com/users';

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        developer.log(
          'Data pengguna berhasil diambil dari API',
          name: 'UserService',
        );

        return data.map((json) => UserModel.fromJson(json)).toList();
      } else {
        throw Exception(
          'Gagal mengambil data. Status: ${response.statusCode}',
        );
      }
    } catch (e, stackTrace) {
      developer.log(
        'Gagal mengambil data pengguna: $e',
        name: 'UserService',
        error: e,
        stackTrace: stackTrace,
      );

      rethrow;
    }
  }
}
