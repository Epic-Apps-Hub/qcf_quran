import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('RichText RTL with nested newline', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: SizedBox(
                width: 200,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Verse 1 ",
                        children: [
                          TextSpan(text: "Glyph"),
                          TextSpan(text: "\n"),
                        ],
                      ),
                      TextSpan(text: "Verse 2"),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    // We can't easily check visual line count in a shell, but we can check if it throws or looks weird.
    // In a real test environment, we'd use goldens or size checks.
    
    final RenderParagraph paragraph = tester.renderObject(find.byType(RichText));
    final double height = paragraph.size.height;
    
    print("Paragraph Height: $height");
    
    // Pump again without newline to compare
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: SizedBox(
                width: 200,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Verse 1 ",
                        children: [
                          TextSpan(text: "Glyph"),
                        ],
                      ),
                      TextSpan(text: "Verse 2"),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    
    final RenderParagraph paragraph2 = tester.renderObject(find.byType(RichText));
    final double height2 = paragraph2.size.height;
    print("Paragraph Height without newline: $height2");
    
    expect(height > height2, isTrue, reason: "Newline should increase height");
  });
}
