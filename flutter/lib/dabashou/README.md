# flutter/lib/dabashou

搭把手自己的界面代码。上游的页面在 `flutter/lib/desktop/` 和 `flutter/lib/common/`，这里的代码逐步替换它们。

## 约定

- 新写的界面代码都放在这个目录下，不直接修改上游的页面文件。需要切换入口时，只在上游文件里加一行调用。
- 颜色、字号、间距、圆角、动效时长一律取自 `design/`，不在组件里写具体数值。
- 状态和与 Rust 的交互继续使用 `flutter/lib/models/`，不在这里重复实现。
- 界面文案用 `translate()`，新增的键加到 `src/lang/` 下的语言文件里。
- 测试放在 `flutter/test/`，文件名以 `dabashou_` 开头。

## 目录

```
design/
  tokens.dart   间距、圆角、字号、动效时长、文字样式
  colors.dart   语义颜色，深浅两套，通过 context.dbsColors 读取
  design.dart   统一导出
```

## 使用

```dart
import 'package:flutter_hbb/dabashou/design/design.dart';

Container(
  padding: const EdgeInsets.all(DbsSpace.lg),
  decoration: BoxDecoration(
    color: context.dbsColors.surface,
    border: Border.all(color: context.dbsColors.border),
    borderRadius: BorderRadius.circular(DbsRadius.md),
  ),
  child: Text(
    translate('Connect'),
    style: DbsText.body.copyWith(color: context.dbsColors.textPrimary),
  ),
);
```

## 待定

强调色 `accent` 目前是占位的靛蓝色，品牌色确定后替换 `colors.dart` 里的两个值即可。
