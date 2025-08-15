import 'package:flutter/material.dart';
import 'package:movie_app/core/constant.dart';
import 'package:movie_app/core/widgets/primary_button.dart' show PrimaryButton;
import 'package:movie_app/features/movie_flow/genre/list_card.dart';
import 'package:movie_app/theme/palette.dart';

import 'genre.dart';

class GenreScreen extends StatefulWidget {
  final VoidCallback previusPage;
  final VoidCallback nextPage;

  const GenreScreen({
    super.key,
    required this.previusPage,
    required this.nextPage,
  });

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  List<Genre> genres = const [
    Genre(name: 'Action'),
    Genre(name: 'Comedy'),
    Genre(name: 'Horror'),
    Genre(name: 'Anime'),
    Genre(name: 'Drama'),
    Genre(name: 'Family'),
    Genre(name: 'Romance'),
    Genre(name: 'Adventure'),
  ];

  void toggleSelected(Genre genre) {
    List<Genre> updatedGenre = [
      for (final oldGenre in genres)
        if (oldGenre == genre) oldGenre.toggleSelected() else oldGenre,
    ];
    setState(() {
      genres = updatedGenre;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: widget.previusPage)),

      body: Center(
        child: Column(
          children: [
            const Text(
              'Let\'s start with genres',
              style: TextStyle(
                color: Palette.red100,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: kListItemSpacing),
                itemCount: genres.length,
                itemBuilder: (context, index) {
                  final genre = genres[index];
                  return ListCard(
                    genre: genre,
                    onTap: () => toggleSelected(genre),
                  );
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(height: kListItemSpacing);
                },
              ),
            ),
            PrimaryButton(onPressed: widget.nextPage, text: 'Get Started'),
            const SizedBox(height: kMediumSpacing),
          ],
        ),
      ),
    );
  }
}
