import 'dart:convert';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shep_bible/core/local_storage/hive_service.dart';
import 'package:shep_bible/features/user/domain/user_progress.dart';

part 'user_progress_provider.g.dart';

@Riverpod(keepAlive: true)
class UserProgressNotifier extends _$UserProgressNotifier {
  static const String _storageKey = 'data';

  @override
  UserProgress build() {
    return _loadFromStorage();
  }

  UserProgress _loadFromStorage() {
    final box = HiveService.userProgressBox;
    final jsonString = box.get(_storageKey);
    if (jsonString != null) {
      try {
        return UserProgress.fromJson(jsonDecode(jsonString));
      } catch (e) {
        // 데이터 파싱 실패 시 기본값 반환
        return const UserProgress();
      }
    }
    return const UserProgress();
  }

  Future<void> _saveToStorage(UserProgress state) async {
    final box = HiveService.userProgressBox;
    await box.put(_storageKey, jsonEncode(state.toJson()));
  }

  Future<void> addCoins(int amount) async {
    state = state.copyWith(totalCoins: state.totalCoins + amount);
    await _saveToStorage(state);
  }

  Future<void> unlockSheep(String sheepId) async {
    if (!state.unlockedSheepIds.contains(sheepId)) {
      state = state.copyWith(
        unlockedSheepIds: [...state.unlockedSheepIds, sheepId],
      );
      await _saveToStorage(state);
    }
  }

  Future<void> incrementStreak() async {
    state = state.copyWith(currentStreak: state.currentStreak + 1);
    await _saveToStorage(state);
  }
}
