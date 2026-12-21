import 'package:material_ui/material_ui.dart';

@immutable
class MainTheme extends ThemeExtension<MainTheme> {
  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color primary;
  final Color primarySoft;
  final Color textHeading;
  final Color textBody;
  final Color textMuted;
  final Color border;
  final Color shadow;
  final Color rating;
  final Color error;
  final Color heroStart;
  final Color heroEnd;

  /// One colour per category, in the order the categories arrive.
  final List<Color> accents;

  const MainTheme({
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.primary,
    required this.primarySoft,
    required this.textHeading,
    required this.textBody,
    required this.textMuted,
    required this.border,
    required this.shadow,
    required this.rating,
    required this.error,
    required this.heroStart,
    required this.heroEnd,
    required this.accents,
  });

  Color accentAt(int index) => accents[index % accents.length];

  static const MainTheme light = MainTheme(
    background: Color(0xFFF5F6FA),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFECEEF5),
    primary: Color(0xFF5B4BFF),
    primarySoft: Color(0xFFEBE8FF),
    textHeading: Color(0xFF12141A),
    textBody: Color(0xFF3B4150),
    textMuted: Color(0xFF8A90A0),
    border: Color(0xFFE4E7EF),
    shadow: Color(0x1A1B1F3B),
    rating: Color(0xFFFFB020),
    error: Color(0xFFE5484D),
    heroStart: Color(0xFF5B4BFF),
    heroEnd: Color(0xFFC04BFF),
    accents: <Color>[
      Color(0xFF5B4BFF),
      Color(0xFFFF6B4A),
      Color(0xFFEC4899),
      Color(0xFF10B39A),
      Color(0xFF3B82F6),
      Color(0xFFF59E0B),
    ],
  );

  static const MainTheme dark = MainTheme(
    background: Color(0xFF0D0F14),
    surface: Color(0xFF161922),
    surfaceMuted: Color(0xFF1F2330),
    primary: Color(0xFF8B7DFF),
    primarySoft: Color(0xFF262247),
    textHeading: Color(0xFFF3F4F8),
    textBody: Color(0xFFC5C9D6),
    textMuted: Color(0xFF7C8293),
    border: Color(0xFF262A36),
    shadow: Color(0x66000000),
    rating: Color(0xFFFFC24D),
    error: Color(0xFFFF6B6F),
    heroStart: Color(0xFF4B3BFF),
    heroEnd: Color(0xFFA23BFF),
    accents: <Color>[
      Color(0xFF8B7DFF),
      Color(0xFFFF8A6B),
      Color(0xFFF472B6),
      Color(0xFF2DD4BF),
      Color(0xFF60A5FA),
      Color(0xFFFBBF24),
    ],
  );

  @override
  MainTheme copyWith({
    Color? background,
    Color? surface,
    Color? surfaceMuted,
    Color? primary,
    Color? primarySoft,
    Color? textHeading,
    Color? textBody,
    Color? textMuted,
    Color? border,
    Color? shadow,
    Color? rating,
    Color? error,
    Color? heroStart,
    Color? heroEnd,
    List<Color>? accents,
  }) {
    return MainTheme(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      textHeading: textHeading ?? this.textHeading,
      textBody: textBody ?? this.textBody,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      shadow: shadow ?? this.shadow,
      rating: rating ?? this.rating,
      error: error ?? this.error,
      heroStart: heroStart ?? this.heroStart,
      heroEnd: heroEnd ?? this.heroEnd,
      accents: accents ?? this.accents,
    );
  }

  @override
  MainTheme lerp(ThemeExtension<MainTheme>? other, double t) {
    if (other is! MainTheme) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return MainTheme(
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceMuted: mix(surfaceMuted, other.surfaceMuted),
      primary: mix(primary, other.primary),
      primarySoft: mix(primarySoft, other.primarySoft),
      textHeading: mix(textHeading, other.textHeading),
      textBody: mix(textBody, other.textBody),
      textMuted: mix(textMuted, other.textMuted),
      border: mix(border, other.border),
      shadow: mix(shadow, other.shadow),
      rating: mix(rating, other.rating),
      error: mix(error, other.error),
      heroStart: mix(heroStart, other.heroStart),
      heroEnd: mix(heroEnd, other.heroEnd),
      accents: <Color>[
        for (int i = 0; i < accents.length; i++)
          mix(accents[i], other.accentAt(i)),
      ],
    );
  }
}
