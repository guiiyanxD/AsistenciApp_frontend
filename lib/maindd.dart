/*import 'package:asistencia_app/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/network/api_client.dart';
import 'core/utils/storage_service.dart';
import 'features/auth/data/data_sources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/docente_repository_impl.dart';
import 'features/auth/data/repositories/estudiante_repository_impl.dart';
import 'features/auth/presentation/state_manager/auth_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5C6BC0),
          brightness: Brightness.light,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

void main() {
  final apiClient = ApiClient();
  final _authRemoteDataSource = AuthRemoteDataSourceImpl(apiClient: apiClient);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            docenteRepo: DocenteRepositoryImpl(authRemoteDataSource: _authRemoteDataSource),
            estudianteRepo: EstudianteRepositoryImpl(authRemoteDataSource: _authRemoteDataSource),
            storage: StorageService(),
          ),
        ),
      ],
      child: const LoginScreen(),
    ),
  );
}
*/