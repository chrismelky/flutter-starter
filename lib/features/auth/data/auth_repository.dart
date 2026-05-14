import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:retail_pos/core/database/app_database.dart';
import 'package:retail_pos/core/providers/core_providers.dart';
import 'package:retail_pos/features/auth/domain/user_entity.dart';

// TODO: Remove dev bypass before production
const bool _devBypass = true;

class AuthRepository {
  final SupabaseClient _supabase;
  final AppDatabase _db;

  AuthRepository(this._supabase, this._db);

  Future<void> sendOtp(String phone) async {
    if (_devBypass) {
      // Dev mode: skip OTP
      return;
    }
    await _supabase.auth.signInWithOtp(phone: phone);
  }

  Future<UserEntity> verifyOtp({
    required String phone,
    required String name,
    required String code,
  }) async {
    String userId;

    if (_devBypass) {
      // TODO: Remove dev bypass before production
      userId = const Uuid().v4();
    } else {
      final response = await _supabase.auth.verifyOTP(
        phone: phone,
        token: code,
        type: OtpType.sms,
      );
      userId = response.user?.id ?? const Uuid().v4();
    }

    final user = UserEntity(
      id: userId,
      name: name,
      phone: phone,
      role: 'admin',
      biometricEnabled: false,
      createdAt: DateTime.now(),
    );

    await _db.upsertUser(user);
    return user;
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(databaseProvider),
  );
});
