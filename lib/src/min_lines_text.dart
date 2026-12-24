import 'package:flutter/widgets.dart';

/// A [Text] that is always at least [minLines] lines tall.
///
/// [Text] has `maxLines` but no `minLines`.
/// When cards in a grid or a row have titles of different lengths, their heights differ and the layout looks ragged.
/// [MinLinesText] reserves the height of [minLines] lines no matter how short the content is, so siblings line up.
///
/// ```dart
/// MinLinesText(
///   product.title,
///   minLines: 2,
///   maxLines: 2,
///   overflow: TextOverflow.ellipsis,
/// )
/// ```
///
/// The reserved height is measured with the same style, strut, text scaler and text height behavior as the real text,
/// so it follows the system font size and the ambient [DefaultTextStyle].
class MinLinesText extends StatelessWidget {
  /// Creates a text widget that is at least [minLines] lines tall.
  const MinLinesText(
    String this.data, {
    super.key,
    required this.minLines,
    this.style,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScaler,
    this.maxLines,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
  })  : textSpan = null,
        assert(minLines >= 1, 'minLines must be at least 1'),
        assert(
          maxLines == null || maxLines >= minLines,
          'maxLines must not be smaller than minLines',
        );

  /// Creates a text widget from an [InlineSpan] that is at least [minLines] lines tall.
  ///
  /// The reserved lines are measured with the style of the root span.
  const MinLinesText.rich(
    InlineSpan this.textSpan, {
    super.key,
    required this.minLines,
    this.style,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScaler,
    this.maxLines,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
  })  : data = null,
        assert(minLines >= 1, 'minLines must be at least 1'),
        assert(
          maxLines == null || maxLines >= minLines,
          'maxLines must not be smaller than minLines',
        );

  /// The text to display, when created with the default constructor.
  final String? data;

  /// The span to display, when created with [MinLinesText.rich].
  final InlineSpan? textSpan;

  /// The minimum number of lines this widget takes up.
  final int minLines;

  /// See [Text.style].
  final TextStyle? style;

  /// See [Text.strutStyle].
  final StrutStyle? strutStyle;

  /// See [Text.textAlign].
  final TextAlign? textAlign;

  /// See [Text.textDirection].
  final TextDirection? textDirection;

  /// See [Text.locale].
  final Locale? locale;

  /// See [Text.softWrap].
  final bool? softWrap;

  /// See [Text.overflow].
  final TextOverflow? overflow;

  /// See [Text.textScaler].
  final TextScaler? textScaler;

  /// See [Text.maxLines].
  final int? maxLines;

  /// See [Text.semanticsLabel].
  final String? semanticsLabel;

  /// See [Text.textWidthBasis].
  final TextWidthBasis? textWidthBasis;

  /// See [Text.textHeightBehavior].
  final TextHeightBehavior? textHeightBehavior;

  /// See [Text.selectionColor].
  final Color? selectionColor;

  @override
  Widget build(BuildContext context) {
    final span = textSpan;
    final text = span == null
        ? Text(
            data!,
            style: style,
            strutStyle: strutStyle,
            textAlign: textAlign,
            textDirection: textDirection,
            locale: locale,
            softWrap: softWrap,
            overflow: overflow,
            textScaler: textScaler,
            maxLines: maxLines,
            semanticsLabel: semanticsLabel,
            textWidthBasis: textWidthBasis,
            textHeightBehavior: textHeightBehavior,
            selectionColor: selectionColor,
          )
        : Text.rich(
            span,
            style: style,
            strutStyle: strutStyle,
            textAlign: textAlign,
            textDirection: textDirection,
            locale: locale,
            softWrap: softWrap,
            overflow: overflow,
            textScaler: textScaler,
            maxLines: maxLines,
            semanticsLabel: semanticsLabel,
            textWidthBasis: textWidthBasis,
            textHeightBehavior: textHeightBehavior,
            selectionColor: selectionColor,
          );
    if (minLines == 1) return text;

    // An invisible paragraph made only of line breaks.
    // It has no glyphs to paint, but it is exactly `minLines` lines tall in the same style as the real text.
    final placeholder = ExcludeSemantics(
      child: Text.rich(
        TextSpan(text: '\n' * (minLines - 1), style: span?.style),
        style: style,
        strutStyle: strutStyle,
        textDirection: textDirection,
        locale: locale,
        textScaler: textScaler,
        maxLines: minLines,
        textHeightBehavior: textHeightBehavior,
      ),
    );

    // `passthrough` hands the parent's constraints to the real text unchanged,
    // so width and `textAlign` behave exactly as they do for a plain `Text`.
    return Stack(
      fit: StackFit.passthrough,
      alignment: AlignmentDirectional.topStart,
      clipBehavior: Clip.none,
      children: [placeholder, text],
    );
  }
}
