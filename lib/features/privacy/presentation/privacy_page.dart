import 'package:flutter/material.dart';
import 'package:morpheus/l10n/app_text.dart';

/// 隐私说明只陈述当前代码已经实现的行为，不推测系统或接收方的处理方式。
class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copy = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(copy.privacyPageTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    copy.privacyIntroTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    copy.privacyIntroBody,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Divider(height: 1),
                  _PrivacySection(
                    title: copy.privacyLocalStorageTitle,
                    body: copy.privacyLocalStorageBody,
                  ),
                  _PrivacySection(
                    title: copy.privacyEncryptionTitle,
                    body: copy.privacyEncryptionBody,
                  ),
                  _PrivacySection(
                    title: copy.privacyBackupTitle,
                    body: copy.privacyBackupBody,
                  ),
                  _PrivacySection(
                    title: copy.privacyPermissionsTitle,
                    body: copy.privacyPermissionsBody,
                  ),
                  _PrivacySection(
                    title: copy.privacyExternalDataTitle,
                    body: copy.privacyExternalDataBody,
                  ),
                  _PrivacySection(
                    title: copy.privacyTempExportTitle,
                    body: copy.privacyTempExportBody,
                    last: true,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PrivacySection extends StatelessWidget {
  const _PrivacySection({
    required this.title,
    required this.body,
    this.last = false,
  });

  final String title;
  final String body;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Semantics(
          header: true,
          child: Text(title, style: theme.textTheme.titleMedium),
        ),
        const SizedBox(height: 6),
        Text(
          body,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        if (!last) const Divider(height: 28),
      ],
    );
  }
}
