import 'package:flutter/gestures.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:qcf_quran/qcf_quran.dart';

/// A widget that renders a single page of the Quran (`1..604`).
///
/// Use this if you want to build your own [PageView] or layout
/// and need granular control over each page's state and rendering.
class QcfPage extends StatefulWidget {
  /// The 1-based page number (`1..604`).
  final int pageNumber;

  /// Theme configuration for styling the page.
  final QcfThemeData theme;

  /// Optional font size override.
  final double? fontSize;

  /// Scaling factor for screen width/pixel density (default `1.0`).
  final double sp;

  /// Scaling factor for screen height (default `1.0`).
  final double h;

  /// Callback when a verse is long-pressed.
  final void Function(int surahNumber, int verseNumber)? onLongPress;

  /// Callback when long-press ends.
  final void Function(int surahNumber, int verseNumber)? onLongPressUp;

  /// Callback when long-press is cancelled.
  final void Function(int surahNumber, int verseNumber)? onLongPressCancel;

  /// Callback when long-press starts (includes details).
  final void Function(
    int surahNumber,
    int verseNumber,
    LongPressStartDetails details,
  )?
  onLongPressDown;

  /// Callback when a verse is tapped.
  final void Function(int surahNumber, int verseNumber)? onTap;

  /// Optional callback to customize verse background color dynamically.
  final Color? Function(int surahNumber, int verseNumber)? verseBackgroundColor;

  /// Whether to automatically fit the full Madinah Mushaf page inside the
  /// available viewport using [LayoutBuilder] and [FittedBox] without requiring
  /// `flutter_screenutil` (`sp` / `h`).
  ///
  /// Defaults to `false` to preserve classic `sp` / `h` layout.
  final bool autoFit;

  const QcfPage({
    super.key,
    required this.pageNumber,
    this.theme = const QcfThemeData(),
    this.fontSize,
    this.sp = 1.0,
    this.h = 1.0,
    this.onLongPress,
    this.onLongPressUp,
    this.onLongPressCancel,
    this.onLongPressDown,
    this.onTap,
    this.verseBackgroundColor,
    this.autoFit = false,
  });

  @override
  State<QcfPage> createState() => _QcfPageState();
}

class _QcfPageState extends State<QcfPage> {
  final List<GestureRecognizer> _recognizers = <GestureRecognizer>[];

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  void _disposeRecognizers() {
    for (final r in _recognizers) {
      r.dispose();
    }
    _recognizers.clear();
  }

