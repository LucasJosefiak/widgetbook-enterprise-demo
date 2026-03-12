import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'code_snippet.stories.g.dart';

const meta = Meta<CodeSnippet>();

final $Default = _Story(
  name: 'Default',
  args: _Args(code: Arg.fixed(const Text('print("hello")'))),
);
