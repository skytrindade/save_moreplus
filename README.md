# Save More - Smart Financial Goals App

## 📱 Visão Geral
MVP de app financeiro com foco em metas, arquitetura offline-first usando Supabase como backend principal.

## 🏗️ Arquitetura

### Pattern Escolhido
- **MVC + Repository Pattern**
- **State Management**: GetX
- **Database**: Supabase + Cache Local
- **Offline-First**: GetStorage + sincronização
- **Autenticação**: Supabase Auth (Google, Facebook, Apple)

## 📁 Estrutura de Pastas

``` js
lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── routes/
│   │   ├── app_routes.dart
│   │   └── route_names.dart
│   └── theme/
│       ├── app_theme.dart
│       ├── app_colors.dart
│       ├── app_text_styles.dart
│       └── app_dimensions.dart
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   └── asset_paths.dart
│   ├── utils/
│   │   ├── validators.dart
│   │   ├── formatters.dart
│   │   └── helpers.dart
│   ├── extensions/
│   │   ├── context_extensions.dart
│   │   └── string_extensions.dart
│   └── errors/
│       ├── app_exceptions.dart
│       └── failure.dart
├── data/
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── user_preferences_model.dart
│   │   ├── goal_model.dart
│   │   └── transaction_model.dart
│   ├── repositories/
│   │   ├── auth_repository.dart
│   │   ├── user_repository.dart
│   │   ├── goal_repository.dart
│   │   └── transaction_repository.dart
│   └── services/
│       ├── supabase_service.dart
│       ├── cache_service.dart
│       ├── sync_service.dart
│       └── connectivity_service.dart
├── presentation/
│   ├── controllers/
│   │   ├── auth_controller.dart
│   │   ├── user_controller.dart
│   │   ├── goal_controller.dart
│   │   ├── transaction_controller.dart
│   │   └── sync_controller.dart
│   ├── pages/
│   │   ├── splash/
│   │   │   └── splash_page.dart
│   │   ├── onboarding/
│   │   │   ├── onboarding_page.dart
│   │   │   └── widgets/
│   │   │       └── onboarding_slide.dart
│   │   ├── auth/
│   │   │   ├── login_page.dart
│   │   │   ├── signup_page.dart
│   │   │   └── social_auth_page.dart
│   │   ├── home/
│   │   │   ├── home_page.dart
│   │   │   └── widgets/
│   │   │       ├── goal_card.dart
│   │   │       ├── progress_circle.dart
│   │   │       ├── sync_status.dart
│   │   │       └── transaction_item.dart
│   │   ├── goals/
│   │   │   ├── goals_page.dart
│   │   │   ├── create_goal_page.dart
│   │   │   ├── goal_details_page.dart
│   │   │   └── widgets/
│   │   │       ├── goal_form.dart
│   │   │       └── icon_selector.dart
│   │   └── profile/
│   │       ├── profile_page.dart
│   │       ├── settings_page.dart
│   │       └── widgets/
│   │           └── profile_item.dart
│   └── widgets/
│       ├── common/
│       │   ├── custom_button.dart
│       │   ├── custom_text_field.dart
│       │   ├── custom_app_bar.dart
│       │   ├── loading_widget.dart
│       │   ├── error_widget.dart
│       │   └── offline_banner.dart
│       ├── forms/
│       │   ├── auth_form.dart
│       │   └── goal_form.dart
│       └── cards/
│           ├── goal_card.dart
│           └── transaction_card.dart
└── test/
    ├── unit/
    │   ├── controllers/
    │   ├── repositories/
    │   └── services/
    ├── widget/
    └── integration/
```

## 📦 Dependências (pubspec.yaml)

```yaml
name: Save More
description: Smart Financial Goals App

version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'
  flutter: ">=3.10.0"

dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  get: ^4.6.6
  
  # UI Components
  cupertino_icons: ^1.0.2
  flutter_svg: ^2.0.9
  
  # Database & Storage
  supabase_flutter: ^2.3.4
  get_storage: ^2.1.1
  
  # Social Authentication
  google_sign_in: ^6.2.1
  sign_in_with_apple: ^5.0.0
  flutter_facebook_auth: ^6.0.3
  
  # Networking & Connectivity
  dio: ^5.4.0
  connectivity_plus: ^5.0.2
  
  # Utils
  intl: ^0.18.1
  uuid: ^4.3.3
  
  # Validation
  form_validator: ^2.1.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  mockito: ^5.4.4
  build_runner: ^2.4.8

flutter:
  uses-material-design: true
  
  assets:
    - assets/images/
    - assets/icons/
    - assets/svg/
  
  fonts:
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter-Regular.ttf
        - asset: assets/fonts/Inter-Medium.ttf
          weight: 500
        - asset: assets/fonts/Inter-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Inter-Bold.ttf
          weight: 700
```

