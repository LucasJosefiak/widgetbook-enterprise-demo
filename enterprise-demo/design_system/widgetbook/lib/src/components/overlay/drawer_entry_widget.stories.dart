import 'dart:async';
import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'drawer_entry_widget.stories.g.dart';

const meta = Meta<DrawerEntryWidget>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    builder: Arg.fixed((context, p1, p2, p3, p4) => Text('\$p1')),
    backdrop: Arg.fixed(const SizedBox.shrink()),
    backdropBuilder: Arg.fixed(
      (context, p1, p2, p3) =>
          const ColoredBox(color: Color(0x80000000), child: SizedBox.expand()),
    ),
    barrierBuilder: Arg.fixed((context, p1, p2, p3) => null),
    completer: Arg.fixed(Completer<String>()),
  ),
);
