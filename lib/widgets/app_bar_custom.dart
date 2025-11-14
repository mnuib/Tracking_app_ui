import 'package:flutter/material.dart';

PreferredSizeWidget commonAppBar(String title, {List<Widget>? actions}) {
  return AppBar(
    title: Text(title),
    centerTitle: true,
    actions: actions,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
    ),
  );
}
