import 'package:flutter/material.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/whatsapp_fab.dart';
import '../widgets/app_header.dart' show AppDrawer;

class PageScaffold extends StatelessWidget {
  final Widget body;
  const PageScaffold({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      drawer: const AppDrawer(),
      floatingActionButton: const WhatsAppFab(),
      body: SingleChildScrollView(child: Column(children: [body, const AppFooter()])),
    );
  }
}
