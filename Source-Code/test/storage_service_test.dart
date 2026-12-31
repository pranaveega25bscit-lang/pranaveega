import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:buywise/services/storage_service.dart';

void main() {
  group('StorageService local persistence', () {
    late StorageService storage;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      storage = StorageService();
    });

    test('saves and loads safety checklist IDs', () async {
      await storage.saveCheckedSafetyIds({'chk_url', 'chk_seller'});
      final loaded = await storage.loadCheckedSafetyIds();
      expect(loaded, {'chk_url', 'chk_seller'});
    });

    test('saves, loads, and clears purchases, evidence, issues, and drafts', () async {
      await storage.savePurchases([
        {'id': '1', 'productName': 'Laptop Stand'}
      ]);
      await storage.saveEvidence([
        {'id': 'e1', 'title': 'Invoice'}
      ]);
      await storage.saveIssues([
        {'id': 'i1', 'title': 'Damaged box'}
      ]);
      await storage.saveComplaintDrafts([
        {'id': 'd1', 'template': 'Refund Delay'}
      ]);
      await storage.saveCompletedLessons({'lesson_1', 'lesson_2'});
      await storage.saveQuizBestScore(4);

      expect((await storage.loadPurchases()).length, 1);
      expect((await storage.loadEvidence()).length, 1);
      expect((await storage.loadIssues()).length, 1);
      expect((await storage.loadComplaintDrafts()).length, 1);
      expect(await storage.loadCompletedLessons(), {'lesson_1', 'lesson_2'});
      expect(await storage.loadQuizBestScore(), 4);

      await storage.clearAllLocalData();

      expect(await storage.loadPurchases(), isEmpty);
      expect(await storage.loadEvidence(), isEmpty);
      expect(await storage.loadIssues(), isEmpty);
      expect(await storage.loadComplaintDrafts(), isEmpty);
      expect(await storage.loadCompletedLessons(), isEmpty);
      expect(await storage.loadQuizBestScore(), 0);
    });
  });
}
