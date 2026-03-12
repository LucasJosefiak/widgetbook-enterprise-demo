import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'chat_bubble.stories.g.dart';

const meta = Meta<ChatBubble>();

final $Sent = _Story(
  name: 'Sent',
  args: _Args(
    child: Arg.fixed(
      const Text(
        'Did you remember what time you took the call with Mrs. Smith?',
      ),
    ),
    color: Arg.fixed(Colors.blue),
    alignment: Arg.fixed(AxisAlignmentDirectional.end),
    type: Arg.fixed(
      ChatBubbleType.tail.copyWith(position: () => AxisDirectional.end),
    ),
  ),
);

final $Received = _Story(
  name: 'Received',
  args: _Args(
    child: Arg.fixed(const Text('Around 6 or 7?')),
    color: Arg.fixed(Colors.gray),
    alignment: Arg.fixed(AxisAlignmentDirectional.start),
    type: Arg.fixed(
      ChatBubbleType.tail.copyWith(
        position: () => AxisDirectional.start,
        tailAlignment: () => AxisAlignmentDirectional.end,
      ),
    ),
  ),
);

final $Plain = _Story(
  name: 'Plain',
  args: _Args(
    child: Arg.fixed(const Text('Hello World')),
    type: Arg.fixed(ChatBubbleType.plain),
  ),
);