## 🗄️ Schema do Supabase

```sql
-- Users (gerenciado pelo Supabase Auth)
CREATE TABLE user_profiles (
  id UUID REFERENCES auth.users ON DELETE CASCADE PRIMARY KEY,
  full_name TEXT,
  avatar_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- User Preferences
CREATE TABLE user_preferences (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES user_profiles(id) ON DELETE CASCADE,
  currency TEXT DEFAULT 'USD',
  language TEXT DEFAULT 'en',
  theme TEXT DEFAULT 'system',
  notifications BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Goals
CREATE TABLE goals (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES user_profiles(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  target_amount DECIMAL(10,2) NOT NULL,
  current_amount DECIMAL(10,2) DEFAULT 0,
  icon TEXT,
  color TEXT,
  target_date DATE,
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'paused', 'completed', 'cancelled')),
  priority INTEGER DEFAULT 1,
  is_synced BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Transactions
CREATE TABLE transactions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  goal_id UUID REFERENCES goals(id) ON DELETE CASCADE,
  user_id UUID REFERENCES user_profiles(id) ON DELETE CASCADE,
  amount DECIMAL(10,2) NOT NULL,
  type TEXT NOT NULL CHECK (type IN ('deposit', 'withdrawal')),
  description TEXT,
  is_synced BOOLEAN DEFAULT false,
  transaction_date TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Row Level Security
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_preferences ENABLE ROW LEVEL SECURITY;
ALTER TABLE goals ENABLE ROW LEVEL SECURITY;
ALTER TABLE transactions ENABLE ROW LEVEL SECURITY;

-- Policies
CREATE POLICY "Users can view own profile" ON user_profiles 
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own profile" ON user_profiles 
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can view own preferences" ON user_preferences 
  FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Users can manage own goals" ON goals 
  FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Users can manage own transactions" ON transactions 
  FOR ALL USING (auth.uid() = user_id);
```

## 🔄 Estratégia Offline-First

### Models com Sync Status
```dart
class GoalModel {
  final String id;
  final String userId;
  final String title;
  final double targetAmount;
  final double currentAmount;
  final bool isSynced;      // Campo para controle de sync
  final DateTime createdAt;
  final DateTime updatedAt;
  
  // Construtor e métodos...
}
```

### Cache Strategy
1. **Leitura**: Cache local primeiro (GetStorage)
2. **Escrita**: Salva local imediato + marca como `needsSync`
3. **Sincronização**: Automática quando online + manual
4. **Conflitos**: Last-write-wins baseado em `updated_at`

### Sync Service
```dart
class SyncService extends GetxService {
  final SupabaseService _supabase = Get.find();
  final CacheService _cache = Get.find();
  
  // Sincroniza todos os dados não sincronizados
  Future<void> syncPendingChanges() async {
    await _syncGoals();
    await _syncTransactions();
    await _syncUserData();
  }
  
  // Sync automático quando volta online
  void startAutoSync() {
    Timer.periodic(Duration(minutes: 1), (timer) {
      if (_isOnline()) syncPendingChanges();
    });
  }
}
```

## 🏛️ Repository Pattern

### Base Repository
```dart
class GoalRepository {
  final SupabaseService _supabase = Get.find();
  final CacheService _cache = Get.find();
  
  // Busca local primeiro, depois remoto se necessário
  Future<List<GoalModel>> getAllGoals({bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = await _cache.getGoals();
      if (cached.isNotEmpty) return cached;
    }
    
    final remote = await _supabase.getGoals();
    await _cache.saveGoals(remote);
    return remote;
  }
  
  // Salva local imediato, sync depois
  Future<void> createGoal(GoalModel goal) async {
    final goalWithSync = goal.copyWith(isSynced: false);
    await _cache.saveGoal(goalWithSync);
    
    // Tenta sync imediato se online
    if (await _isOnline()) {
      await _syncGoalToRemote(goalWithSync);
    }
  }
}
```

