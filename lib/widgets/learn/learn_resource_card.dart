import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/enprive_theme.dart';
import '../../domain/learn/learn_lesson.dart';
import '../../l10n/app_localizations.dart';
import '../enprive_tactile_button.dart';
import '../m3e/enprive_material_card_surface.dart';
import 'learn_video_card.dart';

/// Opens [url] outside the app. Returns false when nothing could open it.
typedef LearnResourceOpener = Future<bool> Function(Uri url);

/// Default opener: hands the link to the YouTube/Medium app or the browser.
Future<bool> openLearnResourceExternally(Uri url) =>
    launchUrl(url, mode: LaunchMode.externalApplication);

/// Designed resource card variants belonging to Enprive's shared Learn card
/// family.
enum LearnResourceKind { video, article }

/// Shared Material 3 Expressive card for optional external Learn resources
/// (short YouTube videos and plain-language Medium articles).
///
/// Privacy first and offline first:
/// - Cover/preview artwork is bundled locally in assets.
/// - No embedded webview, player, or background fetch is ever created.
/// - Nothing leaves the phone until the user explicitly taps the card or CTA.
/// - Exposes a single merged TalkBack button node so screen readers announce
///   the card once, with a 48dp+ tactile CTA and full M3E keyboard focus ring.
class LearnResourceCard extends StatelessWidget {
  final LearnResourceKind kind;
  final String? url;
  final String coverAsset;
  final String kindLabel;
  final String metaLabel;
  final String title;
  final String? summary;
  final String note;
  final String buttonLabel;
  final String failureMessage;
  final String semanticLabel;
  final LearnResourceOpener opener;
  final Key? cardKey;
  final Key? previewKey;
  final Key? kindChipKey;
  final Key? metaChipKey;
  final Key? playBadgeKey;
  final Key? titleKey;
  final Key? summaryKey;
  final Key? noteKey;
  final Key? buttonKey;
  final Key? errorSnackBarKey;

  const LearnResourceCard({
    super.key,
    required this.kind,
    required this.url,
    required this.coverAsset,
    required this.kindLabel,
    required this.metaLabel,
    required this.title,
    this.summary,
    required this.note,
    required this.buttonLabel,
    required this.failureMessage,
    required this.semanticLabel,
    this.opener = openLearnResourceExternally,
    this.cardKey,
    this.previewKey,
    this.kindChipKey,
    this.metaChipKey,
    this.playBadgeKey,
    this.titleKey,
    this.summaryKey,
    this.noteKey,
    this.buttonKey,
    this.errorSnackBarKey,
  });

  bool get _isAvailable => url != null && url!.isNotEmpty;

  Future<void> _open(BuildContext context) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final parsed = Uri.tryParse(url ?? '');
    var opened = false;
    if (parsed != null) {
      try {
        opened = await opener(parsed);
      } catch (_) {
        opened = false;
      }
    }
    if (!opened) {
      messenger
        ?..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            key: errorSnackBarKey,
            content: Text(failureMessage),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAvailable) return const SizedBox.shrink();

    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isVideo = kind == LearnResourceKind.video;

    final Color kindBg = isVideo
        ? scheme.primaryContainer
        : scheme.tertiaryContainer;
    final Color kindFg = isVideo
        ? scheme.onPrimaryContainer
        : scheme.onTertiaryContainer;
    final IconData kindIcon = isVideo ? LucideIcons.play : LucideIcons.bookOpen;
    final IconData actionIcon = isVideo
        ? LucideIcons.play
        : LucideIcons.bookOpen;

