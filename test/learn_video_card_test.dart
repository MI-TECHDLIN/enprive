import 'dart:io';

import 'package:enprive/core/theme/enprive_m3e_theme.dart';
import 'package:enprive/domain/learn/learn_lesson.dart';
import 'package:enprive/l10n/app_localizations.dart';
import 'package:enprive/screens/learn_lesson_screen.dart';
import 'package:enprive/services/platform/hybrid_ai_bridge.dart';
import 'package:enprive/widgets/learn/learn_video_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as modern;

const _testUrl = 'https://example.invalid/watch';

Widget _wrap(
  Widget home, {
  ThemeMode mode = ThemeMode.light,
  double textScale = 1.0,
  Locale locale = const Locale('en'),
}) {
  return modern.MaterialApp(
    theme: EnpriveM3ETheme.lightThemeData.toThemeData(),
    darkTheme: EnpriveM3ETheme.darkThemeData.toThemeData(),
    themeMode: mode == ThemeMode.dark
        ? modern.ThemeMode.dark
        : modern.ThemeMode.light,
    localizationsDelegates: EnpriveM3ETheme.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: locale,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(textScale),
        disableAnimations: true,
      ),
      child: EnpriveM3EBridgeScope(
        themeMode: mode,
        child: child ?? const SizedBox.shrink(),
      ),
    ),
    home: Scaffold(body: SingleChildScrollView(child: home)),
  );
}

const _video = LearnLessonVideo(
  url: _testUrl,
  previewAsset: 'assets/images/learn_video/lesson_video_l1.jpg',
  seconds: 75,
);

LearnLesson _withVideo(LearnLesson lesson, LearnLessonVideo? video) {
  return LearnLesson(
    id: lesson.id,
    category: lesson.category,
    folderTitle: lesson.folderTitle,
    title: lesson.title,
    subtitle: lesson.subtitle,
    intro: lesson.intro,
    steps: lesson.steps,
    icon: lesson.icon,
    headerPose: lesson.headerPose,
    diagramBuilder: lesson.diagramBuilder,
    quickCheck: lesson.quickCheck,
    video: video,
  );
}

