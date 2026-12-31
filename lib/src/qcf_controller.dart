import 'package:flutter/widgets.dart';
import 'package:qcf_quran/qcf_quran.dart';

/// Optional [ChangeNotifier] controller that coordinates [PageController]
/// navigation (1-based pages, Surahs, and verses), active [QcfThemeData],
/// and verse selection/highlighting for [PageviewQuran].
class QcfController extends ChangeNotifier {
  /// Underlying Flutter [PageController] (0-based index = `currentPage - 1`).
  final PageController pageController;

  int _currentPage;
  QcfThemeData _theme;
  (int surah, int verse)? _selectedVerse;

  /// Creates a controller starting at 1-based [initialPage] (`1..604`) with
  /// [theme] (defaulting to `const QcfThemeData()`).
  QcfController({int initialPage = 1, QcfThemeData? theme})
    : assert(initialPage >= 1 && initialPage <= totalPagesCount),
      _currentPage = initialPage,
      _theme = theme ?? const QcfThemeData(),
      pageController = PageController(initialPage: initialPage - 1);

  /// Current 1-based Mushaf page (`1..604`).
  int get currentPage => _currentPage;

  /// Active [QcfThemeData].
  QcfThemeData get theme => _theme;

  /// Currently selected/highlighted `(surahNumber, verseNumber)`, if any.
  (int surah, int verse)? get selectedVerse => _selectedVerse;

  /// Syncs [currentPage] from [PageviewQuran.onPageChanged].
  void onPageChanged(int pageNumber) {
    if (pageNumber < 1 || pageNumber > totalPagesCount) return;
    if (_currentPage != pageNumber) {
      _currentPage = pageNumber;
      notifyListeners();
    }
  }

  /// Jumps (or animates if [animate] is `true`) to 1-based [pageNumber]
  /// (`1..604`).
  void jumpToPage(
    int pageNumber, {
    bool animate = false,
    Duration duration = const Duration(milliseconds: 280),
    Curve curve = Curves.easeOutCubic,
  }) {
    if (pageNumber < 1 || pageNumber > totalPagesCount) {
      throw RangeError.range(pageNumber, 1, totalPagesCount, 'pageNumber');
    }
    _currentPage = pageNumber;
    if (pageController.hasClients) {
      if (animate) {
        pageController.animateToPage(
          pageNumber - 1,
          duration: duration,
          curve: curve,
        );
      } else {
        pageController.jumpToPage(pageNumber - 1);
      }
    }
    notifyListeners();
  }

  /// Jumps to the opening page of [surahNumber] (`1..114`).
  void jumpToSurah(int surahNumber, {bool animate = false}) {
    jumpToPage(getPageNumber(surahNumber, 1), animate: animate);
  }

  /// Jumps to the page containing [surahNumber]:[verseNumber], optionally
  /// selecting it via [highlight].
  void jumpToVerse(
    int surahNumber,
    int verseNumber, {
    bool animate = false,
    bool highlight = false,
  }) {
    final page = getPageNumber(surahNumber, verseNumber);
    if (highlight) {
      _selectedVerse = (surahNumber, verseNumber);
    }
    jumpToPage(page, animate: animate);
  }

  /// Replaces the active [QcfThemeData].
  void setTheme(QcfThemeData newTheme) {
    _theme = newTheme;
    notifyListeners();
  }

  /// Selects or clears the highlighted verse.
  void selectVerse(int? surahNumber, int? verseNumber) {
    _selectedVerse =
        (surahNumber != null && verseNumber != null)
            ? (surahNumber, verseNumber)
            : null;
    notifyListeners();
  }

  /// Returns a [QcfThemeData] with a highlight background applied to
  /// [selectedVerse].
  QcfThemeData themeWithSelectionHighlight({Color? highlightColor}) {
    final effectiveHighlight =
        highlightColor ??
        (_theme.pageBackgroundColor.computeLuminance() < 0.2
            ? const Color(0x44F59E0B)
            : const Color(0x33F59E0B));
    final baseCallback = _theme.verseBackgroundColor;
    return _theme.copyWith(
      verseBackgroundColor: (surah, verse) {
        if (_selectedVerse != null &&
            _selectedVerse!.$1 == surah &&
            _selectedVerse!.$2 == verse) {
          return effectiveHighlight;
        }
        return baseCallback?.call(surah, verse);
      },
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
