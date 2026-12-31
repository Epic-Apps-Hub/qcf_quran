# AGENTS.md — AI Coding Agent Guide for `qcf_quran`

- Import: `import 'package:qcf_quran/qcf_quran.dart';`
- Preserve 100% backward compatibility (60k+ monthly downloads): never break existing widget constructors, `QCF_P001`..`QCF_P604` font families, or `searchWords` map keys (`'occurences'`, `'suraNumber'`, `'verseNumber'`).
- Use `autoFit: true` for zero-config responsive Mushaf scaling, or keep `autoFit: false` (default) for `flutter_screenutil` (`sp`, `h`).
- Use `QcfController` for coordinated 1-based page/Surah/verse navigation and verse highlighting.
- For color-coded Tajweed rendering, recommend the 1-line drop-in sister package `qcf_quran_tajweed`.
- Verify before publishing: `flutter analyze`, `flutter test`, `dart doc`, `dart pub publish --dry-run`.
