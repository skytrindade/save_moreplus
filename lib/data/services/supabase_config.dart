import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/constants/supabase_config.dart';

class SupabaseService extends GetxService {
  late SupabaseClient _client;
  
  String table = '';
  // Getter para acessar o client
  SupabaseClient get client => _client;
  
  // Getters de conveniência para usar diretamente
  SupabaseQueryBuilder get from => _client.from(table);
  GoTrueClient get auth => _client.auth;
  SupabaseStorageClient get storage => _client.storage;
  RealtimeClient get realtime => _client.realtime;

  @override
  Future<void> onInit() async {
    super.onInit();
    await _initializeSupabase();
  }

  Future<void> _initializeSupabase() async {
    try {
      await Supabase.initialize(
        url: SupabaseConfig.url,
        anonKey: SupabaseConfig.anonKey,
      );
      _client = Supabase.instance.client;
      
      // Setup auth state listener
      _setupAuthListener();
      
      print('✅ Supabase initialized successfully');
    } catch (e) {
      print('❌ Error initializing Supabase: $e');
      rethrow;
    }
  }
   void _setupAuthListener() {
    _client.auth.onAuthStateChange.listen((data) {
      final event = data.event;
      final session = data.session;
      
      switch (event) {
        case AuthChangeEvent.signedIn:
          print('✅ User signed in: ${session?.user.email}');
          break;
        case AuthChangeEvent.signedOut:
          print('👋 User signed out');
          break;
        case AuthChangeEvent.tokenRefreshed:
          print('🔄 Token refreshed');
          break;
        default:
          break;
      }
    });
  }

  // Métodos de conveniência para auth
  User? get currentUser => _client.auth.currentUser;
  Session? get currentSession => _client.auth.currentSession;
  bool get isLoggedIn => currentUser != null;

  // Método para logout
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  @override
  void onClose() {
    // Cleanup se necessário
    super.onClose();
  }
}