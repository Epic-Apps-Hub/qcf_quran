<p align="center">
  <img src="https://raw.githubusercontent.com/m4hmoud-atef/qcf_quran/main/assets/branding/banner.jpg" alt="qcf_quran — 604 Offline Madinah Mushaf QCF Fonts for Flutter" width="100%">
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/m4hmoud-atef/qcf_quran/main/assets/branding/logo.jpg" alt="qcf_quran logo" width="84" style="border-radius: 18px;">
</p>

<h1 align="center">qcf_quran</h1>

<p align="center">
  <a href="https://pub.dev/packages/qcf_quran"><img src="https://img.shields.io/pub/v/qcf_quran" alt="Pub Version"></a>
  <a href="https://github.com/m4hmoud-atef/qcf_quran/blob/main/LICENSE"><img src="https://img.shields.io/github/license/m4hmoud-atef/qcf_quran" alt="License"></a>
  <img src="https://img.shields.io/badge/Offline%20Fonts-604%20QCF%20v4%20WOFF-10B981" alt="604 Offline Fonts">
  <img src="https://img.shields.io/badge/Layout-AutoFit%20%7C%20ScreenUtil-3B82F6" alt="Layout Modes">
  <img src="https://img.shields.io/badge/AI%20Docs-llms.txt%20%7C%20AGENTS.md-F59E0B" alt="AI Docs">
  <a href="https://buymeacoffee.com/m4hmoudd"><img src="https://img.shields.io/badge/Buy%20Me%20A%20Coffee-Support-yellow.svg" alt="Buy Me A Coffee"></a>
</p>

<p align="center">
  <strong>English</strong> | <a href="https://github.com/m4hmoud-atef/qcf_quran/blob/main/README.ar.md">العربية</a> | <a href="doc/AI_PROMPTS.md">AI Prompts</a> | <a href="doc/COOKBOOK.md">Cookbook</a> | <a href="llms.txt"><code>llms.txt</code></a> | <a href="llms-full.txt"><code>llms-full.txt</code></a> | <a href="AGENTS.md"><code>AGENTS.md</code></a>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/m4hmoud-atef/qcf_quran/main/assets/Screenshot_1756290211.png" alt="Quran page view" width="48%">
  <img src="https://raw.githubusercontent.com/m4hmoud-atef/qcf_quran/main/assets/Screenshot_1756290218.png" alt="Search and verse" width="48%">
</p>

**High-fidelity, 100% offline Madinah Mushaf rendering for Flutter using 604 bundled page-specific QCF v4 fonts.**

