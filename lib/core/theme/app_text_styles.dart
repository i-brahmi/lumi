import 'package:flutter/material.dart';

class AppTextStyles {
  static const String _family = 'Figtree';

  // Display – hero / splash titles
  static const TextStyle display = TextStyle(
    fontFamily: _family,
    fontSize: 34,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.6,
  );

  // H1 – primary screen titles
  static const TextStyle h1 = TextStyle(
    fontFamily: _family,
    fontSize: 26,
    fontWeight: FontWeight.w800,
    height: 1.2,
    letterSpacing: -0.4,
  );

  // H2 – section headers
  static const TextStyle h2 = TextStyle(
    fontFamily: _family,
    fontSize: 19,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.2,
  );

  // H3 – card titles
  static const TextStyle h3 = TextStyle(
    fontFamily: _family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.3,
  );

  // H4 – sub headers
  static const TextStyle h4 = TextStyle(
    fontFamily: _family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.3,
  );

  // H5 – pill labels & chips
  static const TextStyle h5 = TextStyle(
    fontFamily: _family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.3,
    letterSpacing: 0.2,
  );

  // H6 – tiny labels (badges, micro UI)
  static const TextStyle h6 = TextStyle(
    fontFamily: _family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.3,
    letterSpacing: 0.4,
  );

  // Body – default reading size
  static const TextStyle body = TextStyle(
    fontFamily: _family,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  // Body Medium – body emphasized
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _family,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 1.5,
  );

  // Caption – secondary information
  static const TextStyle caption = TextStyle(
    fontFamily: _family,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  // Overline – tiny ALL CAPS labels
  static const TextStyle overline = TextStyle(
    fontFamily: _family,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 1.2,
  );

  // Button – CTA labels
  static const TextStyle button = TextStyle(
    fontFamily: _family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0.2,
    color: Colors.white,
  );
}
