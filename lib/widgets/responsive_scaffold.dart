import 'package:flutter/material.dart';
import 'nav_bar.dart';

class ResponsiveScaffold extends StatelessWidget {
  final Widget body;

  const ResponsiveScaffold({required this.body, super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        bool isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1050;

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: isMobile || isTablet,
            backgroundColor: const Color.fromARGB(255, 122, 137, 116),
            actions: (isMobile || isTablet) ? null : buildNavBarActions(context),
          ),
          drawer: (isMobile || isTablet) ? buildDrawer(context) : null,
          body: body,
        );
      },
    );
  }
}