void main() {
  final l10nEn = lookupAppLocalizations(const Locale('en'));

  group('Learn lesson video data', () {
    test('ships the real link for every lesson video', () {
      final lessons = {
        for (final lesson in buildLearnLessons(l10nEn)) lesson.id: lesson,
      };
      final expected = {
        LearnLessonIds.privacyPolicy: 'https://youtu.be/IRBUYB0n4-w',
        LearnLessonIds.androidPermissions:
            'https://www.youtube.com/watch?v=M_fX4B4PPks',
        LearnLessonIds.thirdParties: 'https://youtu.be/yl2288TkOLE',
        LearnLessonIds.evidence: 'https://www.youtube.com/watch?v=bisugChbCbM',
      };
      for (final entry in expected.entries) {
        final video = lessons[entry.key]!.video!;
        expect(video.url, entry.value, reason: entry.key);
        expect(video.isAvailable, isTrue, reason: entry.key);
      }
    });

    test(
      'maps L1 to L4 to the matching lessons with small bundled previews',
      () {
        expect(learnLessonVideos.keys, [
          LearnLessonIds.privacyPolicy,
          LearnLessonIds.androidPermissions,
          LearnLessonIds.thirdParties,
          LearnLessonIds.evidence,
        ]);
        for (final video in learnLessonVideos.values) {
          final file = File(video.previewAsset);
          expect(file.existsSync(), isTrue, reason: video.previewAsset);
          expect(file.lengthSync(), lessThan(150 * 1024));
        }
      },
    );

    test('isAvailable needs a non-empty URL', () {
      expect(
        const LearnLessonVideo(
          url: null,
          previewAsset: 'a',
          seconds: 1,
        ).isAvailable,
        isFalse,
      );
      expect(
        const LearnLessonVideo(
          url: '',
          previewAsset: 'a',
          seconds: 1,
        ).isAvailable,
        isFalse,
      );
      expect(_video.isAvailable, isTrue);
    });
  });

  group('LearnVideoCard', () {
    testWidgets('is hidden when the URL is null', (tester) async {
      await tester.pumpWidget(
        _wrap(
          LearnVideoCard(
            video: const LearnLessonVideo(
              url: null,
              previewAsset: 'assets/images/learn_video/lesson_video_l1.jpg',
              seconds: 75,
            ),
            opener: (_) async => true,
          ),
        ),
      );
      expect(find.byKey(const Key('learn_video_card')), findsNothing);
    });

    testWidgets('shows preview, title, privacy note, and button when set', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(LearnVideoCard(video: _video, opener: (_) async => true)),
      );
      expect(find.byKey(const Key('learn_video_card')), findsOneWidget);
      expect(find.byKey(const Key('learn_video_preview')), findsOneWidget);
      expect(find.text('Watch this lesson (75 seconds)'), findsOneWidget);
      expect(
        find.text('Opens YouTube. Nothing is loaded until you tap.'),
        findsOneWidget,
      );
      expect(find.text('Watch on YouTube'), findsOneWidget);
    });

    testWidgets('tapping the button opens the URL once via the launcher', (
      tester,
    ) async {
      final opened = <Uri>[];
      await tester.pumpWidget(
        _wrap(
          LearnVideoCard(
            video: _video,
            opener: (url) async {
              opened.add(url);
              return true;
            },
          ),
        ),
      );
      expect(opened, isEmpty, reason: 'nothing opens before a tap');
      await tester.tap(find.byKey(const Key('learn_video_watch_btn')));
      await tester.pump();
      expect(opened, [Uri.parse(_testUrl)]);
      expect(find.byKey(const Key('learn_video_error_snackbar')), findsNothing);
    });

    testWidgets('tapping the card body also opens the URL', (tester) async {
      final opened = <Uri>[];
      await tester.pumpWidget(
        _wrap(
          LearnVideoCard(
            video: _video,
            opener: (url) async {
              opened.add(url);
              return true;
            },
          ),
        ),
      );
      await tester.tap(find.byKey(const Key('learn_video_title')));
      await tester.pump();
      expect(opened, hasLength(1));
    });

    testWidgets('shows a clear message when the link cannot open', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(LearnVideoCard(video: _video, opener: (_) async => false)),
      );
      await tester.tap(find.byKey(const Key('learn_video_watch_btn')));
      await tester.pump();
      expect(
        find.byKey(const Key('learn_video_error_snackbar')),
        findsOneWidget,
      );
      expect(find.text(l10nEn.learnVideoOpenFailed), findsOneWidget);
    });

    testWidgets('shows the same message when the launcher throws', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          LearnVideoCard(
            video: _video,
            opener: (_) async => throw StateError('no handler'),
          ),
        ),
      );
      await tester.tap(find.byKey(const Key('learn_video_watch_btn')));
      await tester.pump();
      expect(find.text(l10nEn.learnVideoOpenFailed), findsOneWidget);
    });

    testWidgets('exposes one labelled button node with a 48dp target', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _wrap(LearnVideoCard(video: _video, opener: (_) async => true)),
      );
      final node = tester.getSemantics(
        find.byKey(const Key('learn_video_card')),
      );
      expect(
        node.label,
        'Watch this lesson (75 seconds). '
        'Opens YouTube. Nothing is loaded until you tap.',
      );
      expect(node.flagsCollection.isButton, isTrue);
      expect(
        find.bySemanticsLabel(RegExp('Watch on YouTube')),
        findsNothing,
        reason: 'the visual button is merged into the single card node',
      );
      expect(
        tester.getSize(find.byKey(const Key('learn_video_watch_btn'))).height,
        greaterThanOrEqualTo(48),
      );
      handle.dispose();
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('lays out in ${locale.languageCode} at 200% text, dark', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(360 * 3, 800 * 3);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          _wrap(
            LearnVideoCard(video: _video, opener: (_) async => true),
            mode: ThemeMode.dark,
            textScale: 2.0,
            locale: locale,
          ),
        );
        expect(tester.takeException(), isNull);
        expect(find.byKey(const Key('learn_video_card')), findsOneWidget);
      });
    }
  });

  group('LearnLessonScreen video card', () {
    Widget screen(
      List<LearnLesson> lessons,
      LearnVideoOpener opener, {
      int index = 0,
    }) {
      return modern.MaterialApp(
        theme: EnpriveM3ETheme.lightThemeData.toThemeData(),
        localizationsDelegates: EnpriveM3ETheme.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: EnpriveM3EBridgeScope(
            themeMode: ThemeMode.light,
            child: child ?? const SizedBox.shrink(),
          ),
        ),
        home: LearnLessonScreen(
          lessons: lessons,
          initialIndex: index,
          hybridBridge: HybridAiBridge(),
          onCheckAppRequested: () {},
          videoOpener: opener,
        ),
      );
    }

    testWidgets('does not show the card when the lesson has no video URL', (
      tester,
    ) async {
      final lessons = buildLearnLessons(l10nEn);
      lessons[0] = _withVideo(lessons[0], null);
      await tester.pumpWidget(screen(lessons, (_) async => true));
      await tester.pump();
      expect(find.byKey(const Key('learn_lesson_intro')), findsOneWidget);
      expect(find.byKey(const Key('learn_video_card')), findsNothing);
    });

    for (final entry in {
      LearnLessonIds.privacyPolicy: 'https://youtu.be/IRBUYB0n4-w',
      LearnLessonIds.androidPermissions:
          'https://www.youtube.com/watch?v=M_fX4B4PPks',
      LearnLessonIds.thirdParties: 'https://youtu.be/yl2288TkOLE',
      LearnLessonIds.evidence: 'https://www.youtube.com/watch?v=bisugChbCbM',
    }.entries) {
      testWidgets(
        'the shipped ${entry.key} lesson opens its real YouTube link',
        (tester) async {
          tester.view.physicalSize = const Size(400 * 2, 1600 * 2);
          tester.view.devicePixelRatio = 2;
          addTearDown(tester.view.reset);
          final lessons = buildLearnLessons(l10nEn);
          final index = lessons.indexWhere((lesson) => lesson.id == entry.key);
          expect(index, isNonNegative);
          final opened = <Uri>[];
          await tester.pumpWidget(
            screen(lessons, (url) async {
              opened.add(url);
              return true;
            }, index: index),
          );
          await tester.pump();
          await tester.ensureVisible(
            find.byKey(const Key('learn_video_watch_btn')),
          );
          await tester.tap(find.byKey(const Key('learn_video_watch_btn')));
          await tester.pump();
          expect(opened, [Uri.parse(entry.value)]);
        },
      );
    }

    testWidgets('shows the card below the intro and opens the URL', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400 * 2, 1600 * 2);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      final opened = <Uri>[];
      final lessons = buildLearnLessons(l10nEn);
      lessons[0] = _withVideo(lessons[0], _video);
      await tester.pumpWidget(
        screen(lessons, (url) async {
          opened.add(url);
          return true;
        }),
      );
      await tester.pump();
      expect(find.byKey(const Key('learn_video_card')), findsOneWidget);
      await tester.ensureVisible(
        find.byKey(const Key('learn_video_watch_btn')),
      );
      await tester.tap(find.byKey(const Key('learn_video_watch_btn')));
      await tester.pump();
      expect(opened, [Uri.parse(_testUrl)]);
    });
  });
}
