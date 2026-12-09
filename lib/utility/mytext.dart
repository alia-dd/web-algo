import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class MyText extends StatelessWidget {
  final String myLableText;
  final double fontSize;
  final Color color;
  final int? maxLines;
  final TextOverflow? overflow;

  const MyText({
    super.key,
    required this.myLableText,
    required this.fontSize,
    required this.color,
    this.maxLines,
    this.overflow
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      myLableText,
      style: GoogleFonts.lato(
        fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: color
      ),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
