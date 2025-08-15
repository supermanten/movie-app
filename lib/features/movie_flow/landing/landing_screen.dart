import 'package:flutter/material.dart';
import 'package:movie_app/core/constant.dart';
import 'package:movie_app/core/widgets/primary_button.dart';
import 'package:movie_app/theme/palette.dart';

class LandingScreen extends StatelessWidget {
  final VoidCallback nextPage;
  final VoidCallback previousPage;
  const LandingScreen({
    super.key,
    required this.nextPage,
    required this.previousPage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            const Text(
              'Lets\'s find a movie',
              style: TextStyle(
                color: Palette.red100,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Image.asset('images/undraw_horror_movie.png'),
            const Spacer(),
            PrimaryButton(onPressed: nextPage, text: 'Get Started'),
            const SizedBox(height: kMediumSpacing),
          ],
        ),
      ),
    );
  }
}
