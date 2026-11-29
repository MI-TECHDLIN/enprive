import 'dart:io';

import 'package:enprive/core/theme/enprive_m3e_theme.dart';
import 'package:enprive/core/theme/enprive_tokens.dart';
import 'package:enprive/domain/learn/learn_lesson.dart';
import 'package:enprive/l10n/app_localizations.dart';
import 'package:enprive/screens/learn_home_screen.dart';
import 'package:enprive/screens/learn_lesson_screen.dart';
import 'package:enprive/services/platform/hybrid_ai_bridge.dart';
import 'package:enprive/widgets/learn/learn_resource_card.dart';
import 'package:enprive/widgets/learn/learn_video_card.dart';
import 'package:enprive/widgets/m3e/enprive_material_card_surface.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart' as modern;

const _testArticleUrl = 'https://example.invalid/article';
const _expectedLessonArticles = <String, String>{
  LearnLessonIds.privacyPolicy:
      'https://medium.com/@ezechukwumiracle52/what-a-privacy-policy-is-and-what-it-cannot-prove-143e055bad27',
  LearnLessonIds.androidPermissions:
      'https://medium.com/@ezechukwumiracle52/android-permissions-explained-for-parents-and-teachers-29296eac7b23',
  LearnLessonIds.thirdParties:
      'https://medium.com/@ezechukwumiracle52/who-else-gets-data-ads-analytics-and-outside-companies-42d76ca1fe9c',
  LearnLessonIds.evidence:
      'https://medium.com/@ezechukwumiracle52/how-to-read-enprives-evidence-ba167d9a5765',
};
const _expectedBehindUrl =
    'https://medium.com/@ezechukwumiracle52/why-i-built-enprive-e94d76ef3640';

const _sampleArticle = LearnLessonArticle(
  url: _testArticleUrl,
  coverAsset: 'assets/images/learn_article/article_l1_policy.webp',
  readMinutes: 4,
  title: 'What a privacy policy is and what it cannot prove',
  summary:
      'Why written promises are a useful starting point, not proof of what an app does.',
);

const _sampleVideo = LearnLessonVideo(
  url: 'https://example.invalid/watch',
  previewAsset: 'assets/images/learn_video/lesson_video_l1.jpg',
  seconds: 73,
);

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

