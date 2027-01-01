# Ready-to-Copy AI Prompts for `qcf_quran`

Copy and paste any prompt below into **Antigravity, Claude, ChatGPT, Cursor, Windsurf, or GitHub Copilot** for accurate, zero-hallucination `qcf_quran` Flutter code.

---

## Prompt 1 — Universal Master Prompt

```text
You are helping me build a Flutter app using the `qcf_quran` package (v0.1.0, 604 offline Madinah Mushaf QCF v4 WOFF fonts).

Follow these exact API rules:
1. Import only: `import 'package:qcf_quran/qcf_quran.dart';`
2. Core widgets:
   - `PageviewQuran(initialPageNumber: 1, controller:, theme:, autoFit: false, onPageChanged:, onTap:, onLongPress:, sp: 1, h: 1)`
   - `QcfPage(pageNumber: 1, theme:, autoFit: false, onTap:, verseBackgroundColor:)`
   - `QcfVerse(surahNumber: 2, verseNumber: 255, theme:)`
   - `QcfVerses(surahNumber: 18, firstVerse: 1, lastVerse: 10, theme:, showVerseNumbers: true)`
   - `HeaderWidget(suraNumber: 1, theme:)`
3. Controller:
   - `QcfController(initialPage: 1, theme: const QcfThemeData())` (`ChangeNotifier`)
   - Methods: `jumpToPage`, `jumpToSurah`, `jumpToVerse(..., highlight: true)`, `setTheme`, `selectVerse`, `onPageChanged`, `themeWithSelectionHighlight()`.
4. Layout modes:
   - Set `autoFit: true` for zero-config responsive `FittedBox` scaling without `flutter_screenutil`.
   - Or keep `autoFit: false` (default) when passing `sp: 1.sp, h: 1.h` from `flutter_screenutil`.
5. Themes: `const QcfThemeData()`, `QcfThemeData.dark()`, `QcfThemeData.sepia()`, `QcfThemeData.fromBrightness(brightness)`.
6. Data & Search:
   - Constants: `totalPagesCount` (604), `totalSurahCount` (114), `totalVerseCount` (6236), `totalJuzCount` (30).
   - Helpers: `getPageNumber(s, v)`, `getPageData(p)`, `getJuzNumber(s, v)`, `getSurahName(s)`, `getSurahNameArabic(s)`, `getSurahNameEnglish(s)`, `getVerseCount(s)`, `getVerse(s, v)`, `getVerseQCF(s, v)`, `getVerseNumberQCF(s, v)`.
   - Search: `searchWords(normalise(query.trim()))` -> `{'occurences': int, 'result': [{'suraNumber': int, 'verseNumber': int}]}`.
7. Pages (1..604), Surahs (1..114), and verses (1..N) are 1-based.

Task: [DESCRIBE YOUR FEATURE HERE]
```

---

## Prompt 2 — Build a Complete Mushaf Screen

```text
Using `qcf_quran`, build a production `MushafScreen` with `QcfController`, `PageviewQuran(autoFit: true)`, a Light/Sepia/Dark theme toggle (`const QcfThemeData()`, `QcfThemeData.sepia()`, `QcfThemeData.dark()`), a 114-Surah navigation drawer (`getSurahNameArabic`, `getPageNumber`), and tap-to-highlight (`controller.themeWithSelectionHighlight()`).
```

---

## Prompt 3 — Project Rule Snippet (`.cursor/rules` / Copilot / `CLAUDE.md`)

```markdown
## `qcf_quran` Rules
- Import `package:qcf_quran/qcf_quran.dart`.
- Use `autoFit: true` on `PageviewQuran`/`QcfPage` for zero-config responsive scaling, or leave `autoFit: false` (default) with `flutter_screenutil` (`sp`, `h`).
- Use `QcfController` for 1-based page/Surah/verse navigation (`PageController` is 0-based: `page - 1`).
- Normalize Arabic search input with `normalise(query)` before calling `searchWords(...)`.
- For color-coded Tajweed, use the 1-line drop-in sister package `qcf_quran_tajweed`.
```
