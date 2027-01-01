# `qcf_quran` Cookbook — Production Recipes

Copy-pasteable Flutter recipes for production Quran apps built with `qcf_quran`.

---

## 1. Full Mushaf Reader with Theme Switcher & Surah Drawer (`QcfController`)

```dart
import 'package:flutter/material.dart';
import 'package:qcf_quran/qcf_quran.dart';

class MushafReaderScreen extends StatefulWidget {
  const MushafReaderScreen({super.key});

  @override
  State<MushafReaderScreen> createState() => _MushafReaderScreenState();
}

class _MushafReaderScreenState extends State<MushafReaderScreen> {
  final QcfController _controller = QcfController(initialPage: 1);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Page ${_controller.currentPage} / $totalPagesCount'),
            actions: [
              IconButton(
                icon: const Icon(Icons.light_mode),
                onPressed: () => _controller.setTheme(const QcfThemeData()),
              ),
              IconButton(
                icon: const Icon(Icons.auto_stories),
                onPressed: () => _controller.setTheme(QcfThemeData.sepia()),
              ),
              IconButton(
                icon: const Icon(Icons.dark_mode),
                onPressed: () => _controller.setTheme(QcfThemeData.dark()),
              ),
            ],
          ),
          drawer: Drawer(
            child: ListView.builder(
              itemCount: totalSurahCount,
              itemBuilder: (ctx, i) {
                final surah = i + 1;
                return ListTile(
                  title: Text(getSurahNameArabic(surah)),
                  subtitle: Text('${getSurahName(surah)} • Page ${getPageNumber(surah, 1)}'),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _controller.jumpToSurah(surah);
                  },
                );
              },
            ),
          ),
          body: PageviewQuran(
            controller: _controller.pageController,
            initialPageNumber: _controller.currentPage,
            autoFit: true,
            theme: _controller.themeWithSelectionHighlight(),
            onPageChanged: _controller.onPageChanged,
            onTap: _controller.selectVerse,
          ),
        );
      },
    );
  }
}
```

---

## 2. Audio Recitation Sync & Active Ayah Highlighting

```dart
void onAudioAyahChanged(QcfController controller, int surah, int verse) {
  final targetPage = getPageNumber(surah, verse);
  if (controller.currentPage != targetPage) {
    controller.jumpToVerse(surah, verse, animate: true, highlight: true);
  } else {
    controller.selectVerse(surah, verse);
  }
}
```

---

## 3. Normalized Arabic Search

```dart
final matches = searchWords(normalise(userInput.trim()));
// matches['occurences'] -> int
// matches['result'] -> [{'suraNumber': int, 'verseNumber': int}, ...]
```

---

## 4. Custom Surah Header, Basmala & Verse Number Builders

```dart
final customTheme = QcfThemeData.sepia().copyWith(
  customHeaderBuilder: (surah) => Container(
    padding: const EdgeInsets.all(12),
    child: Text(getSurahNameArabic(surah), style: const TextStyle(fontSize: 22)),
  ),
  basmalaBuilder: (surah) => const Text('بِسۡمِ ٱللَّهِ ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ'),
);
```

---

## 5. Upgrading to Color-Coded Tajweed (1-Line Swap)

Want official QCF v4 Tajweed colors with Dark/Sepia/Custom CPAL palettes? Swap your import to [`qcf_quran_tajweed`](https://pub.dev/packages/qcf_quran_tajweed):

```dart
import 'package:qcf_quran_tajweed/qcf_quran_tajweed.dart';
```