void main() {
  final l10nEn = lookupAppLocalizations(const Locale('en'));

  group('Learn article data mappings', () {
    test(
      'maps the four lesson articles to exact Medium URLs with bundled covers under 120 KB',
      () {
        expect(
          learnLessonArticleSpecs.keys.toList(),
          _expectedLessonArticles.keys.toList(),
        );

        final lessons = {
          for (final lesson in buildLearnLessons(l10nEn)) lesson.id: lesson,
        };

        for (final entry in _expectedLessonArticles.entries) {
          final lesson = lessons[entry.key]!;
          final article = lesson.article!;
          expect(lesson.articleUrl, entry.value, reason: entry.key);
          expect(article.url, entry.value, reason: entry.key);
          expect(article.isAvailable, isTrue, reason: entry.key);
          expect(article.readMinutes, greaterThan(0), reason: entry.key);
          expect(article.title.trim(), isNotEmpty, reason: entry.key);
          expect(article.summary.trim(), isNotEmpty, reason: entry.key);
          expect(article.title, isNot(contains('\u2014')));
          expect(article.title, isNot(contains('\u2013')));
          expect(article.summary, isNot(contains('\u2014')));
          expect(article.summary, isNot(contains('\u2013')));

          final file = File(article.coverAsset);
          expect(file.existsSync(), isTrue, reason: article.coverAsset);
          expect(
            file.lengthSync(),
            lessThan(120 * 1024),
            reason: '${article.coverAsset} must stay under 120 KB',
          );
        }

        // Lessons 5-11 have no article mapping and stay hidden.
        for (final lesson in lessons.values) {
          if (_expectedLessonArticles.containsKey(lesson.id)) continue;
          expect(lesson.article, isNull, reason: lesson.id);
          expect(lesson.articleUrl, isNull, reason: lesson.id);
          expect(lesson.hasWatchOrReadResources, isFalse, reason: lesson.id);
        }
      },
    );

    test(
      'maps Behind the app launch article to exact URL with bundled cover under 120 KB',
      () {
        final article = buildBehindTheAppArticle(l10nEn);
        expect(article.url, _expectedBehindUrl);
        expect(article.isAvailable, isTrue);
        expect(article.title, 'Why I built Enprive');
        expect(article.summary.trim(), isNotEmpty);
        expect(article.readMinutes, greaterThan(0));

        final file = File(article.coverAsset);
        expect(file.existsSync(), isTrue, reason: article.coverAsset);
        expect(file.lengthSync(), lessThan(120 * 1024));
      },
    );

    test('isAvailable requires a non-empty URL', () {
      expect(
        const LearnLessonArticle(
          url: null,
          coverAsset: 'a',
          readMinutes: 4,
          title: 'T',
          summary: 'S',
        ).isAvailable,
        isFalse,
      );
      expect(
        const LearnLessonArticle(
          url: '',
          coverAsset: 'a',
          readMinutes: 4,
          title: 'T',
          summary: 'S',
        ).isAvailable,
        isFalse,
      );
      expect(_sampleArticle.isAvailable, isTrue);
    });

    test('all 12 locales have zero em or en dashes in new Learn article strings', () {
      for (final locale in AppLocalizations.supportedLocales) {
        final l10n = lookupAppLocalizations(locale);
        final strings = <String>[
          l10n.learnResourceTypeVideo,
          l10n.learnResourceTypeArticle,
          l10n.learnVideoDurationShort(73),
          l10n.learnArticleReadTime(4),
          l10n.learnSectionWatchAndRead,
          l10n.learnSectionWatchAndReadSubtitle,
          l10n.learnArticleNote,
          l10n.learnArticleButton,
          l10n.learnArticleOpenFailed,
          l10n.learnArticlePolicyTitle,
          l10n.learnArticlePolicySummary,
          l10n.learnArticlePermissionsTitle,
          l10n.learnArticlePermissionsSummary,
          l10n.learnArticleThirdPartiesTitle,
          l10n.learnArticleThirdPartiesSummary,
          l10n.learnArticleEvidenceTitle,
          l10n.learnArticleEvidenceSummary,
          l10n.learnSectionBehindTheApp,
          l10n.learnArticleBehindTitle,
          l10n.learnArticleBehindSummary,
        ];
        for (final text in strings) {
          expect(
            text,
            isNot(contains('\u2014')),
            reason: 'em dash in ${locale.languageCode}: $text',
          );
          expect(
            text,
            isNot(contains('\u2013')),
            reason: 'en dash in ${locale.languageCode}: $text',
          );
        }
      }
    });
  });

  group('Shared M3E LearnResourceCard family', () {
    testWidgets(
      'video and article cards share EnpriveMaterialCardSurface + M3ECard with focus ring and large corners',
      (tester) async {
        await tester.pumpWidget(
          _wrap(
            Column(
              children: [
                LearnVideoCard(video: _sampleVideo, opener: (_) async => true),
                const SizedBox(height: 12),
                LearnArticleCard(
                  article: _sampleArticle,
                  opener: (_) async => true,
                ),
              ],
            ),
          ),
        );

        expect(find.byType(LearnResourceCard), findsNWidgets(2));
        expect(find.byType(EnpriveMaterialCardSurface), findsNWidgets(2));
        expect(find.byType(M3ECard), findsNWidgets(2));

        for (final surface in tester.widgetList<EnpriveMaterialCardSurface>(
          find.byType(EnpriveMaterialCardSurface),
        )) {
          expect(surface.borderRadius, BorderRadius.circular(EnpriveRadii.card));
          expect(surface.variant, EnpriveCardVariant.outlined);
        }
        for (final card in tester.widgetList<M3ECard>(find.byType(M3ECard))) {
          expect(card.showFocusRing, isTrue);
        }

        // Video card displays play medallion, Video badge, and short duration chip.
        expect(find.byKey(const Key('learn_video_play_badge')), findsOneWidget);
        expect(find.byKey(const Key('learn_video_kind_chip')), findsOneWidget);
        expect(
          find.byKey(const Key('learn_video_duration_chip')),
          findsOneWidget,
        );
        expect(find.text('Video'), findsOneWidget);
        expect(find.text('73 sec'), findsOneWidget);

        // Article card displays cover, Article badge, read time chip, title, summary, note, button.
        expect(find.byKey(const Key('learn_article_card')), findsOneWidget);
        expect(find.byKey(const Key('learn_article_preview')), findsOneWidget);
        expect(find.byKey(const Key('learn_article_kind_chip')), findsOneWidget);
        expect(
          find.byKey(const Key('learn_article_read_time_chip')),
          findsOneWidget,
        );
        expect(find.text('Article'), findsOneWidget);
        expect(find.text('4 min read'), findsOneWidget);
        expect(find.text(_sampleArticle.title), findsOneWidget);
        expect(find.text(_sampleArticle.summary), findsOneWidget);
        expect(
          find.text('Opens Medium. Nothing loads until you tap.'),
          findsOneWidget,
        );
        expect(find.text('Read the article'), findsOneWidget);
      },
    );

    testWidgets('LearnArticleCard is hidden when the URL is null or empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          LearnArticleCard(
            article: const LearnLessonArticle(
              url: null,
              coverAsset: 'assets/images/learn_article/article_l1_policy.webp',
              readMinutes: 4,
              title: 'Hidden',
              summary: 'Hidden',
            ),
            opener: (_) async => true,
          ),
        ),
      );
      expect(find.byKey(const Key('learn_article_card')), findsNothing);
    });

    testWidgets(
      'tapping button or card body opens the Medium URL once via mock launcher',
      (tester) async {
        final opened = <Uri>[];
        await tester.pumpWidget(
          _wrap(
            LearnArticleCard(
              article: _sampleArticle,
              opener: (url) async {
                opened.add(url);
                return true;
              },
            ),
          ),
        );
        expect(opened, isEmpty, reason: 'nothing loads before a tap');

        await tester.ensureVisible(
          find.byKey(const Key('learn_article_read_btn')),
        );
        await tester.tap(find.byKey(const Key('learn_article_read_btn')));
        await tester.pump();
        expect(opened, [Uri.parse(_testArticleUrl)]);
        expect(
          find.byKey(const Key('learn_article_error_snackbar')),
          findsNothing,
        );

        await tester.ensureVisible(
          find.byKey(const Key('learn_article_title')),
        );
        await tester.tap(find.byKey(const Key('learn_article_title')));
        await tester.pump();
        expect(opened, hasLength(2));
      },
    );

    testWidgets('shows a clear snackbar when Medium link fails or throws', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          LearnArticleCard(article: _sampleArticle, opener: (_) async => false),
        ),
      );
      await tester.ensureVisible(
        find.byKey(const Key('learn_article_read_btn')),
      );
      await tester.tap(find.byKey(const Key('learn_article_read_btn')));
      await tester.pump();
      expect(
        find.byKey(const Key('learn_article_error_snackbar')),
        findsOneWidget,
      );
      expect(find.text(l10nEn.learnArticleOpenFailed), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          LearnArticleCard(
            article: _sampleArticle,
            opener: (_) async => throw StateError('no handler'),
          ),
        ),
      );
      await tester.ensureVisible(
        find.byKey(const Key('learn_article_read_btn')),
      );
      await tester.tap(find.byKey(const Key('learn_article_read_btn')));
      await tester.pump();
      expect(find.text(l10nEn.learnArticleOpenFailed), findsOneWidget);
    });

    testWidgets(
      'LearnArticleCard exposes one TalkBack button node with 48dp+ CTA and keyboard Enter activation',
      (tester) async {
        final opened = <Uri>[];
        final handle = tester.ensureSemantics();
        await tester.pumpWidget(
          _wrap(
            LearnArticleCard(
              article: _sampleArticle,
              opener: (url) async {
                opened.add(url);
                return true;
              },
            ),
          ),
        );

        final node = tester.getSemantics(
          find.byKey(const Key('learn_article_card')),
        );
        expect(node.flagsCollection.isButton, isTrue);
        expect(node.label, contains('Article, 4 min read.'));
        expect(node.label, contains(_sampleArticle.title));
        expect(node.label, contains(_sampleArticle.summary));
        expect(
          node.label,
          contains('Opens Medium. Nothing loads until you tap.'),
        );
        expect(
          find.bySemanticsLabel(RegExp('Read the article')),
          findsNothing,
          reason: 'visual CTA is merged into the single TalkBack card node',
        );
        expect(
          tester
              .getSize(find.byKey(const Key('learn_article_read_btn')))
              .height,
          greaterThanOrEqualTo(48),
        );

        // Keyboard focus lands on the card and Enter activates it once.
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pump(const Duration(milliseconds: 200));
        expect(opened, [Uri.parse(_testArticleUrl)]);

        handle.dispose();
      },
    );

    testWidgets('renders cleanly in Arabic RTL at 200% text scale (light & dark)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360 * 3, 800 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      for (final mode in [ThemeMode.light, ThemeMode.dark]) {
        await tester.pumpWidget(
          _wrap(
            LearnWatchAndReadSection(
              video: _sampleVideo,
              article: _sampleArticle,
              videoOpener: (_) async => true,
              articleOpener: (_) async => true,
            ),
            mode: mode,
            textScale: 2.0,
            locale: const Locale('ar'),
          ),
        );
        final cardCtx = tester.element(
          find.byKey(const Key('learn_article_card')),
        );
        expect(Directionality.of(cardCtx), TextDirection.rtl);
        expect(tester.takeException(), isNull);
        expect(find.byKey(const Key('learn_video_card')), findsOneWidget);
        expect(find.byKey(const Key('learn_article_card')), findsOneWidget);
      }
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets(
        'LearnArticleCard lays out cleanly in ${locale.languageCode} at 200% text, dark',
        (tester) async {
          tester.view.physicalSize = const Size(360 * 3, 800 * 3);
          tester.view.devicePixelRatio = 3;
          addTearDown(tester.view.reset);

          final l10n = lookupAppLocalizations(locale);
          final article = buildLearnLessonArticle(
            LearnLessonIds.privacyPolicy,
            l10n,
          )!;
          await tester.pumpWidget(
            _wrap(
              LearnArticleCard(article: article, opener: (_) async => true),
              mode: ThemeMode.dark,
              textScale: 2.0,
              locale: locale,
            ),
          );
          expect(tester.takeException(), isNull);
          expect(find.byKey(const Key('learn_article_card')), findsOneWidget);
        },
      );
    }

    testWidgets(
      'LearnWatchAndReadSection adapts cleanly on tablet width and hides when empty',
      (tester) async {
        tester.view.physicalSize = const Size(760 * 2, 1000 * 2);
        tester.view.devicePixelRatio = 2;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          _wrap(
            LearnWatchAndReadSection(
              video: _sampleVideo,
              article: _sampleArticle,
              videoOpener: (_) async => true,
              articleOpener: (_) async => true,
            ),
          ),
        );
        expect(
          find.byKey(const Key('learn_watch_and_read_section')),
          findsOneWidget,
        );
        // Side by side on wide width: video and article sit at the same Y.
        final videoTop = tester
            .getTopLeft(find.byKey(const Key('learn_video_card')))
            .dy;
        final articleTop = tester
            .getTopLeft(find.byKey(const Key('learn_article_card')))
            .dy;
        expect((videoTop - articleTop).abs(), lessThan(2.0));
        expect(tester.takeException(), isNull);

        // Empty hides completely.
        await tester.pumpWidget(
          _wrap(const LearnWatchAndReadSection(video: null, article: null)),
        );
        expect(
          find.byKey(const Key('learn_watch_and_read_section')),
          findsNothing,
        );
      },
    );
  });

  group('Screen integration: LearnLessonScreen & LearnHomeScreen', () {
    Widget lessonScreen(
      List<LearnLesson> lessons, {
      required int index,
      required LearnResourceOpener articleOpener,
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
          videoOpener: (_) async => true,
          articleOpener: articleOpener,
        ),
      );
    }

    for (final entry in _expectedLessonArticles.entries) {
      testWidgets(
        'shipped ${entry.key} lesson shows Watch and read group and opens its Medium article',
        (tester) async {
          tester.view.physicalSize = const Size(400 * 2, 1600 * 2);
          tester.view.devicePixelRatio = 2;
          addTearDown(tester.view.reset);

          final lessons = buildLearnLessons(l10nEn);
          final index = lessons.indexWhere((lesson) => lesson.id == entry.key);
          final opened = <Uri>[];
          await tester.pumpWidget(
            lessonScreen(
              lessons,
              index: index,
              articleOpener: (url) async {
                opened.add(url);
                return true;
              },
            ),
          );
          await tester.pump();

          expect(
            find.byKey(const Key('learn_watch_and_read_heading')),
            findsOneWidget,
          );
          expect(find.byKey(const Key('learn_video_card')), findsOneWidget);
          expect(find.byKey(const Key('learn_article_card')), findsOneWidget);

          final readBtn = find.byKey(const Key('learn_article_read_btn'));
          await tester.dragUntilVisible(
            readBtn,
            find.byKey(const Key('learn_lesson_scroll_view')),
            const Offset(0, -250),
          );
          await tester.pump();
          await tester.tap(readBtn);
          await tester.pump();

          expect(opened, [Uri.parse(entry.value)]);
        },
      );
    }

    testWidgets(
      'lessons without companion resources hide the Watch and read group',
      (tester) async {
        final lessons = buildLearnLessons(l10nEn);
        final idx = lessons.indexWhere(
          (l) => l.id == LearnLessonIds.dataCollection,
        );
        await tester.pumpWidget(
          lessonScreen(lessons, index: idx, articleOpener: (_) async => true),
        );
        await tester.pump();
        expect(
          find.byKey(const Key('learn_watch_and_read_section')),
          findsNothing,
        );
        expect(find.byKey(const Key('learn_video_card')), findsNothing);
        expect(find.byKey(const Key('learn_article_card')), findsNothing);
      },
    );

    testWidgets(
      'LearnHomeScreen shows Behind the app card and opens Why I built Enprive via mock',
      (tester) async {
        tester.view.physicalSize = const Size(412 * 2, 915 * 2);
        tester.view.devicePixelRatio = 2;
        addTearDown(tester.view.reset);

        final opened = <Uri>[];
        await tester.pumpWidget(
          modern.MaterialApp(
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
            home: Scaffold(
              body: LearnHomeScreen(
                onCheckAppRequested: () {},
                articleOpener: (url) async {
                  opened.add(url);
                  return true;
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final readBtn = find.byKey(const Key('learn_behind_article_read_btn'));
        await tester.dragUntilVisible(
          readBtn,
          find.byType(SingleChildScrollView).first,
          const Offset(0, -300),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('learn_behind_the_app_heading')),
          findsOneWidget,
        );
        expect(find.text('Behind the app'), findsOneWidget);
        expect(find.text('Why I built Enprive'), findsOneWidget);
        expect(opened, isEmpty);

        await tester.tap(readBtn);
        await tester.pump();
        expect(opened, [Uri.parse(_expectedBehindUrl)]);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
