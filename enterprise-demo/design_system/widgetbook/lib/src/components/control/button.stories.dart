import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

part 'button.stories.g.dart';

const meta = Meta<Button>();

final $Primary = _Story(
  name: 'Primary',
  args: _Args(
    child: Arg.fixed(const Text('Button')),
    style: SingleArg<AbstractButtonStyle>(
      ButtonVariance.primary,
      values: [
        ButtonVariance.primary,
        ButtonVariance.secondary,
        ButtonVariance.outline,
        ButtonVariance.ghost,
        ButtonVariance.link,
        ButtonVariance.destructive,
      ],
      labelBuilder: (value) => switch (value) {
        ButtonVariance.primary => 'Primary',
        ButtonVariance.secondary => 'Secondary',
        ButtonVariance.outline => 'Outline',
        ButtonVariance.ghost => 'Ghost',
        ButtonVariance.link => 'Link',
        ButtonVariance.destructive => 'Destructive',
        _ => value.toString(),
      },
    ),
    enabled: BoolArg(true),
    leadingGap: Arg.fixed(null),
    trailingGap: Arg.fixed(null),
    disableTransition: Arg.fixed(false),
    disableHoverEffect: Arg.fixed(false),
    enableFeedback: Arg.fixed(null),
    disableFocusOutline: Arg.fixed(false),
  ),
  builder: (context, args) => Button(
    style: args.style,
    enabled: args.enabled == true ? null : false,
    onPressed: () {},
    child: const Text('Button'),
  ),
);

final $WithIcon = _Story(
  name: 'With Icon',
  args: _Args.fixed(
    child: const Text('Continue'),
    style: ButtonVariance.primary,
  ),
  builder: (context, args) => Button(
    style: args.style,
    onPressed: () {},
    leading: const Icon(RadixIcons.arrowRight),
    child: const Text('Continue'),
  ),
);

final $Destructive = _Story(
  name: 'Destructive',
  args: _Args.fixed(
    child: const Text('Delete'),
    style: ButtonVariance.destructive,
  ),
  builder: (context, args) => Button(
    style: args.style,
    onPressed: () {},
    leading: const Icon(RadixIcons.trash),
    child: const Text('Delete'),
  ),
);
