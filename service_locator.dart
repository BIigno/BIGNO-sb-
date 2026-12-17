import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:bigno/features/home/data/home_repository_impl.dart';
import 'package:bigno/features/home/domain/entities/home_entities.dart';
import 'package:bigno/features/home/domain/repositories/home_repository.dart';

/// Tiny dependency container (swap for get_it/riverpod later if you prefer).
class ServiceLocator {
  static late HomeRepository homeRepository;
  static bool firebaseReady = false;
  static final ValueNotifier<int> cartCount = ValueNotifier<int>(0);
  static Future<HomeData>? _homePreload;

  static Future<void> init() async {
    FirebaseFirestore? db;
    try {
      await Firebase.initializeApp().timeout(const Duration(seconds: 5));
      db = FirebaseFirestore.instance;
      firebaseReady = true;
    } catch (e) {
      // No google-services.json yet -> run in demo-data mode.
      debugPrint('Firebase not configured, using demo data: $e');
    }
    homeRepository = HomeRepositoryImpl(db);
    _homePreload = homeRepository.load(); // warm up while splash animates
  }

  static Future<HomeData>? takePreload() {
    final f = _homePreload;
    _homePreload = null;
    return f;
  }
}
