import 'package:flutter/material.dart';
import 'package:movie_app/core/constant.dart';
import 'package:movie_app/core/widgets/primary_button.dart';
import 'package:movie_app/theme/palette.dart';

class RatingScreen extends StatefulWidget {
  final VoidCallback previusPage;
  final VoidCallback nextPage;

  const RatingScreen({
    super.key,
    required this.previusPage,
    required this.nextPage,
  });

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  double rating = 5;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: widget.previusPage)),
      body: Center(
        child: Column(
          children: [
            const Text(
              'Select a minimum rating\nranging from 1-10',
              style: TextStyle(
                color: Palette.red100,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${rating.ceil()}', style: TextStyle(fontSize: 55.0)),
                const Icon(Icons.star_rounded, color: Colors.amber, size: 62.0),
              ],
            ),
            const Spacer(),
            Slider(
              value: rating,
              min: 1,
              max: 10,
              divisions: 10,
              label: '${rating.ceil()}',
              onChanged: (value) {
                setState(() {
                  rating = value;
                });
              },
            ),

            const Spacer(),
            PrimaryButton(onPressed: widget.nextPage, text: 'Yes Please'),
            const SizedBox(height: kMediumSpacing),
          ],
        ),
      ),
    );
  }
}
