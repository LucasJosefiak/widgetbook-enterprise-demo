import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'modal_backdrop.stories.g.dart';

const meta = Meta<ModalBackdrop>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Center(child: Text('Modal Backdrop')))),
);