## 🧪 Estratégia de Testes

### Estrutura Simplificada
```dart
// test/unit/repositories/goal_repository_test.dart
void main() {
  late GoalRepository repository;
  late MockSupabaseService mockSupabase;
  late MockCacheService mockCache;
  
  setUp(() {
    mockSupabase = MockSupabaseService();
    mockCache = MockCacheService();
    Get.put<SupabaseService>(mockSupabase);
    Get.put<CacheService>(mockCache);
    repository = GoalRepository();
  });
  
  group('GoalRepository', () {
    test('should return cached goals when available', () async {
      // arrange
      final goals = [GoalModel.test()];
      when(mockCache.getGoals()).thenAnswer((_) async => goals);
      
      // act
      final result = await repository.getAllGoals();
      
      // assert
      expect(result, equals(goals));
      verifyNever(mockSupabase.getGoals());
    });
  });
}
```

## 🚀 Setup e Comandos

### 1. Criar Projeto
```bash
flutter create Save More
cd Save More
```

### 2. Adicionar Dependências
```bash
flutter pub add get get_storage supabase_flutter dio flutter_svg intl form_validator connectivity_plus uuid google_sign_in sign_in_with_apple flutter_facebook_auth

flutter pub add --dev mockito build_runner flutter_lints
```

### 3. Criar Estrutura
```bash
# Core folders
mkdir -p lib/{app/{routes,theme},core/{constants,utils,extensions,errors}}

# Data layer
mkdir -p lib/data/{models,repositories,services}

# Presentation layer
mkdir -p lib/presentation/{controllers,pages/{splash,onboarding,auth,home/{widgets},goals/{widgets},profile/{widgets}},widgets/{common,forms,cards}}

# Test structure
mkdir -p test/{unit/{controllers,repositories,services},widget,integration}
```

### 4. Configurar Supabase
Criar arquivo `lib/core/constants/supabase_config.dart`:
```dart
class SupabaseConfig {
  static const String url = 'YOUR_SUPABASE_URL';
  static const String anonKey = 'YOUR_SUPABASE_ANON_KEY';
}
```

### 5. Inicializar no main.dart
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await GetStorage.init();
  
  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );
  
  // Inicializar services
  Get.put(SupabaseService());
  Get.put(CacheService());
  Get.put(SyncService());
  Get.put(ConnectivityService());
  
  runApp(MyApp());
}
```

## 📋 Próximos Passos

### Fase 1 - Foundation
1. ✅ Setup Supabase + configuração inicial
2. ✅ Criar tema e sistema de rotas
3. ✅ Implementar cache service com GetStorage
4. ✅ Models base (User, Goal, Transaction)

### Fase 2 - Authentication
1. ✅ Supabase Auth básico
2. ✅ Social login (Google, Facebook, Apple)
3. ✅ Persistência de sessão
4. ✅ Telas de auth

### Fase 3 - Core Features
1. ✅ CRUD de Goals com cache
2. ✅ Sistema de transações
3. ✅ Sync service
4. ✅ Telas principais (Home, Goals, Profile)

### Fase 4 - Polish
1. ✅ Indicadores de sync status
2. ✅ Tratamento de erros
3. ✅ Testes unitários
4. ✅ Performance optimization

## 🎯 Características Principais

✅ **Simples e Direto** - Foco no Supabase sem abstrações complexas  
✅ **Offline-First** - Cache local com GetStorage  
✅ **Social Auth** - Google, Facebook, Apple integrados  
✅ **Sync Inteligente** - Sincronização automática quando online  
✅ **Testável** - Repository pattern com mocks  
✅ **MVP Ready** - Arquitetura adequada para 10-50 metas  
✅ **Clean Code** - Separação clara MVC + Repository  
✅ **Real-time Ready** - Preparado para Supabase real-time (futuro)

## 💡 Vantagens da Simplificação

- **Menos complexidade** - Sem interfaces abstratas desnecessárias
- **Desenvolvimento mais rápido** - Direto ao ponto
- **Manutenção mais fácil** - Menos camadas para gerenciar  
- **Ainda flexível** - Repository pattern permite mudanças futuras
- **Foco no MVP** - Características essenciais implementadas primeiro