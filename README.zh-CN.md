# min_lines_text

[![pub package](https://img.shields.io/pub/v/min_lines_text.svg)](https://pub.dev/packages/min_lines_text)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

[English](README.md) | 简体中文

支持 `minLines` 的 `Text` 组件。

Flutter 的 `Text` 有 `maxLines`，却没有 `minLines`。
两张卡片并排，一张标题一行，另一张标题两行，高度就对不齐。
`MinLinesText` 无论文字多短，至少占 N 行的高度，卡片自然就对齐了。

<img src="doc/comparison.png" width="450" alt="两排卡片对比：用 Text 时高度不一致，用 MinLinesText 时对齐">

## 特性

- 可直接替换 `Text`：参数完全一致，只多一个 `minLines`。
- 提供 `MinLinesText.rich`，支持 `InlineSpan` 富文本。
- 跟随 `DefaultTextStyle` 和系统字体大小。
- 预留的空白对屏幕阅读器不可见。
- 除 Flutter 外没有其他依赖。

## 安装

```sh
flutter pub add min_lines_text
```

## 使用

```dart
import 'package:min_lines_text/min_lines_text.dart';

MinLinesText(
  product.title,
  minLines: 2,
  maxLines: 2,
  overflow: TextOverflow.ellipsis,
)
```

富文本：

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

[示例工程](example/lib/main.dart)里有它和普通 `Text` 的并排对比。

## 实现原理

`MinLinesText` 在真实文本的后面放了一个不可见的段落，内容是 `minLines` 个空行。
两者使用相同的文本样式、`StrutStyle`、字体缩放和 `TextHeightBehavior`，哪个更高，组件就取哪个的高度。

整个过程不需要用 `TextPainter` 测量，也不需要 `LayoutBuilder`。

## 注意事项

- 如果设置了 `maxLines`，它必须大于或等于 `minLines`。
- 使用 `MinLinesText.rich` 时，预留行的高度按根 span 的样式计算。
  如果子 span 的字号更大，文本可能会超出预留的高度，但不会被裁剪。
- 某一行如果用到了回退字体（比如中日韩文字或 emoji），可能比空行略高。
  需要每行高度严格一致时，可以传入 `forceStrutHeight: true` 的 `StrutStyle`。

## 背景

早在 2019 年就有开发者向 Flutter 提了这个需求，至今仍未实现：[flutter/flutter#31134](https://github.com/flutter/flutter/issues/31134)。
把文本叠在一个不可见的 N 行文本上，是大家在这个 issue 和其他地方分享过的变通办法。
这个包把它做成了带测试的组件，可以直接用来替换 `Text`。

## 参与贡献

欢迎在 [GitHub](https://github.com/pakhanng/min_lines_text/issues) 上提 issue 或 pull request。

## 许可证

[MIT](LICENSE)
