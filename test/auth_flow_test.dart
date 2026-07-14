import 'package:flutter_test/flutter_test.dart';
import 'package:kids_app/features/auth/domain/entities/child.dart';
import 'package:kids_app/features/auth/domain/entities/parent.dart';
import 'package:kids_app/features/auth/presentation/widgets/auth_flow.dart';

void main() {
  group('auth flow routing', () {
    test('routes first-time login to add-child onboarding', () {
      final parent = Parent(id: '1', token: 'token', children: const []);

      expect(resolveAuthEntryDestination(parent), AuthEntryDestination.addChild);
    });

    test('routes returning parents to the child selection screen', () {
      final parent = Parent(
        id: '1',
        token: 'token',
        children: const [
          Child(id: 'c1', name: 'Ali', age: 6, avatarCode: 'avatar_1'),
        ],
      );

      expect(resolveAuthEntryDestination(parent), AuthEntryDestination.childrenSelection);
    });
  });
}
