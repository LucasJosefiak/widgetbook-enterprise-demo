import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'chat_group.stories.g.dart';

const meta = Meta<ChatGroup>();

final $Sent = _Story(
  name: 'Sent Messages',
  args: _Args(
    children: Arg.fixed(const [
      ChatBubble(
        child: Text(
          'Did you remember what time you took the call with Mrs. Smith?',
        ),
      ),
      ChatBubble(child: Text('Reply ASAP')),
    ]),
    color: Arg.fixed(Colors.blue),
    alignment: Arg.fixed(AxisAlignmentDirectional.end),
    type: Arg.fixed(
      ChatBubbleType.tail.copyWith(position: () => AxisDirectional.end),
    ),
  ),
);

final $Received = _Story(
  name: 'Received Messages',
  args: _Args(
    children: Arg.fixed(const [
      ChatBubble(child: Text('Around 6 or 7?')),
      ChatBubble(child: Text('New phone who dis?')),
    ]),
    color: Arg.fixed(Colors.gray),
    alignment: Arg.fixed(AxisAlignmentDirectional.start),
    avatarPrefix: Arg.fixed(const Avatar(initials: 'JO')),
    type: Arg.fixed(
      ChatBubbleType.tail.copyWith(
        position: () => AxisDirectional.start,
        tailAlignment: () => AxisAlignmentDirectional.end,
      ),
    ),
  ),
);

final $ReceivedLong = _Story(
  name: 'Received Long Thread',
  args: _Args(
    children: Arg.fixed(const [
      ChatBubble(child: Text('?')),
      ChatBubble(child: Text('Seriously who is this')),
      ChatBubble(child: Text('gonna have to block you')),
    ]),
    color: Arg.fixed(Colors.gray),
    alignment: Arg.fixed(AxisAlignmentDirectional.start),
    avatarPrefix: Arg.fixed(const Avatar(initials: 'JO')),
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
    children: Arg.fixed(const [
      ChatBubble(child: Text('Welcome to the chat!')),
      ChatBubble(child: Text('Please be respectful to others.')),
    ]),
    type: Arg.fixed(ChatBubbleType.plain),
  ),
);
