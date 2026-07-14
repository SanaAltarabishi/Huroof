import '../models/child_model.dart';
import '../models/parent_model.dart';

abstract class AuthDataSource {
  Future<ParentModel> register({
    required String email,
    required String password,
  });

  Future<ParentModel> login({required String email, required String password});

  Future<ChildModel> createChild({
    required String name,
    required int age,
    required String avatarCode,
  });
}
