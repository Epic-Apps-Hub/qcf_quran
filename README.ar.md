<p align="center">
  <img src="https://raw.githubusercontent.com/m4hmoud-atef/qcf_quran/main/assets/branding/banner.jpg" alt="qcf_quran — 604 خطوط QCF لمصحف المدينة بدون إنترنت لـ Flutter" width="100%">
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/m4hmoud-atef/qcf_quran/main/assets/branding/logo.jpg" alt="شعار qcf_quran" width="84" style="border-radius: 18px;">
</p>

<h1 align="center">qcf_quran</h1>

<p align="center">
  <a href="https://github.com/m4hmoud-atef/qcf_quran/blob/main/README.md">English</a> | <strong>العربية</strong> | <a href="doc/AI_PROMPTS.md">برومبتات الذكاء الاصطناعي</a> | <a href="doc/COOKBOOK.md">دليل الوصفات</a> | <a href="llms.txt"><code>llms.txt</code></a>
</p>

**عرض المصحف الشريف بدقة مصحف المدينة المنورة في Flutter باستخدام 604 خطوط QCF v4 مدمجة بالكامل بدون إنترنت.**

> **هل تريد عرض القرآن بأحكام التجويد الملونة؟** جرّب الحزمة الشقيقة الرسمية **[`qcf_quran_tajweed`](https://pub.dev/packages/qcf_quran_tajweed)** — متوافقة 100% مع `qcf_quran` بسطر واحد فقط، مع دعم الوضع الليلي والسيبيا ودليل التجويد بـ 6 لغات!

---

## المميزات الرئيسية

- **دقة مطابقة لمصحف المدينة (604 صفحات)**: خطوط QCF v4 مدمجة بالكامل بدون الحاجة للإنترنت.
- **وضع الملاءمة التلقائية (`autoFit`) القابل للتبديل**: فعّل `autoFit: true` لملاءمة الصفحة تلقائياً على أي هاتف أو تابلت أو سطح مكتب بدون `flutter_screenutil`، أو أبقِ الوضع الافتراضي (`autoFit: false`) للتوافق الكامل مع `sp` و `h`.
- **متحكم التنقل والتظليل (`QcfController`)**: التنقل المباشر بالصفحة أو السورة أو الآية مع تظليل الآية المختارة وتبديل السمة.
- **دعم الوضع الليلي والسيبيا**: يتكيف إطار اسم السورة (`HeaderWidget`) تلقائياً في الوضع الليلي والسيبيا بدون أي إعداد إضافي.
- **دوال بيانات وبحث شاملة**: أسماء السور، الأجزاء، الصفحات، تطبيع النص العربي (`normalise`)، والبحث الفوري (`searchWords`).

---

## التثبيت

```yaml
dependencies:
  qcf_quran: ^0.1.0
```

---

## أمثلة الاستخدام

### 1. عرض المصحف الكامل (604 صفحات من اليمين إلى اليسار)

```dart
import 'package:flutter/material.dart';
import 'package:qcf_quran/qcf_quran.dart';

class MushafPage extends StatelessWidget {
  const MushafPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageviewQuran(
        initialPageNumber: 1,
        autoFit: true, // ملاءمة تلقائية بدون ScreenUtil
        theme: QcfThemeData.fromBrightness(Theme.of(context).brightness),
        onPageChanged: (page) => debugPrint('الصفحة الحالية: $page'),
      ),
    );
  }
}
```

### 2. استخدام `QcfController` للتنقل وتظليل الآيات

```dart
final controller = QcfController(initialPage: 1);

controller.jumpToSurah(18);
controller.jumpToVerse(2, 255, highlight: true);
controller.setTheme(QcfThemeData.dark());
```

### 3. عرض آية واحدة (`QcfVerse`) أو نطاق آيات (`QcfVerses`)

```dart
QcfVerse(surahNumber: 2, verseNumber: 255, theme: QcfThemeData.sepia())

QcfVerses(surahNumber: 18, firstVerse: 1, lastVerse: 10, theme: QcfThemeData.dark())
```

### 4. البحث في القرآن الكريم

```dart
final results = searchWords(normalise('الرَّحْمٰن'));
```

---

## الترخيص والحقوق

> **تنبيه**: الخطوط المرفقة **ليست للاستخدام التجاري** (راجع [FONT_LICENSE.md](FONT_LICENSE.md)).

- **الكود البرمجي**: رخصة MIT — محمود عاطف ([@m4hmoud-atef](https://github.com/m4hmoud-atef)).
- **الخطوط**: مجمع الملك فهد لطباعة المصحف الشريف (KFGQPC).
