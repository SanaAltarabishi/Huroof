import '../models/child_model.dart';
import '../models/parent_model.dart';
import 'auth_data_source.dart';

class AuthMockDataSource implements AuthDataSource {
  @override
  Future<ParentModel> register({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockParent();
  }

  @override
  Future<ParentModel> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockParent();
  }

  @override
  Future<ChildModel> createChild({
    required String name,
    required int age,
    required String avatarCode,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return ChildModel(
      id: 'mock-child',
      name: name,
      age: age,
      avatarCode: avatarCode,
    );
  }

  ParentModel _mockParent() {
    return ParentModel(
      id: 'mock-parent',
      token: 'mock-token',
      children: [
        ChildModel(
          id: 'child-1',
          name: 'طفل تجريبي',
          age: 5,
          avatarCode: 'Avatar_1',
        ),
        ChildModel(
          id: 'child-2',
          name: 'طفل تجريبي 2',
          age: 7,
          avatarCode: 'Avatar_2',
        ),
      ],
    );
  }
}
