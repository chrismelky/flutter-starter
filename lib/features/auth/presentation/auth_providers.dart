import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:retail_pos/features/auth/data/auth_repository.dart';
import 'package:retail_pos/features/auth/domain/user_entity.dart';

// Tracks OTP send state: null = idle, true = loading, false = done
final otpSendingProvider = StateProvider<bool>((ref) => false);

// Tracks OTP verification state
final otpVerifyingProvider = StateProvider<bool>((ref) => false);

// Error message for auth screens
final authErrorProvider = StateProvider<String?>((ref) => null);

class AuthNotifier extends StateNotifier<AsyncValue<UserEntity?>> {
  AuthNotifier(this._ref) : super(const AsyncValue.data(null));

  final Ref _ref;

  Future<bool> sendOtp(String phone) async {
    state = const AsyncValue.loading();
    try {
      await _ref.read(authRepositoryProvider).sendOtp(phone);
      state = const AsyncValue.data(null);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<UserEntity?> verifyOtp({
    required String phone,
    required String name,
    required String code,
  }) async {
    state = const AsyncValue.loading();
    try {
      final user = await _ref.read(authRepositoryProvider).verifyOtp(
        phone: phone,
        name: name,
        code: code,
      );
      state = AsyncValue.data(user);
      return user;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }
}

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<UserEntity?>>(
      (ref) => AuthNotifier(ref),
    );
