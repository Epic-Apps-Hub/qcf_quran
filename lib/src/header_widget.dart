// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:qcf_quran/qcf_quran.dart';

/// Decorative Surah header widget displaying the calligraphic Surah name
/// inside the classic Mushaf header frame.
class HeaderWidget extends StatelessWidget {
  /// 1-based Surah number (`1..114`).
  final int suraNumber;

  /// Optional theme configuration for customizing header appearance.
  final QcfThemeData? theme;

  /// When `true`, renders at the fixed Madinah Mushaf reference dimensions
  /// so [FittedBox] in `QcfPage(autoFit: true)` scales proportionally.
  final bool useReferenceSize;

  const HeaderWidget({
    super.key,
    required this.suraNumber,
    this.theme,
    this.useReferenceSize = false,
  });

  static const List<double> _darkFrameMatrix = <double>[
    -0.88,
    0,
    0,
    0,
    250,
    0,
    -0.88,
    0,
    0,
    248,
    0,
    0,
    -0.88,
    0,
    245,
    0,
    0,
    0,
    1,
    0,
  ];

  @override
  Widget build(BuildContext context) {
    final bool isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    final effectiveTheme = theme ?? const QcfThemeData();

    if (effectiveTheme.customHeaderBuilder != null) {
      return effectiveTheme.customHeaderBuilder!(suraNumber);
    }

    final isDarkBackground =
        effectiveTheme.pageBackgroundColor.computeLuminance() < 0.2;
    final frameWidth =
        useReferenceSize
            ? effectiveTheme.headerWidthSmall
            : isPortrait
            ? getScreenType(context) == ScreenType.large
                ? effectiveTheme.headerWidthLarge
                : effectiveTheme.headerWidthSmall
            : MediaQuery.of(context).size.width * 0.8;

    Widget frameWidget = Image(
      image: const AssetImage('assets/mainframe.png', package: 'qcf_quran'),
      colorBlendMode: isDarkBackground ? null : BlendMode.multiply,
      width: frameWidth,
    );

    if (isDarkBackground) {
      frameWidget = ColorFiltered(
        colorFilter: const ColorFilter.matrix(_darkFrameMatrix),
        child: frameWidget,
      );
    }

    return InkWell(
      borderRadius: BorderRadius.circular(effectiveTheme.headerBorderRadius),
      child: Container(
        decoration: BoxDecoration(color: effectiveTheme.headerBackgroundColor),
        width: double.infinity,
        child: Stack(
          alignment: Alignment.center,
          children: [
            frameWidget,
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text: 'surah${suraNumber.toString().padLeft(3, '0')}',
                style: TextStyle(
                  fontFamily: SurahFontHelper.fontFamily,
                  package: 'qcf_quran',
                  fontSize:
                      useReferenceSize
                          ? effectiveTheme.headerFontSizeSmall
                          : isPortrait
                          ? getScreenType(context) == ScreenType.large
                              ? effectiveTheme.headerFontSizeLarge
                              : effectiveTheme.headerFontSizeSmall
                          : MediaQuery.of(context).size.width * 0.05,
                  color: effectiveTheme.headerTextColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
