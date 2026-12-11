import 'package:flutter/material.dart';
import 'package:space_launches/common/layout/breakpoints.dart';
import 'package:space_launches/features/launch/presentation/view/launch_list_screen.dart';

class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({super.key, required this.isRoot, required this.child});

  final bool isRoot;
  final Widget child;

  static const double _listWidth = 420;

  static final GlobalKey<ScaffoldMessengerState> _listMessengerKey =
      GlobalKey<ScaffoldMessengerState>();
  static final GlobalKey<ScaffoldMessengerState> _childMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  Widget _pane({
    required GlobalKey<ScaffoldMessengerState> messengerKey,
    required bool visible,
    required Widget child,
  }) => ScaffoldMessenger(
    key: messengerKey,
    child: ExcludeFocus(
      excluding: !visible,
      child: ExcludeSemantics(
        excluding: !visible,
        child: Offstage(offstage: !visible, child: child),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final expanded = Breakpoints.isExpanded(context);
    final showList = expanded || isRoot;
    final showChild = expanded || !isRoot;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: expanded ? _listWidth : double.infinity,
              child: _pane(
                messengerKey: _listMessengerKey,
                visible: showList,
                child: const LaunchListScreen(),
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          bottom: 0,
          left: expanded ? _listWidth + 1 : 0,
          right: 0,
          child: _pane(
            messengerKey: _childMessengerKey,
            visible: showChild,
            child: child,
          ),
        ),
        if (expanded)
          Positioned(
            top: 0,
            bottom: 0,
            left: _listWidth,
            width: 1,
            child: const VerticalDivider(width: 1),
          ),
      ],
    );
  }
}
