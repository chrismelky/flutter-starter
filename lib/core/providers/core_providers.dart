import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:retail_pos/core/database/app_database.dart';
import 'package:retail_pos/features/auth/domain/user_entity.dart';

// Database singleton
final databaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

// Supabase client
final supabaseClientProvider = Provider<SupabaseClient>(
  (ref) => Supabase.instance.client,
);

// Current user — NULL before login
final currentUserProvider = StateProvider<UserEntity?>((ref) => null);
