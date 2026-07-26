import 'package:flutter/material.dart';

class NoAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  final Size preferredSize;

  const NoAppBar({super.key, this.preferredSize = const Size.fromHeight(0)});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // backgroundColor: Colors.white,
      // surfaceTintColor: Colors.transparent,
      elevation: 0,
    );
  }
}
