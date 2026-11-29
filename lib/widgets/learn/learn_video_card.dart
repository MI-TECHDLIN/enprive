import 'package:flutter/material.dart';

import '../../domain/learn/learn_lesson.dart';
import '../../l10n/app_localizations.dart';
import 'learn_resource_card.dart';

/// Opens [url] outside the app. Returns false when nothing could open it.
typedef LearnVideoOpener = LearnResourceOpener;

/// Default opener: hands the link to the YouTube app or the browser.
Future<bool> openLearnVideoExternally(Uri url) =>
    openLearnResourceExternally(url);

/// Optional "Watch this lesson" card for a Learn lesson, built on Enprive's
/// shared [LearnResourceCard] M3E family.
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

  @override
  Widget build(BuildContext context) {
    if (!video.isAvailable) return const SizedBox.shrink();

    final l10n =
        AppLocalizations.of(context) ??
        lookupAppLocalizations(const Locale('en'));
    final title = l10n.learnVideoTitle(video.seconds);

    return LearnResourceCard(
      kind: LearnResourceKind.video,
      url: video.url,
      coverAsset: video.previewAsset,
      kindLabel: l10n.learnResourceTypeVideo,
      metaLabel: l10n.learnVideoDurationShort(video.seconds),
      title: title,
      note: l10n.learnVideoNote,
      buttonLabel: l10n.learnVideoButton,
      failureMessage: l10n.learnVideoOpenFailed,
      semanticLabel: '$title. ${l10n.learnVideoNote}',
      opener: opener,
      cardKey: const Key('learn_video_card'),
      previewKey: const Key('learn_video_preview'),
      kindChipKey: const Key('learn_video_kind_chip'),
      metaChipKey: const Key('learn_video_duration_chip'),
      playBadgeKey: const Key('learn_video_play_badge'),
      titleKey: const Key('learn_video_title'),
      noteKey: const Key('learn_video_note'),
      buttonKey: const Key('learn_video_watch_btn'),
      errorSnackBarKey: const Key('learn_video_error_snackbar'),
    );
  }
}
