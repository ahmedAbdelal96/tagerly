import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/app/tagerly_app.dart';
import 'package:tagerly/data/database/proof_database.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Phase 1 foundation smoke flow', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          proofDatabaseProvider.overrideWith((ref) async {
            final db = ProofDatabase.inMemory();
            ref.onDispose(db.close);
            return db;
          }),
        ],
        child: const TagerlyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('تاجرلي'), findsOneWidget);
    await tester.tap(find.text('معرض المكونات (للتطوير)'));
    await tester.pumpAndSettle();
    expect(find.text('معرض المكونات — تطوير فقط'), findsOneWidget);
  });
}
