import 'dart:async';

import 'package:ac_service/screen/BottomNavigationScreen.dart';
import 'package:ac_service/screen/auth/LoginScreen.dart';
import 'package:ac_service/utils/session_manager.dart';
import 'package:ac_service/utils/session_manager_methods.dart';
import 'package:ac_service/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'constant/colors.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await SessionManagerMethods.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: (context, child) {
        final mediaQueryData = MediaQuery.of(context);
        // Fix text scale
        final scale = mediaQueryData.textScaler.clamp(
          minScaleFactor: 1,
          maxScaleFactor:1,
        );

        final updatedMediaQuery = mediaQueryData.copyWith(textScaler: scale);

        // ✅ Check if keyboard is open (viewInsets.bottom > 0)
        final isKeyboardOpen = mediaQueryData.viewInsets.bottom > 0;

        return MediaQuery(
          data: updatedMediaQuery,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: isKeyboardOpen ? 0 : mediaQueryData.viewPadding.bottom,
            ),
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
      title: 'Ac Service',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: brandColor,
        useMaterial3:false,
        scaffoldBackgroundColor: white,
        fontFamily: "Poppins",

          inputDecorationTheme: InputDecorationTheme(
         contentPadding: const EdgeInsets.only(left: 12, right: 12, top: 18, bottom: 18),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kEditTextCornerRadius),
            borderSide:  const BorderSide(width: 1, style: BorderStyle.solid, color: textFieldBorder)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kEditTextCornerRadius),
            borderSide: const BorderSide(width: 1, style: BorderStyle.solid,color:  textFieldBorder)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kEditTextCornerRadius),
            borderSide: const BorderSide(width: 1, color: red)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kEditTextCornerRadius),
            borderSide: const BorderSide(width:1, color: Colors.redAccent)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kEditTextCornerRadius),
            borderSide: const BorderSide(width:1, style: BorderStyle.solid, color: textFieldBorder)
        ),
            labelStyle: const TextStyle(
              color: hintText,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            hintStyle: const TextStyle(
                color: hintText,
                fontSize: 14,
                fontWeight: FontWeight.w500
            ),
       ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with TickerProviderStateMixin{
  SessionManager sessionManger = SessionManager();

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  Timer? _navigationTimer;

@override
  void initState() {

  _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  );

  _fadeAnimation = Tween<double>(
    begin: 0.0,
    end: 1.0,
  ).animate(
    CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ),
  );

  _scaleAnimation = Tween<double>(
    begin: 0.7,
    end: 1.0,
  ).animate(
    CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ),
  );

  _slideAnimation = Tween<Offset>(
    begin: const Offset(0, 0.15),
    end: Offset.zero,
  ).animate(
    CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ),
  );

  _controller.forward();

    if(sessionManger.checkIsLoggedIn() ?? false)
    {
      print("@@@ session login ${sessionManger.checkIsLoggedIn()}");
      _navigationTimer = Timer(const Duration(milliseconds: 1400),(){
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const BottomNavigationScreen(),),(route) => false,);
      });
    }
    else
    {
      _navigationTimer = Timer(const Duration(milliseconds: 1400),(){
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen(),),(route) => false,);
      });
    }

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    _navigationTimer?.cancel();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
    ));
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Image.asset(
                'assets/images/finecool.jpg',
                height: MediaQuery.of(context).size.height * 0.20,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
