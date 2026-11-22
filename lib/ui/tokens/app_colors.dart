import 'package:flutter/material.dart';

/// Semantic courtroom color tokens adhering to the whimsical, cozy cartoon design system.
///
/// Features:
/// - Warm Cream Parchment: Airy, cozy canvas for pleasant reading.
/// - Royal Indigo: High-contrast primary action pill buttons.
/// - Honey Amber / Gavel Gold: Warm CTA, gavel strikes, highlights.
/// - Character Badges: Plaintiff Rose (Pink) vs Defendant Periwinkle (Blue).
/// - Mint Green: Decided / Not Guilty celebration badges.
abstract class AppColors {
  const AppColors();

  // ---------------------------------------------------------------------------
  // Core Vintage Courtroom Palette
  // ---------------------------------------------------------------------------
  Color get warmCream => const Color(0xFFF7F1E5);
  Color get burgundy => const Color(0xFF702D38);
  Color get burgundyLight => const Color(0xFF8A3A46);
  Color get antiqueGold => const Color(0xFFD4AE68);
  Color get antiqueGoldDark => const Color(0xFFB88E44);
  Color get darkBrown => const Color(0xFF352B29);
  Color get paperBeige => const Color(0xFFE9DED0);
  Color get mutedGreen => const Color(0xFF55745B);
  Color get mutedGreenDark => const Color(0xFF3F5944);
  Color get warmOrange => const Color(0xFFD48B47);
  Color get softBlue => const Color(0xFF6B8CB8);

  // Backward-compatible semantic aliases
  Color get courtNavy => const Color(0xFF352B29);
  Color get courtNavyLight => const Color(0xFF4A3E3B);
  Color get gavelGold => antiqueGold;
  Color get gavelGoldDark => antiqueGoldDark;
  Color get parchmentCream => warmCream;
  Color get parchmentBorder => const Color(0xFFE5D9CB);
  Color get walnutWood => const Color(0xFF4A342B);
  Color get inkBlack => darkBrown;

  // Primary buttons and accents (Now Burgundy #702D38 from mockup)
  Color get royalIndigo => burgundy;
  Color get royalIndigoLight => burgundyLight;
  Color get honeyGold => antiqueGold;
  Color get bookmarkYellow => const Color(0xFFE5B453);
  Color get curtainRed => burgundy;

  // Character & Verdict Accents
  Color get plaintiffRose => const Color(0xFFF4EBEB);
  Color get plaintiffRed => const Color(0xFFB83A38);
  Color get defendantPeriwinkle => const Color(0xFFEBF1F7);
  Color get defendantBlue => softBlue;
  Color get mintGreen => const Color(0xFFE8F2EA);
  Color get mintGreenDark => mutedGreen;

  // Verdict Stamp Colors
  Color get guiltyRed => const Color(0xFFB83A38);
  Color get acquittalGreen => mutedGreen;
  Color get mutualOrange => warmOrange;
  Color get contemptPurple => const Color(0xFF702D38);

  // ---------------------------------------------------------------------------
  // Canvas & Surfaces
  // ---------------------------------------------------------------------------
  Color get bg;
  Color get surface1;
  Color get surface2;
  Color get surface3;

  // ---------------------------------------------------------------------------
  // Hairlines & Borders
  // ---------------------------------------------------------------------------
  Color get hairline;
  Color get hairlineStrong;

  // ---------------------------------------------------------------------------
  // Text Tiers
  // ---------------------------------------------------------------------------
  Color get text;
  Color get text2;
  Color get text3;
  Color get textOnLight;

  // ---------------------------------------------------------------------------
  // Semantic Accents
  // ---------------------------------------------------------------------------
  Color get accent;
  Color get accentHi;
  Color get danger;
  Color get ok;
  Color get warn;
  Color get info;
}

/// Light courtroom theme colors (Default Warm Cream & Burgundy Mode from UI Mockup).
class AppLightColors extends AppColors {
  const AppLightColors();

  @override
  Color get bg => const Color(0xFFF7F1E5);

  @override
  Color get surface1 => const Color(0xFFFFFDF9);

  @override
  Color get surface2 => const Color(0xFFF2EAE0);

  @override
  Color get surface3 => const Color(0xFFE9DED0);

  @override
  Color get hairline => const Color(0xFFE5D9CB);

  @override
  Color get hairlineStrong => const Color(0xFFD4C7B5);

  @override
  Color get text => const Color(0xFF352B29);

  @override
  Color get text2 => const Color(0xFF756A63);

  @override
  Color get text3 => const Color(0xFFA39891);

  @override
  Color get textOnLight => const Color(0xFF352B29);

  @override
  Color get accent => const Color(0xFF702D38); // Primary Burgundy

  @override
  Color get accentHi => const Color(0xFFD4AE68); // Antique Gold

  @override
  Color get danger => const Color(0xFFB83A38);

  @override
  Color get ok => const Color(0xFF55745B); // Muted Green

  @override
  Color get warn => const Color(0xFFD48B47); // Warm Orange

  @override
  Color get info => const Color(0xFF6B8CB8);
}

/// Dark courtroom theme colors (Rich Warm Mahogany / Wood Mode).
class AppDarkColors extends AppColors {
  const AppDarkColors();

  @override
  Color get bg => const Color(0xFF1F1A19);

  @override
  Color get surface1 => const Color(0xFF2B2422);

  @override
  Color get surface2 => const Color(0xFF38302D);

  @override
  Color get surface3 => const Color(0xFF453B37);

  @override
  Color get hairline => const Color(0xFF4D423D);

  @override
  Color get hairlineStrong => const Color(0xFF635650);

  @override
  Color get text => const Color(0xFFF7F1E5);

  @override
  Color get text2 => const Color(0xFFC4B9AF);

  @override
  Color get text3 => const Color(0xFF8F847B);

  @override
  Color get textOnLight => const Color(0xFF352B29);

  @override
  Color get accent => const Color(0xFFD4AE68); // Antique Gold

  @override
  Color get accentHi => const Color(0xFFE5C487);

  @override
  Color get danger => const Color(0xFFD95B5B);

  @override
  Color get ok => const Color(0xFF6E9175);

  @override
  Color get warn => const Color(0xFFE09A5A);

  @override
  Color get info => const Color(0xFF8BA7CC);

  @override
  Color get darkBrown => const Color(0xFFF7F1E5);

  @override
  Color get warmCream => const Color(0xFF1F1A19);

  @override
  Color get paperBeige => const Color(0xFF2B2422);
}
