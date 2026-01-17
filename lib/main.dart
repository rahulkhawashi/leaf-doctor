import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:plant_disease_detector/services/disease_provider.dart';
import 'package:plant_disease_detector/src/home_page/improved_home.dart';
import 'package:plant_disease_detector/src/home_page/models/disease_model.dart';
import 'package:plant_disease_detector/src/auth/login_page.dart';
import 'package:plant_disease_detector/src/auth/signup_page.dart';
import 'package:plant_disease_detector/services/auth_service.dart';
import 'package:plant_disease_detector/models/user_model.dart';
import 'package:provider/provider.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(DiseaseAdapter());
  Hive.registerAdapter(UserAdapter());
  Hive.registerAdapter(PredictionHistoryAdapter());

  // Open boxes
  await Hive.openBox<Disease>('plant_diseases');
  await Hive.openBox<User>('users');
  await Hive.openBox<PredictionHistory>('predictions');

  // Initialize auth service
  final authService = AuthService();
  await authService.init();

  runApp(MyApp(authService: authService));
}

class MyApp extends StatefulWidget {
  final AuthService authService;

  const MyApp({Key? key, required this.authService}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DiseaseService>(
      create: (context) => DiseaseService(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Leaf Doctor - Plant Disease Detection',
        theme: ThemeData(
          primarySwatch: Colors.green,
          fontFamily: 'SFRegular',
          useMaterial3: true,
        ),
        home: widget.authService.isLoggedIn()
            ? const ImprovedHomePage()
            : LoginHomePage(authService: widget.authService),
        onGenerateRoute: (RouteSettings routeSettings) {
          if (routeSettings.name == '/login') {
            return MaterialPageRoute(
              builder: (BuildContext context) =>
                  LoginHomePage(authService: widget.authService),
            );
          } else if (routeSettings.name == '/signup') {
            return MaterialPageRoute(
              builder: (BuildContext context) =>
                  SignUpHomePage(authService: widget.authService),
            );
          } else if (routeSettings.name == '/home') {
            return MaterialPageRoute(
              builder: (BuildContext context) => const ImprovedHomePage(),
            );
          }
          return null;
        },
      ),
    );
  }
}

class LoginHomePage extends StatelessWidget {
  final AuthService authService;

  const LoginHomePage({Key? key, required this.authService}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LoginPage(
      onLoginSuccess: () {
        Navigator.of(context).pushReplacementNamed('/home');
      },
    );
  }
}

class SignUpHomePage extends StatelessWidget {
  final AuthService authService;

  const SignUpHomePage({Key? key, required this.authService}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SignUpPage(
      onSignUpSuccess: () {
        Navigator.of(context).pushReplacementNamed('/home');
      },
    );
  }
}
