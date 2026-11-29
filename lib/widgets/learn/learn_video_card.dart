import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/enprive_theme.dart';
import '../../domain/learn/learn_lesson.dart';
import '../../l10n/app_localizations.dart';
import '../enprive_tactile_button.dart';

/// Opens [url] outside the app. Returns false when nothing could open it.
typedef LearnVideoOpener = Future<bool> Function(Uri url);

/// Default opener: hands the link to the YouTube app or the browser.
Future<bool> openLearnVideoExternally(Uri url) =>
    launchUrl(url, mode: LaunchMode.externalApplication);

/// Optional "Watch this lesson" card for a Learn lesson.
///
/// Privacy first and offline first: the preview image is bundled, there is no
/// embedded player or webview, and nothing touches the network until the
/// reader taps. Renders nothing when the lesson has no published video.
class LearnVideoCard extends StatelessWidget {
  final LearnLessonVideo video;
  final LearnVideoOpener opener;

  const LearnVideoCard({
    super.key,
    required this.video,
    this.opener = openLearnVideoExternally,
  });

  Future<void> _open(BuildContext context, AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final url = Uri.tryParse(video.url ?? '');
    var opened = false;
    if (url != null) {
      try {
        opened = await opener(url);
      } catch (_) {
        opened = false;
      }
    }
    if (!opened) {
      messenger
        ?..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            key: const Key('learn_video_error_snackbar'),
            content: Text(l10n.learnVideoOpenFailed),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!video.isAvailable) return const SizedBox.shrink();

    final l10n =
        AppLocalizations.of(context) ??
        lookupAppLocalizations(const Locale('en'));
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final title = l10n.learnVideoTitle(video.seconds);

    return Semantics(
      container: true,
      button: true,
      label: '$title. ${l10n.learnVideoNote}',
      onTap: () => _open(context, l10n),
      excludeSemantics: true,
      child: Material(
        key: const Key('learn_video_card'),
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EnpriveRadii.card),
          side: isDark
              ? BorderSide.none
              : BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _open(context, l10n),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(
                  video.previewAsset,
                  key: const Key('learn_video_preview'),
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                  errorBuilder: (_, _, _) =>
                      ColoredBox(color: scheme.surfaceContainerHighest),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      key: const Key('learn_video_title'),
                      style: m3e.typography.emphasized.titleMedium.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.learnVideoNote,
                      key: const Key('learn_video_note'),
                      style: m3e.typeScale.bodyMedium.copyWith(
                        color: scheme.onSurfaceVariant,
                        height: 1.38,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ExcludeFocus(
                      child: EnpriveTactileButton(
                        key: const Key('learn_video_watch_btn'),
                        label: l10n.learnVideoButton,
                        variant: EnpriveButtonVariant.tonal,
                        leading: const Icon(LucideIcons.play, size: 18),
                        onPressed: () => _open(context, l10n),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
