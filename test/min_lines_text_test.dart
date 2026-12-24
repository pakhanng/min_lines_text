import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:min_lines_text/min_lines_text.dart';

const _style = TextStyle(fontSize: 20, height: 1.5);

Widget _host(Widget child, {double width = 200, TextScaler? textScaler}) {
  return MediaQuery(
    data: MediaQueryData(textScaler: textScaler ?? TextScaler.noScaling),
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: width,
          child: DefaultTextStyle(style: _style, child: child),
        ),
      ),
    ),
  );
}

/// Height of a plain [Text] that has exactly [lines] lines, laid out in the same host.
Future<double> _referenceHeight(
  WidgetTester tester,
  int lines, {
  TextStyle? style,
  TextScaler? textScaler,
}) async {
  await tester.pumpWidget(
    _host(
      Text(List.filled(lines, 'a').join('\n'), style: style),
      textScaler: textScaler,
    ),
  );
  return tester.getSize(find.byType(Text)).height;
}

void main() {
  testWidgets('short text is as tall as minLines lines', (tester) async {
    final twoLines = await _referenceHeight(tester, 2);

    await tester.pumpWidget(_host(const MinLinesText('a', minLines: 2)));

    expect(tester.getSize(find.byType(MinLinesText)).height, twoLines);
  });

  testWidgets('long text keeps its natural height', (tester) async {
    final threeLines = await _referenceHeight(tester, 3);

    await tester.pumpWidget(_host(const MinLinesText('a\nb\nc', minLines: 2)));

    expect(tester.getSize(find.byType(MinLinesText)).height, threeLines);
  });

  testWidgets('maxLines still caps the height', (tester) async {
    final twoLines = await _referenceHeight(tester, 2);

    await tester.pumpWidget(
      _host(const MinLinesText('a\nb\nc\nd', minLines: 2, maxLines: 2)),
    );

    expect(tester.getSize(find.byType(MinLinesText)).height, twoLines);
  });

  testWidgets('minLines of 1 builds a plain Text', (tester) async {
    await tester.pumpWidget(_host(const MinLinesText('a', minLines: 1)));

    expect(find.byType(Stack), findsNothing);
    expect(find.byType(Text), findsOneWidget);
  });

  testWidgets('follows an explicit style', (tester) async {
    const big = TextStyle(fontSize: 40, height: 2);
    final twoLines = await _referenceHeight(tester, 2, style: big);

    await tester.pumpWidget(
      _host(const MinLinesText('a', minLines: 2, style: big)),
    );

    expect(tester.getSize(find.byType(MinLinesText)).height, twoLines);
  });

  testWidgets('follows the ambient text scaler', (tester) async {
    const scaler = TextScaler.linear(2);
    final unscaled = await _referenceHeight(tester, 2);
    final scaled = await _referenceHeight(tester, 2, textScaler: scaler);
    expect(scaled, greaterThan(unscaled));

    await tester.pumpWidget(
      _host(const MinLinesText('a', minLines: 2), textScaler: scaler),
    );

    expect(tester.getSize(find.byType(MinLinesText)).height, scaled);
  });

  testWidgets('rich text reserves lines in the root span style', (
    tester,
  ) async {
    const big = TextStyle(fontSize: 40, height: 2);
    final twoLines = await _referenceHeight(tester, 2, style: big);

    await tester.pumpWidget(
      _host(
        const MinLinesText.rich(TextSpan(text: 'a', style: big), minLines: 2),
      ),
    );

    expect(tester.getSize(find.byType(MinLinesText)).height, twoLines);
  });

  testWidgets('textAlign works across the full width', (tester) async {
    await tester.pumpWidget(
      _host(
        const MinLinesText('a', minLines: 2, textAlign: TextAlign.center),
        width: 200,
      ),
    );

    expect(tester.getSize(find.byType(MinLinesText)).width, 200);
    expect(tester.getSize(find.text('a')).width, 200);
  });

  testWidgets('placeholder is hidden from semantics', (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(_host(const MinLinesText('hello', minLines: 3)));

    expect(find.bySemanticsLabel('hello'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^\n+$')), findsNothing);
    handle.dispose();
  });

  test('asserts on invalid line counts', () {
    expect(() => MinLinesText('a', minLines: 0), throwsAssertionError);
    expect(
      () => MinLinesText('a', minLines: 3, maxLines: 2),
      throwsAssertionError,
    );
  });
}
