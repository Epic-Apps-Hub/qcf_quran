// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qcf_quran/qcf_quran.dart';

class QuranHomePage extends StatefulWidget {
  final int? initialPageNumber;
  const QuranHomePage({super.key, this.initialPageNumber});

  @override
  State<QuranHomePage> createState() => _QuranHomePageState();
}

class _QuranHomePageState extends State<QuranHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageviewQuran(
        initialPageNumber: widget.initialPageNumber ?? 5,
        theme: const QcfThemeData(),
        h: .9.h,
        textColor: Colors.black,
        onLongPress: (surah, verse) {
          debugPrint('Long Pressed on verse $surah:$verse');
        },
        onLongPressUp: (surah, verse) {
          debugPrint('Long Press Up on verse $surah:$verse');
        },
        onLongPressCancel: (surah, verse) {
          debugPrint('Long Press Cancel on verse $surah:$verse');
        },
        onLongPressDown: (surah, verse, details) {
          debugPrint(
            'Long Press Down on verse $surah:$verse @ ${details.globalPosition}',
          );
        },
      ),
    );
  }
}
