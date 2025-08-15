import 'package:flutter/material.dart';
import 'package:movie_app/core/constant.dart';
import 'package:movie_app/features/movie_flow/genre/genre.dart';

class ListCard extends StatelessWidget {
  final Genre genre;
  final VoidCallback onTap;
  const ListCard({super.key, required this.genre, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return UnconstrainedBox(
      child: Material(
        color: genre.isSelected
            ? Theme.of(context).colorScheme.primary
            : Colors.transparent,
        borderRadius: BorderRadius.circular(kBorderRadius),
        child: InkWell(
          borderRadius: BorderRadius.circular(kBorderRadius),
          onTap: onTap,
          child: Container(
            width: 140.0,
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Text(genre.name, textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}
