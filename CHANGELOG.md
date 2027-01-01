## 0.1.1

- Docs: Add matching package hero banner & logo creatives, overhauled `README.md` & `README.ar.md`, `doc/COOKBOOK.md`, `doc/AI_PROMPTS.md`, and `llms-full.txt`.
- Chore: Fix all `example/lib/` analyzer infos, add `.pubignore`, and expand tests covering `QcfController` and toggleable `autoFit`.

## 0.1.0

- Feat: Add toggleable `autoFit` mode on `QcfPage` and `PageviewQuran` (`autoFit: true` scales cleanly via `FittedBox` without `flutter_screenutil`; `autoFit: false` default preserves classic `sp`/`h` behavior).
- Feat: Add optional `QcfController` (`ChangeNotifier`) for 1-based page/Surah/verse navigation, theme switching, and verse selection highlights.
- Feat: Add `QcfThemeData.fromBrightness(Brightness)` and automatic dark-mode filigree inversion / sepia multiply blending in `HeaderWidget`.
- Fix: Properly dispose `GestureRecognizer` instances in `QcfPage` and wrap `PageviewQuran` pages in `RepaintBoundary`.
- Fix: Normalize `pubspec.yaml` font asset paths to POSIX forward slashes, keep `LICENSE` as pure OSI MIT (moved font notice to `FONT_LICENSE.md`), and resolve Flutter 3.47+ `material.dart` deprecation infos for full pub.dev score.
- Docs: Add AI-ready docs (`llms.txt`, `AGENTS.md`) and cross-link to the Tajweed sister package `qcf_quran_tajweed`.

## 0.0.5

- Feat: Update Surah font and adjust alignments.
- Docs: Add Open Source and Non-Commercial Use disclaimer.

## 0.0.4

- Misc: Version bump.

## 0.0.3

- Fix: Improve bismillah rendering with proper spacing and line handling
- Fix: Correct verse text formatting with proper spacing after first character

## 0.0.2
 
- Docs: Fix README images to absolute raw GitHub URLs so they render on pub.dev
- Docs: Fix Arabic README language link; add QCF fonts overview and video link
- Chore: Normalize hyphens in pubspec description to ASCII
 
## 0.0.1
 
- Initial release with per-page QCF fonts (604 pages), `QcfVerse` and `PageviewQuran` widgets, data helpers, and example app.