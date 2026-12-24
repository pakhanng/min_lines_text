# min_lines_text

[![pub package](https://img.shields.io/pub/v/min_lines_text.svg)](https://pub.dev/packages/min_lines_text)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

English | [简体中文](README.zh-CN.md)

A `Text` widget with `minLines`.

Flutter's `Text` has `maxLines` but no `minLines`.
Put two cards side by side, give one a one-line title and the other a two-line title, and their heights no longer match.
`MinLinesText` always takes up at least N lines, however short the text is, so the cards line up.

<img src="doc/comparison.png" width="450" alt="Two rows of cards: with Text the heights differ, with MinLinesText they line up">

## Features

- Drop-in replacement for `Text`: same parameters, plus `minLines`.
- `MinLinesText.rich` for `InlineSpan` content.
- Follows `DefaultTextStyle` and the system font size.
- The reserved space is invisible to screen readers.
- No dependencies other than Flutter.

## Installation

```sh
flutter pub add min_lines_text
```

## Usage

```dart
import 'package:min_lines_text/min_lines_text.dart';

MinLinesText(
  product.title,
  minLines: 2,
  maxLines: 2,
  overflow: TextOverflow.ellipsis,
)
```

Rich text:

```dart
MinLinesText.rich(
  TextSpan(
    text: 'From ',
    children: [
      TextSpan(text: r'$25', style: TextStyle(fontWeight: FontWeight.bold)),
    ],
  ),
  minLines: 2,
)
```

See the [example](example/lib/main.dart) app for a side-by-side comparison with a plain `Text`.

## How it works

`MinLinesText` lays out an invisible paragraph of `minLines` empty lines behind the real text.
Both use the same style, strut, text scaler and text height behavior, and the taller one sets the height.

There is no `TextPainter` measuring and no `LayoutBuilder`.

## Good to know

- `maxLines`, when set, must be greater than or equal to `minLines`.
- With `MinLinesText.rich`, the reserved lines use the root span's style.
  If a child span has a larger font, the text can grow taller than the reserved height. It is never clipped.
- A line that falls back to another font, such as CJK or emoji, can be slightly taller than an empty line.
  Pass a `StrutStyle` with `forceStrutHeight: true` if every line must have exactly the same height.

## Background

Developers have been asking Flutter for this since 2019, and the request is still open: [flutter/flutter#31134](https://github.com/flutter/flutter/issues/31134).
Stacking the text on top of an invisible N-line text is a workaround that people have shared in that issue and elsewhere.
This package turns it into a tested widget you can use in place of `Text`.

## Contributing

Bug reports and pull requests are welcome on [GitHub](https://github.com/pakhanng/min_lines_text/issues).

## License

[MIT](LICENSE)
