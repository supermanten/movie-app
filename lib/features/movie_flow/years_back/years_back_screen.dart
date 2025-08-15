import 'package:flutter/material.dart';
import 'package:movie_app/core/constant.dart';
import 'package:movie_app/core/widgets/primary_button.dart';
import 'package:movie_app/theme/palette.dart';

class YearsBackScreen extends StatefulWidget {
  final VoidCallback previusPage;
  final VoidCallback nextPage;

  const YearsBackScreen({
    super.key,
    required this.previusPage,
    required this.nextPage,
  });

  @override
  State<YearsBackScreen> createState() => _YearsBackScreenState();
}

class _YearsBackScreenState extends State<YearsBackScreen> {
  double yearsBack = 10;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: widget.previusPage)),
      body: Center(
        child: Column(
          children: [
            const Text(
              'How many years back\nshould we check for?',
              style: TextStyle(
                color: Palette.red100,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${yearsBack.ceil()}', style: TextStyle(fontSize: 55.0)),
                Text(
                  'Years Back',
                  style: TextStyle(
                    fontSize: 30.0,
                    color: Colors.white.withValues(alpha: 10.0),
                  ),
                ),
              ],
            ),
            const Spacer(),

            Slider(
              value: yearsBack,
              min: 1,
              max: 50,
              divisions: 50,
              label: '${yearsBack.ceil()}',
              onChanged: (value) {
                setState(() {
                  yearsBack = value;
                });
              },
            ),
            const Spacer(),
            PrimaryButton(onPressed: widget.nextPage, text: 'Amazing'),
            const SizedBox(height: kMediumSpacing),
          ],
        ),
      ),
    );
  }
}
