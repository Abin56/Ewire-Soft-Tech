import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  AppTypography._();

  static const double _height = 1.3;
  static const double _spacing = 0.2;

  static TextStyle get display => GoogleFonts.inter(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    height: _height,
    letterSpacing: _spacing,
  );

  static TextStyle get sectionTitle => GoogleFonts.inter(
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
    height: _height,
    letterSpacing: _spacing,
  );

  static TextStyle get cardTitle => GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    height: _height,
    letterSpacing: _spacing,
  );

  static TextStyle get price => GoogleFonts.inter(
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    height: _height,
    letterSpacing: _spacing,
  );

  static TextStyle get body => GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: _height,
    letterSpacing: _spacing,
  );

  static TextStyle get caption => GoogleFonts.inter(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    height: _height,
    letterSpacing: _spacing,
  );
}
