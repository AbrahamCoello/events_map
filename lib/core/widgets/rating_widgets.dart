import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InteractiveStarRating extends StatefulWidget {
  final double initialRating;
  final Function(double) onRatingChanged;
  final double size;
  final bool allowHalfRating;

  const InteractiveStarRating({
    super.key,
    required this.initialRating,
    required this.onRatingChanged,
    this.size = 24.0,
    this.allowHalfRating = true,
  });

  @override
  State<InteractiveStarRating> createState() => _InteractiveStarRatingState();
}

class _InteractiveStarRatingState extends State<InteractiveStarRating> {
  late double _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.initialRating;
  }

  @override
  void didUpdateWidget(InteractiveStarRating oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialRating != widget.initialRating) {
      _currentRating = widget.initialRating;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              _currentRating = index + 1.0;
            });
            widget.onRatingChanged(_currentRating);
          },
          child: Icon(
            _currentRating > index ? Icons.star : Icons.star_border,
            color: const Color(0xFFF59E0B),
            size: widget.size,
          ),
        );
      }),
    );
  }
}

class RatingDisplay extends StatelessWidget {
  final double generalRating;
  final double? userRating;
  final double size;

  const RatingDisplay({
    super.key,
    required this.generalRating,
    this.userRating,
    this.size = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.star,
              color: const Color(0xFFF59E0B),
              size: size,
            ),
            const SizedBox(width: 4),
            Text(
              'General: $generalRating',
              style: GoogleFonts.inter(
                fontSize: size * 0.75,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),
        if (userRating != null) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.star,
                color: const Color(0xFF06B6D4),
                size: size,
              ),
              const SizedBox(width: 4),
              Text(
                'Tu rating: $userRating',
                style: GoogleFonts.inter(
                  fontSize: size * 0.75,
                  color: const Color(0xFF06B6D4),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}