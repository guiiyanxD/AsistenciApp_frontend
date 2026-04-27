import 'package:asistencia_app/features/asistencia/data/repositories/asistencia_repository_impl.dart';
import 'package:asistencia_app/features/asistencia/presentation/asistencia_provider.dart';
import 'package:asistencia_app/features/clase/data/repositories/clase_respository_impl.dart';
import 'package:asistencia_app/features/clase/presentation/state_manager/clase_provider.dart';
import 'package:asistencia_app/features/inscripcion/data/repositories/inscripcion_repository_impl.dart';
import 'package:asistencia_app/features/inscripcion/presentation/state_manager/inscripcion_provider.dart';
import 'package:asistencia_app/tercer_clase.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/network/api_client.dart';
import 'core/utils/storage_service.dart';

//implementacion de las clases abstractas
import 'features/grupo/data/repositories/grupo_repository_impl.dart';
import 'features/materia/data/repositories/materia_repository_impl.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'package:asistencia_app/features/periodo_academico/data/repositories/periodo_academico_repository_impl.dart';

//repositorios de dominio
import 'features/grupo/domain/repositories/grupo_repository.dart';
import 'features/materia/domain/repository/materia_repository.dart';

//manejadores de estado
import 'package:asistencia_app/features/grupo/presentation/state_manager/grupo_provider.dart';
import 'package:asistencia_app/features/materia/presentation/state_manager/materia_provider.dart';
import 'package:asistencia_app/features/periodo_academico/presentation/state_manager/periodo_academico_provider.dart';
import 'features/auth/presentation/state_manager/auth_viewmodel.dart';

//pantallas
import 'features/auth/presentation/screens/auth_screens.dart';
import 'features/auth/presentation/screens/dashboard_screen.dart';

void main() {
  runApp(const AsistenciaApp());
  //runApp( TercerClase());
}

class AsistenciaApp extends StatelessWidget {
  const AsistenciaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    final storage = StorageService();

    return MultiProvider(
      providers: [
        Provider<ApiClient>.value(value: apiClient),
        Provider<StorageService>.value(value: storage),

        Provider(create: (_) => AuthRepositoryImpl(apiClient, storage)),
        Provider(create: (_) => MateriaRepositoryImpl(apiClient: apiClient)),
        Provider(create: (_) => PeriodoAcademicoRepositoryImpl(apiClient: apiClient)),
        Provider(create: (_) => GrupoRepositoryImpl(apiClient: apiClient)),
        Provider(create: (_) => InscripcionRepositoryImpl(apiClient)),
        Provider(create:  (_) => AsistenciaRepositoryImpl(apiClient)),
        Provider(create: (_) => ClaseRepositoryImpl(apiClient)),
        

        ChangeNotifierProvider(
          create: (ctx) => AuthViewModel(
            ctx.read<AuthRepositoryImpl>(),
            ctx.read<StorageService>(),
            ctx.read<ApiClient>()
          ),
        ),
        ChangeNotifierProvider(
          create: (ctx) => MateriaProvider(ctx.read<MateriaRepositoryImpl>() as MateriaRepository),
        ),
        ChangeNotifierProvider(
          create: (ctx) => PeriodoAcademicoProvider(ctx.read<PeriodoAcademicoRepositoryImpl>()),
        ),
        ChangeNotifierProvider(
          create: (ctx) => GrupoProvider(ctx.read<GrupoRepositoryImpl>() as GrupoRepository)
        ),
        ChangeNotifierProvider(
            create: (ctx) => InscripcionProvider(ctx.read<InscripcionRepositoryImpl>())
        ),
        ChangeNotifierProvider(create: (ctx) => AsistenciaProvider(ctx.read<AsistenciaRepositoryImpl>())
        ),
        ChangeNotifierProvider(create: (ctx) => ClasesProvider(ctx.read<ClaseRepositoryImpl>())
        ),
      ],
      child: MaterialApp(
        title: 'Control de Asistencia',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF5C6BC0),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          cardTheme: CardThemeData(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          appBarTheme: const AppBarTheme(
            centerTitle: false,
            elevation: 0,
            scrolledUnderElevation: 1,
          ),
        ),
        home: const _SplashRouter(),
      ),
    );
  }
}

class _SplashRouter extends StatefulWidget {
  const _SplashRouter();

  @override
  State<_SplashRouter> createState() => _SplashRouterState();
}

class _SplashRouterState extends State<_SplashRouter> {
  @override
  void initState() {
    super.initState();
    _verificar();
  }

  Future<void> _verificar() async {
    final auth = context.read<AuthViewModel>();
    await auth.verificarSesionGuardada();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();

    if (auth.status == AuthStatus.inicial) {
      print(auth.status);
      return const BienvenidaScreen();
    }

    if (auth.estaAutenticado && auth.sesion?.rol == 'docente') {
      return const DashboardDocenteScreen();
    }

    return const BienvenidaScreen();
  }
}