    return Semantics(
      container: true,
      button: true,
      label: semanticLabel,
      onTap: () => _open(context),
      excludeSemantics: true,
      child: EnpriveMaterialCardSurface(
        key: cardKey,
        variant: EnpriveCardVariant.outlined,
        borderRadius: BorderRadius.circular(EnpriveRadii.card),
        padding: EdgeInsets.zero,
        onPressed: () => _open(context),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    coverAsset,
                    key: previewKey,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                    errorBuilder: (_, _, _) =>
                        ColoredBox(color: scheme.surfaceContainerHighest),
                  ),
                  if (isVideo) ...[
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.08),
                      ),
                    ),
                    Center(
                      child: Container(
                        key: playBadgeKey,
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: scheme.surface.withValues(alpha: 0.92),
                            width: 2.5,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            LucideIcons.play,
                            size: 22,
                            color: scheme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Divider(
              height: 1,
              thickness: 1,
              color: scheme.outlineVariant.withValues(
                alpha: isDark ? 0.35 : 0.75,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _ResourceMetaPill(
                        key: kindChipKey,
                        icon: kindIcon,
                        label: kindLabel,
                        backgroundColor: kindBg,
                        foregroundColor: kindFg,
                      ),
                      _ResourceMetaPill(
                        key: metaChipKey,
                        icon: LucideIcons.clock,
                        label: metaLabel,
                        backgroundColor: scheme.surfaceContainerHigh,
                        foregroundColor: scheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    key: titleKey,
                    style: m3e.typography.emphasized.titleMedium.copyWith(
                      color: scheme.onSurface,
                      height: 1.3,
                    ),
                  ),
                  if (summary != null && summary!.trim().isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      summary!,
                      key: summaryKey,
                      style: m3e.typeScale.bodyMedium.copyWith(
                        color: scheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          LucideIcons.externalLink,
                          size: 14,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          note,
                          key: noteKey,
                          style: m3e.typeScale.bodySmall.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.38,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ExcludeFocus(
                    child: EnpriveTactileButton(
                      key: buttonKey,
                      label: buttonLabel,
                      variant: EnpriveButtonVariant.tonal,
                      leading: Icon(actionIcon, size: 18),
                      onPressed: () => _open(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResourceMetaPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;

  const _ResourceMetaPill({
    super.key,
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(EnpriveRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: foregroundColor),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              style: m3e.typography.emphasized.labelSmall.copyWith(
                color: foregroundColor,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Optional Medium article card sharing the [LearnResourceCard] M3E family.
///
/// Renders nothing when [article.isAvailable] is false.
class LearnArticleCard extends StatelessWidget {
  final LearnLessonArticle article;
  final LearnResourceOpener opener;
  final Key cardKey;
  final Key previewKey;
  final Key kindChipKey;
  final Key metaChipKey;
  final Key titleKey;
  final Key summaryKey;
  final Key noteKey;
  final Key buttonKey;
  final Key errorSnackBarKey;

  const LearnArticleCard({
    super.key,
    required this.article,
    this.opener = openLearnResourceExternally,
    this.cardKey = const Key('learn_article_card'),
    this.previewKey = const Key('learn_article_preview'),
    this.kindChipKey = const Key('learn_article_kind_chip'),
    this.metaChipKey = const Key('learn_article_read_time_chip'),
    this.titleKey = const Key('learn_article_title'),
    this.summaryKey = const Key('learn_article_summary'),
    this.noteKey = const Key('learn_article_note'),
    this.buttonKey = const Key('learn_article_read_btn'),
    this.errorSnackBarKey = const Key('learn_article_error_snackbar'),
  });

  @override
  Widget build(BuildContext context) {
    if (!article.isAvailable) return const SizedBox.shrink();

    final l10n =
        AppLocalizations.of(context) ??
        lookupAppLocalizations(const Locale('en'));
    final kindLabel = l10n.learnResourceTypeArticle;
    final readTime = l10n.learnArticleReadTime(article.readMinutes);
    final summaryTrimmed = article.summary.trim();
    final semanticParts = <String>[
      '$kindLabel, $readTime.',
      '${article.title}.',
      if (summaryTrimmed.isNotEmpty) summaryTrimmed,
      l10n.learnArticleNote,
    ];

    return LearnResourceCard(
      kind: LearnResourceKind.article,
      url: article.url,
      coverAsset: article.coverAsset,
      kindLabel: kindLabel,
      metaLabel: readTime,
      title: article.title,
      summary: article.summary,
      note: l10n.learnArticleNote,
      buttonLabel: l10n.learnArticleButton,
      failureMessage: l10n.learnArticleOpenFailed,
      semanticLabel: semanticParts.join(' '),
      opener: opener,
      cardKey: cardKey,
      previewKey: previewKey,
      kindChipKey: kindChipKey,
      metaChipKey: metaChipKey,
      titleKey: titleKey,
      summaryKey: summaryKey,
      noteKey: noteKey,
      buttonKey: buttonKey,
      errorSnackBarKey: errorSnackBarKey,
    );
  }
}

/// Tidy "Watch and read" section grouping a lesson's optional companion video
/// and Medium article cards. Renders nothing when neither is available.
class LearnWatchAndReadSection extends StatelessWidget {
  final LearnLessonVideo? video;
  final LearnLessonArticle? article;
  final LearnResourceOpener videoOpener;
  final LearnResourceOpener articleOpener;

  const LearnWatchAndReadSection({
    super.key,
    required this.video,
    required this.article,
    this.videoOpener = openLearnResourceExternally,
    this.articleOpener = openLearnResourceExternally,
  });

  @override
  Widget build(BuildContext context) {
    final hasVideo = video?.isAvailable ?? false;
    final hasArticle = article?.isAvailable ?? false;
    if (!hasVideo && !hasArticle) return const SizedBox.shrink();

    final l10n =
        AppLocalizations.of(context) ??
        lookupAppLocalizations(const Locale('en'));
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;

    final videoCard = hasVideo
        ? LearnVideoCard(video: video!, opener: videoOpener)
        : null;

    final articleCard = hasArticle
        ? LearnArticleCard(article: article!, opener: articleOpener)
        : null;

    return Column(
      key: const Key('learn_watch_and_read_section'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.learnSectionWatchAndRead,
            key: const Key('learn_watch_and_read_heading'),
            style: m3e.typography.emphasized.titleMedium.copyWith(
              color: scheme.onSurface,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.learnSectionWatchAndReadSubtitle,
          style: m3e.typeScale.bodySmall.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.38,
          ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(1.0);
            final sideBySide =
                videoCard != null &&
                articleCard != null &&
                constraints.maxWidth >= 600 &&
                textScale <= 1.25;
            if (sideBySide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: videoCard),
                  const SizedBox(width: 14),
                  Expanded(child: articleCard),
                ],
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ?videoCard,
                if (videoCard != null && articleCard != null)
                  const SizedBox(height: 14),
                ?articleCard,
              ],
            );
          },
        ),
      ],
    );
  }
}
