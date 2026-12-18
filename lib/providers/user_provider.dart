
import 'package:material_ui/material_ui.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _userService = UserService();

  List<UserModel> _users = [];
  bool _isLoading = false;
  String? _error;

  List<UserModel> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchUsers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _users = await _userService.fetchUsers();
      _error = null;
    } catch (e) {
      _error = 'Gagal memuat data pengguna: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
