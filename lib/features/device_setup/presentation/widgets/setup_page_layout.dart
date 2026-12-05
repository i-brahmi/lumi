import 'package:flutter/material.dart';

class SetupPageLayout extends StatelessWidget {
  const SetupPageLayout({
    super.key,
    required this.appBar,
    required this.body,
    required this.actions,
    this.centerBody = false,
  });

  final PreferredSizeWidget appBar;
  final Widget body;
  final List<Widget> actions;
  final bool centerBody;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: centerBody
                    ? Center(child: SingleChildScrollView(child: body))
                    : SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: body,
                        ),
                      ),
              ),
              const SizedBox(height: 16),
              ...actions,
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