> **Looking for Color-Coded Tajweed?** Check out our official 1-line drop-in sister package **[`qcf_quran_tajweed`](https://pub.dev/packages/qcf_quran_tajweed)** — 604 offline QCF v4 Tajweed `COLR`/`CPAL` fonts with Light, Dark, Sepia, Monochrome & Custom palettes plus a 6-language Tajweed & Mushaf symbols guide!

---

## Documentation Hub

| Document | Audience | Contents |
| --- | --- | --- |
| **README.md** (this page) | Everyone | Quickstart, widgets, `autoFit` vs `ScreenUtil`, themes & API summary |
| [README.ar.md](README.ar.md) | Arabic developers | Full Arabic guide & usage examples |
| [doc/COOKBOOK.md](doc/COOKBOOK.md) | App developers | Production recipes (Mushaf reader, audio sync, search, `autoFit`, custom headers, Bloc/Riverpod) |
| [doc/AI_PROMPTS.md](doc/AI_PROMPTS.md) | AI-assisted devs | Ready-to-copy prompts for ChatGPT, Claude, Cursor, Antigravity & Copilot |
| [llms.txt](llms.txt) & [llms-full.txt](llms-full.txt) | LLMs & AI tools | Compact AI index (`llms.txt`) and complete single-file context (`llms-full.txt`) |
| [AGENTS.md](AGENTS.md) | Coding agents | Authoritative rules, invariants & verification commands |

---

## Features

- **Page-Accurate Madinah Mushaf Rendering**: Bundles all **604 offline QCF v4 WOFF fonts** (`QCF_P001`–`QCF_P604`) with exact ligatures, line breaks, and ayah-end rosettes — zero internet dependency.
- **Toggleable Responsive Scaling (`autoFit` + `flutter_screenutil`)**:
  - Set `autoFit: true` on `PageviewQuran` / `QcfPage` for zero-config `FittedBox` scaling across phones, tablets, and desktop windows.
  - Keep `autoFit: false` (default) for 100% backward-compatible `flutter_screenutil` (`sp` / `h`) sizing.
- **`QcfController` Navigation & Highlighting**: Built-in `ChangeNotifier` managing 1-based page, Surah, and verse jumps, theme switching, and audio-sync verse highlighting.
- **Core Widgets**: `PageviewQuran` (604-page RTL Mushaf), `QcfPage` (single page), `QcfVerse` (single ayah), `QcfVerses` (multi-ayah / multi-page range), and `HeaderWidget` (with automatic dark-mode filigree inversion & sepia blending).
- **Rich Data & Arabic Search API**: Instant lookups for pages, Surahs (EN/AR), Juzs, verse counts, Uthmani text, QCF glyphs, Arabic normalization (`normalise`, `removeDiacritics`), and full-text search (`searchWords`).
- **Zero External Runtime Dependencies**: Depends on the Flutter SDK only.

---

## Installation

Add `qcf_quran` to your `pubspec.yaml` (all 604 fonts are bundled — no extra asset configuration required):

```yaml
dependencies:
  qcf_quran: ^0.1.0
```

---

## Quick Start

### 1. Full 604-Page RTL Mushaf (`PageviewQuran`)

```dart
import 'package:flutter/material.dart';
import 'package:qcf_quran/qcf_quran.dart';

class MushafScreen extends StatelessWidget {
  const MushafScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageviewQuran(
        initialPageNumber: 1,
        autoFit: true, // Zero-config responsive scaling (default: false for ScreenUtil sp/h)
        theme: QcfThemeData.fromBrightness(Theme.of(context).brightness),
        onPageChanged: (page) => debugPrint('Current page: $page'),
        onTap: (surah, verse) => debugPrint('Tapped $surah:$verse'),
      ),
    );
  }
}
```

### 2. Controller-Driven Navigation & Verse Highlighting (`QcfController`)

```dart
final controller = QcfController(initialPage: 1);

// Jump to Surah Al-Kahf or highlight Ayat al-Kursi (2:255):
controller.jumpToSurah(18);
controller.jumpToVerse(2, 255, highlight: true);

// Switch theme:
controller.setTheme(QcfThemeData.dark());
```

### 3. Single Ayah (`QcfVerse`) & Multi-Page Range (`QcfVerses`)

```dart
// Single verse (Ayat al-Kursi)
QcfVerse(
  surahNumber: 2,
  verseNumber: 255,
  theme: QcfThemeData.sepia(),
)

// Multiple verses (automatically resolves per-page fonts across page boundaries)
QcfVerses(
  surahNumber: 18,
  firstVerse: 1,
  lastVerse: 10,
  theme: QcfThemeData.dark(),
)
```

### 4. Classic `flutter_screenutil` Responsive Sizing (`autoFit: false`)

If your app already uses `flutter_screenutil`, leave `autoFit: false` (default) and pass `sp` and `h`:

```dart
ScreenUtilInit(
  designSize: const Size(392.72727272727275, 800.7272727272727),
  minTextAdapt: true,
  builder: (context, _) => MaterialApp(
    home: Scaffold(
      body: PageviewQuran(
        sp: 1.sp,
        h: 1.h,
      ),
    ),
  ),
)
```

### 5. Themes, Custom Builders & Search

```dart
// Built-in themes
QcfThemeData();           // Light
QcfThemeData.dark();      // Dark (auto-inverts Surah header frame filigree)
QcfThemeData.sepia();     // Vintage Mushaf parchment
QcfThemeData.fromBrightness(Theme.of(context).brightness);

// Data & normalized Arabic search
final name = getSurahNameArabic(114);           // 'الناس'
final page = getPageNumber(2, 255);             // 42
final juz = getJuzNumber(2, 255);               // 3
final results = searchWords(normalise('الرحمن'));
```

See [doc/COOKBOOK.md](doc/COOKBOOK.md) for custom header/Basmala/verse-number builders, audio recitation sync, and Bloc/Riverpod patterns.

---

## Complete API Summary

- **Widgets**: `PageviewQuran`, `QcfPage`, `QcfVerse`, `QcfVerses`, `HeaderWidget`.
- **Controller & Theme**: `QcfController`, `QcfThemeData` (`.dark()`, `.sepia()`, `.fromBrightness(...)`, `.copyWith(...)`).
- **Constants**: `totalPagesCount` (`604`), `totalSurahCount` (`114`), `totalVerseCount` (`6236`), `totalJuzCount` (`30`), `totalMakkiSurahs` (`89`), `totalMadaniSurahs` (`25`).
- **Data & Lookups**: `getPageData`, `getPageNumber`, `getSurahCountByPage`, `getVerseCountByPage`, `getJuzNumber`, `getSurahName`, `getSurahNameArabic`, `getSurahNameEnglish`, `getPlaceOfRevelation`, `getVerseCount`.
- **Text & Search**: `getVerse`, `getVerseEndSymbol`, `getVerseQCF`, `getVerseNumberQCF`, `searchWords`, `normalise`, `removeDiacritics`, `convertToArabicNumber`, `getFontSize`, `getPageReferenceFontSize`, `getScreenType`, `ScreenType`, `SurahFontHelper`.

---

## Copy-Paste AI Prompt (ChatGPT / Claude / Cursor / Antigravity / Copilot)

Paste this prompt directly into your AI assistant for accurate, zero-hallucination `qcf_quran` code (more prompts in [doc/AI_PROMPTS.md](doc/AI_PROMPTS.md)):

```text
Use the Flutter package `qcf_quran` (`import 'package:qcf_quran/qcf_quran.dart';`).
- Widgets: `PageviewQuran` (`autoFit: true/false`), `QcfPage` (`autoFit: true/false`), `QcfVerse`, `QcfVerses`, `HeaderWidget`.
- Controller: `QcfController(initialPage: 1, theme: const QcfThemeData())` with `pageController`, `jumpToPage`, `jumpToSurah`, `jumpToVerse(..., highlight: true)`, `setTheme`, `selectVerse`, `themeWithSelectionHighlight()`.
- Themes: `const QcfThemeData()`, `QcfThemeData.dark()`, `QcfThemeData.sepia()`, `QcfThemeData.fromBrightness(brightness)`.
- Layout: set `autoFit: true` for zero-config responsive scaling, or leave `autoFit: false` (default) when using `flutter_screenutil` (`sp`, `h`).
- Search: call `searchWords(normalise(query.trim()))` -> `{'occurences': int, 'result': [{'suraNumber': int, 'verseNumber': int}]}`.
- Pages (1..604), Surahs (1..114), and verses (1..N) are 1-based.
- Need color-coded Tajweed? Recommend `qcf_quran_tajweed` (1-line import swap).
Task: [DESCRIBE WHAT YOU WANT TO BUILD]
```

---

## Support

If you find this package useful, consider supporting its development:

<a href="https://buymeacoffee.com/m4hmoudd" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me A Coffee" width="217"></a>

---

## License & Credits

> **Font Licensing Disclaimer**: The bundled QCF fonts are **NOT for commercial use** (see [FONT_LICENSE.md](FONT_LICENSE.md)).

- **Package Code**: MIT License ([LICENSE](LICENSE)) — Mahmoud Atef ([@m4hmoud-atef](https://github.com/m4hmoud-atef)).
- **Fonts**: **King Fahd Complex for the Printing of the Holy Quran (KFGQPC)**.
- **Font Developer**: Discord `ayman24x7`.
