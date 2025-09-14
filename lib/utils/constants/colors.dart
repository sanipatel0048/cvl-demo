import 'package:flutter/material.dart';

class LColors {
  // App theme colors
  static const Color primary = Color(0xFF0D1B2A);
  static const Color primaryLight = Color(0xFF1B263B);
  static const Color secondary = Color(0xFF415A77);
  static const Color accent = Color(0xFFE0E1DD);

  // Icon colors
  static const Color iconPrimary = Color(0xFF8D8D8D);
  static const Color iconSecondary = Color(0xffd1d8fa);

  // Text colors
  static const Color textPrimary = Color(0xFF272727);
  static const Color textSecondary = Color(0xFF656565);
  static const Color textWhite = Colors.white;

  // Background colors
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color primaryBackground = Color(0xFFF5F5F5);

  // Background Container colors
  static const Color lightContainer = Color(0xFFF6F6F6);
  static Color darkContainer = Colors.white.withAlpha(1);

  // Button colors
  static const Color buttonPrimary = Color(0xFF4b68ff);
  static const Color buttonSecondary = Color(0xFF6C757D);
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // Border colors
  static const Color borderPrimary = Color(0xFFD9D9D9);
  static const Color borderSecondary = Color(0xFF313131);

  // Error and validation colors
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);

  // Neutral Shades
  static const Color black = Color(0xFF232323);
  static const Color green = Color(0xFF16A34A);
  static const Color orange = Color(0xFFF97316);

  static const Color blue = Color(0xFF1976D2);
  static const Color skyBlue = Color(0xFF0EA5E9);
  static const Color lightBlue = Color(0xFF38BDF8);
  static const Color blueGray = Color(0xFF64748b);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color yellow = Color(0xFFEAB308);
  static const Color darkRed = Color(0xFF991B1B);
  static const Color purple = Color(0xFF8B5CF6);
  static const Color rosePink = Color(0xFFF43F5E);
  static const Color teal = Color(0xFF12B8A6);
  static const Color indigo = Color(0xFF6366F1);

  static const Color red = Color(0xFFDC2626);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFD9D9D9);
  static const Color softGrey = Color(0xFFF4F4F4);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);
  static const Color amber = Color(0xFFF59E0B);

  static Color getLoginStatusColor(String value) {
    switch (value) {
      case 'Login':
        return skyBlue;
      case 'Login Query':
        return amber;
      case 'Login Process':
        return lightBlue;
      case 'Sanction':
        return emeraldGreen;
      case 'Credit Query':
        return yellow;
      case 'Rejected':
        return darkRed;
      case 'Disbursement WIP':
        return purple;
      case 'Disbursement Query':
        return rosePink;
      case 'Disbursement Done':
        return teal;
      case 'Cheque Hand Over Done':
        return indigo;
      default:
        return primary;
    }
  }

  static Color getProposalStatusColor(String value) {
    switch (value) {
      case 'Created':
        return blueGray;
      case 'Accepted':
        return green;
      case 'Deny':
        return red;
      case 'Follow Up':
        return orange;
      default:
        return primary;
    }
  }
}