  @override
  Widget build(BuildContext context) {
    _disposeRecognizers();

    if (widget.pageNumber < 1 || widget.pageNumber > 604) {
      return Center(child: Text('Invalid page number: ${widget.pageNumber}'));
    }

    final theme = widget.theme;
    final isAutoFit = widget.autoFit;
    final ranges = getPageData(widget.pageNumber);
    final pageFont = "QCF_P${widget.pageNumber.toString().padLeft(3, '0')}";
    final baseFontSize =
        widget.fontSize ??
        theme.fontSize ??
        (isAutoFit
            ? getPageReferenceFontSize(widget.pageNumber)
            : getFontSize(widget.pageNumber, context) * widget.sp);
    final screenSize = MediaQuery.of(context).size;
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    final verseSpans = <InlineSpan>[];
    if (!isAutoFit && (widget.pageNumber == 2 || widget.pageNumber == 1)) {
      verseSpans.add(
        WidgetSpan(child: SizedBox(height: screenSize.height * .175)),
      );
    }

    for (final r in ranges) {
      final surah = int.parse(r['surah'].toString());
      final start = int.parse(r['start'].toString());
      final end = int.parse(r['end'].toString());

      for (int v = start; v <= end; v++) {
        if (v == start && v == 1) {
          if (theme.showHeader) {
            verseSpans.add(
              WidgetSpan(
                child: HeaderWidget(
                  suraNumber: surah,
                  theme: theme,
                  useReferenceSize: isAutoFit,
                ),
              ),
            );
          }
          if (theme.showBasmala &&
              widget.pageNumber != 1 &&
              widget.pageNumber != 187) {
            if (theme.basmalaBuilder != null) {
              verseSpans.add(
                WidgetSpan(
                  child: theme.basmalaBuilder!(surah),
                  alignment: PlaceholderAlignment.middle,
                ),
              );
              verseSpans.add(const TextSpan(text: "\n"));
            } else {
              verseSpans.add(
                TextSpan(
                  text: " ﱁ  ﱂﱃﱄ\n",
                  style: TextStyle(
                    fontFamily: "QCF_P001",
                    package: 'qcf_quran',
                    fontSize:
                        isAutoFit
                            ? theme.basmalaFontSizeSmall
                            : getScreenType(context) == ScreenType.large
                            ? theme.basmalaFontSizeLarge * widget.sp
                            : theme.basmalaFontSizeSmall * widget.sp,
                    color: theme.basmalaColor,
                  ),
                ),
              );
            }
          }
        }

        GestureRecognizer? recognizer;
        if (widget.onTap != null) {
          recognizer =
              TapGestureRecognizer()
                ..onTap = () => widget.onTap?.call(surah, v);
          _recognizers.add(recognizer);
        } else if (widget.onLongPress != null ||
            widget.onLongPressDown != null ||
            widget.onLongPressUp != null ||
            widget.onLongPressCancel != null) {
          final longPressRecognizer = LongPressGestureRecognizer();
          longPressRecognizer.onLongPress = () {
            widget.onLongPress?.call(surah, v);
          };
          longPressRecognizer.onLongPressStart = (d) {
            widget.onLongPressDown?.call(surah, v, d);
          };
          longPressRecognizer.onLongPressUp = () {
            widget.onLongPressUp?.call(surah, v);
          };
          longPressRecognizer.onLongPressEnd = (d) {
            widget.onLongPressCancel?.call(surah, v);
          };
          recognizer = longPressRecognizer;
          _recognizers.add(recognizer);
        }

        final verseBgColor =
            theme.verseBackgroundColor?.call(surah, v) ??
            widget.verseBackgroundColor?.call(surah, v);

        InlineSpan verseNumberSpan;
        if (theme.verseNumberBuilder != null) {
          verseNumberSpan = theme.verseNumberBuilder!(
            surah,
            v,
            getVerseNumberQCF(surah, v),
          );
        } else {
          verseNumberSpan = TextSpan(
            text: getVerseNumberQCF(surah, v),
            style: TextStyle(
              fontFamily: pageFont,
              package: 'qcf_quran',
              color: theme.verseNumberColor,
              height:
                  isAutoFit
                      ? theme.verseNumberHeight
                      : theme.verseNumberHeight * widget.h,
              backgroundColor: theme.verseNumberBackgroundColor ?? verseBgColor,
            ),
          );
        }

        final String fullVerseText = getVerseQCF(
          surah,
          v,
          verseEndSymbol: true,
        );
        final bool hasTrailingNewline = fullVerseText.endsWith('\n');

        String textWithoutSymbol = getVerseQCF(surah, v, verseEndSymbol: false);

        if (v == ranges[0]['start'] && textWithoutSymbol.startsWith("\n")) {
          textWithoutSymbol = textWithoutSymbol.replaceFirst("\n", "");
        }

        if (v == ranges[0]['start'] && textWithoutSymbol.length > 1) {
          textWithoutSymbol =
              "${textWithoutSymbol.substring(0, 1)}\u200A${textWithoutSymbol.substring(1)}";
        }

        verseSpans.add(
          TextSpan(
            text: textWithoutSymbol,
            recognizer: recognizer,
            style:
                verseBgColor != null
                    ? TextStyle(backgroundColor: verseBgColor)
                    : null,
            children: [
              verseNumberSpan,
              if (hasTrailingNewline) const TextSpan(text: '\n'),
            ],
          ),
        );
      }
    }

    if (isAutoFit) {
      const double designWidth = 392.73;
      return LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            color: theme.pageBackgroundColor,
            padding: EdgeInsets.symmetric(
              horizontal: theme.horizontalPadding,
              vertical: theme.verticalPadding,
            ),
            alignment: Alignment.center,
            child: FittedBox(
              fit: BoxFit.contain,
              alignment: Alignment.center,
              child: SizedBox(
                width: designWidth,
                child: Text.rich(
                  TextSpan(children: verseSpans),
                  locale: const Locale("ar"),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontFamily: pageFont,
                    package: 'qcf_quran',
                    fontSize: baseFontSize,
                    color: theme.verseTextColor,
                    height:
                        (widget.pageNumber == 1 || widget.pageNumber == 2)
                            ? 2.2
                            : theme.verseHeight,
                    letterSpacing: theme.letterSpacing,
                    wordSpacing: theme.wordSpacing,
                  ),
                ),
              ),
            ),
          );
        },
      );
    }

    return Stack(
      children: [
        Scrollbar(
          child: SingleChildScrollView(
            child: SizedBox(
              height: screenSize.height,
              width: screenSize.width,
              child: ListView(
                shrinkWrap: true,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.zero,
                      child: Text.rich(
                        TextSpan(children: verseSpans),
                        locale: const Locale("ar"),
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontFamily: pageFont,
                          package: 'qcf_quran',
                          fontSize:
                              isPortrait
                                  ? baseFontSize
                                  : (widget.pageNumber == 1 ||
                                      widget.pageNumber == 2)
                                  ? 20 * widget.sp
                                  : baseFontSize - (17 * widget.sp),
                          color: theme.verseTextColor,
                          height:
                              isPortrait
                                  ? (widget.pageNumber == 1 ||
                                          widget.pageNumber == 2)
                                      ? 2.2 * widget.h
                                      : theme.verseHeight * widget.h
                                  : 4 * widget.h,
                          letterSpacing: theme.letterSpacing,
                          wordSpacing: theme.wordSpacing,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
