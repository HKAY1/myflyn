// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/navigation.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/strings.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late bool isOnBoardingCompleted;
  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 2),
    vsync: this,
  )..repeat(reverse: true);
  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.fastOutSlowIn,
  );

  @override
  void initState() {
    // Initializing screen scale so that the screen layout can be adjusted according to screen size.
    // This will let us use .toHeight .toWidth .toFont extensions.Scale.initialize();
    Scale.initialize();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (true) _navigate();
    });

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: Scale.screenWidth,
        color: ColorPallet.primaryPurple,
        child: Center(
          child: ScaleTransition(
            scale: _animation,
            child: Text(
              Strings.appName,
              style: ThemeService.bodyText1.copyWith(
                fontSize: 40.toScale,
                fontWeight: FontWeight.w600,
                color: ColorPallet.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _navigate() {
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigation.navigateTo(Navigation.homepage);
    });
  }
}
