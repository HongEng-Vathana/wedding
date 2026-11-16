import 'package:flutter/material.dart';
import 'package:wedding/core/responsive/responsive.dart';
import 'package:wedding/core/theme/app_palette.dart';
import 'package:wedding/core/theme/app_text_styles.dart';
import 'package:wedding/features/settings/presentation/widgets/theme_mode_selector.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.c;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ResponsiveCenter(
          child: ListView(
            padding: EdgeInsets.all(context.pagePadding),
            children: [
              Text('Appearance', style: context.text.titleMedium),
              const SizedBox(height: 4),
              Text('Choose how the app looks',
                  style: context.text.bodyMedium
                      ?.copyWith(color: p.textSecondary)),
              const SizedBox(height: 16),
              const ThemeModeSelector(),
            ],
          ),
        ),
      ),
    );
  }
}
