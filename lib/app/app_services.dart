import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../data/services/supabase_config.dart';

Future<void> _initializeServices() async {
  try {
    // 1. Supabase Service (deve ser primeiro)
    await Get.putAsync(() => SupabaseService().onInit());
    
    /* 2. Cache Service
    Get.put(CacheService());
    
    // 3. Connectivity Service
    Get.put(ConnectivityService());
    
    // 4. Sync Service (depende dos anteriores)
    Get.put(SyncService()); */
    
    print('✅ All services initialized');
  } catch (e) {
    print('❌ Error initializing services: $e');
    rethrow;
  }
}