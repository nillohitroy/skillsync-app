import 'package:flutter/material.dart';
import 'package:skillsync/globals/themes.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/models/app_user.dart';
import 'package:skillsync/user_role.dart';
import 'package:skillsync/models/job.dart';
import 'package:skillsync/api/auth_collection.api.dart';
import 'package:skillsync/globals/app_constants.dart';
import 'package:skillsync/api/jobs_collection.api.dart';
import 'package:skillsync/models/ai_response.dart';
import 'package:skillsync/api/ai_collection.api.dart';
import 'package:provider/provider.dart';

@NowaGenerated()
class AppState extends ChangeNotifier {
  AppState();

  factory AppState.of(BuildContext context, {bool listen = true}) {
    return Provider.of<AppState>(context, listen: listen);
  }

  ThemeData _theme = lightTheme;

  ThemeData get theme {
    return _theme;
  }

  AppUser? _currentUser;

  AppUser? get currentUser {
    return _currentUser;
  }

  bool get isAuthenticated {
    return _currentUser != null;
  }

  List<Job> _jobs = [];

  List<Job> get jobs {
    return _jobs;
  }

  bool _isLoading = false;

  bool get isLoading {
    return _isLoading;
  }

  void changeTheme(ThemeData theme) {
    _theme = theme;
    notifyListeners();
  }

  void login(String email, String password) {
    _currentUser = AppUser(
      id: '1',
      email: email,
      fullName: 'John Doe',
      role: email.contains('sme') ? UserRole.sme : UserRole.student,
      profileImageUrl:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100',
    );
    notifyListeners();
  }

  void register(String fullName, String email, String password, UserRole role) {
    _currentUser = AppUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      fullName: fullName,
      role: role,
      profileImageUrl:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100',
    );
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void toggleTheme() {
    if (_theme == lightTheme) {
      changeTheme(darkTheme);
    } else {
      changeTheme(lightTheme);
    }
  }

  Future<void> loginAsync(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await AuthCollection().dioClient.post(
        '${AppConstants.baseUrl}/auth/login',
        data: {'email': email, 'password': password},
      );
      if (response.statusCode == 200) {
        _currentUser = AppUser.fromJson(response.data);
      }
    } catch (e) {
      debugPrint('Login error: ${e}');
      login(email, password);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchJobsAsync() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await JobsCollection().getAllJobs();
      if (response.statusCode == 200) {
        final List data = response.data as List;
        _jobs = data.map((e) => Job.fromJson(e)).toList();
      }
    } catch (e) {
      debugPrint('Fetch jobs error: ${e}');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<AiResponse?> askAi(String query) async {
    try {
      final response = await AiCollection().dioClient.post(
        '${AppConstants.baseUrl}/ai/query',
        data: {'query': query},
      );
      if (response.statusCode == 200) {
        return AiResponse.fromJson(response.data);
      }
    } catch (e) {
      debugPrint('AI error: ${e}');
    }
    return null;
  }

  Future<void> registerAsync(
    String fullName,
    String email,
    String password,
    UserRole role,
  ) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await AuthCollection().dioClient.post(
        '${AppConstants.baseUrl}/auth/register',
        data: {
          'full_name': fullName,
          'email': email,
          'password': password,
          'role': role.name,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        _currentUser = AppUser.fromJson(response.data);
      }
    } catch (e) {
      debugPrint('Register error: ${e}');
      register(fullName, email, password, role);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
