import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as modern;

import 'package:enprive/core/theme/enprive_m3e_theme.dart';
import 'package:enprive/l10n/app_localizations.dart';
import 'package:enprive/widgets/learn/diagrams/ask_app_maker_diagram.dart';
import 'package:enprive/widgets/learn/diagrams/childrens_privacy_diagram.dart';
import 'package:enprive/widgets/learn/diagrams/sensors_location_diagram.dart';

Widget _app({
  required Widget home,
  ThemeMode mode = ThemeMode.light,
  double textScale = 1.0,
  bool disableAnimations = true,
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
        disableAnimations: disableAnimations,
      ),
      child: EnpriveM3EBridgeScope(
        themeMode: mode,
        child: child ?? const SizedBox.shrink(),
      ),
    ),
    home: home,
  );
}

ChildrensPrivacyDiagramLabels _childrensPrivacyLabels(AppLocalizations l10n) =>
    ChildrensPrivacyDiagramLabels(
      pillar1Title: l10n.learnChildrensPrivacyDiagramPillar1Title,
      pillar1Detail: l10n.learnChildrensPrivacyDiagramPillar1Detail,
      pillar2Title: l10n.learnChildrensPrivacyDiagramPillar2Title,
      pillar2Detail: l10n.learnChildrensPrivacyDiagramPillar2Detail,
      pillar3Title: l10n.learnChildrensPrivacyDiagramPillar3Title,
      pillar3Detail: l10n.learnChildrensPrivacyDiagramPillar3Detail,
      pillar4Title: l10n.learnChildrensPrivacyDiagramPillar4Title,
      pillar4Detail: l10n.learnChildrensPrivacyDiagramPillar4Detail,
      disclaimerNote: l10n.learnChildrensPrivacyDiagramDisclaimer,
      semanticDescription: l10n.learnChildrensPrivacyDiagramSemantic,
    );

SensorsLocationDiagramLabels _sensorsLocationLabels(AppLocalizations l10n) =>
    SensorsLocationDiagramLabels(
      locationTitle: l10n.learnSensorsLocationDiagramLocTitle,
      locationSafer: l10n.learnSensorsLocationDiagramLocSafer,
      locationWatchFor: l10n.learnSensorsLocationDiagramLocWatch,
      micTitle: l10n.learnSensorsLocationDiagramMicTitle,
      micSafer: l10n.learnSensorsLocationDiagramMicSafer,
      micWatchFor: l10n.learnSensorsLocationDiagramMicWatch,
      cameraTitle: l10n.learnSensorsLocationDiagramCamTitle,
      cameraSafer: l10n.learnSensorsLocationDiagramCamSafer,
      cameraWatchFor: l10n.learnSensorsLocationDiagramCamWatch,
      honestyNote: l10n.learnSensorsLocationDiagramHonestyNote,
      semanticDescription: l10n.learnSensorsLocationDiagramSemantic,
    );

AskAppMakerDiagramLabels _askAppMakerLabels(AppLocalizations l10n) =>
    AskAppMakerDiagramLabels(
      step1Title: l10n.learnAskMakerDiagramStep1Title,
      step1Detail: l10n.learnAskMakerDiagramStep1Detail,
      step2Title: l10n.learnAskMakerDiagramStep2Title,
      step2Detail: l10n.learnAskMakerDiagramStep2Detail,
      step3Title: l10n.learnAskMakerDiagramStep3Title,
      step3Detail: l10n.learnAskMakerDiagramStep3Detail,
      leaveOutTitle: l10n.learnAskMakerDiagramLeaveOutTitle,
      leaveOutDetail: l10n.learnAskMakerDiagramLeaveOutDetail,
      honestyNote: l10n.learnAskMakerDiagramHonestyNote,
      semanticDescription: l10n.learnAskMakerDiagramSemantic,
    );

bool _rectsOverlap(Rect a, Rect b) {
  final inter = a.intersect(b);
  return inter.width > 0.5 && inter.height > 0.5;
}

RenderParagraph? _findRenderParagraph(Element element) {
  RenderParagraph? found;
  void visit(Element current) {
    if (found != null) return;
    final ro = current.renderObject;
    if (ro is RenderParagraph) {
      found = ro;
      return;
    }
    current.visitChildren(visit);
  }

  visit(element);
  return found;
}

void _assertCleanDiagramLayout(
  WidgetTester tester, {
  required Finder diagramFinder,
  required Key mascotKey,
  required List<Key> expectedTextKeys,
  required String contextLabel,
}) {
  expect(
    tester.takeException(),
    isNull,
    reason: 'Overflow or layout exception in $contextLabel',
  );
  expect(diagramFinder, findsOneWidget, reason: contextLabel);

  final diagramRect = tester.getRect(diagramFinder);
  final mascotFinder = find.byKey(mascotKey);
  expect(
    mascotFinder,
    findsOneWidget,
    reason: 'Mascot missing in $contextLabel',
  );
  final mascotRect = tester.getRect(mascotFinder);

  expect(
    mascotRect.left >= diagramRect.left - 0.5 &&
        mascotRect.right <= diagramRect.right + 0.5 &&
        mascotRect.top >= diagramRect.top - 0.5 &&
        mascotRect.bottom <= diagramRect.bottom + 0.5,
    isTrue,
    reason:
        'Mascot rect $mascotRect escapes diagram bounds $diagramRect ($contextLabel)',
  );

  for (final key in expectedTextKeys) {
    final textFinder = find.byKey(key);
    expect(
      textFinder,
      findsOneWidget,
      reason: 'Missing keyed text $key in $contextLabel',
    );
    final rect = tester.getRect(textFinder);
    expect(
      rect.width > 0 && rect.height > 0,
      isTrue,
      reason: 'Empty text rect for $key in $contextLabel',
    );
  }

  final textElements = find
      .descendant(of: diagramFinder, matching: find.byType(Text))
      .evaluate()
      .toList();
  expect(
    textElements.length,
    expectedTextKeys.length,
    reason:
        'Expected all ${textElements.length} Text widgets in $contextLabel to be keyed (${expectedTextKeys.length} keys provided)',
  );

  final allTextRects = <({String label, Rect rect})>[];
  for (final element in textElements) {
    final widget = element.widget as Text;
    final textContent =
        widget.data ?? widget.textSpan?.toPlainText() ?? '<empty>';
    expect(
      textContent,
      isNot(contains('\u2014')),
      reason: 'Em dash found in "$textContent" ($contextLabel)',
    );

    final paragraph = _findRenderParagraph(element);
    expect(
      paragraph,
      isNotNull,
      reason: 'No RenderParagraph for "$textContent" ($contextLabel)',
    );
    expect(
      paragraph!.didExceedMaxLines,
      isFalse,
      reason:
          'Clipped text (didExceedMaxLines=true) for "$textContent" ($contextLabel)',
    );

    final box = element.renderObject! as RenderBox;
    final topLeft = box.localToGlobal(Offset.zero);
    final rect = topLeft & box.size;

    expect(
      rect.left >= diagramRect.left - 0.5 &&
          rect.right <= diagramRect.right + 0.5 &&
          rect.top >= diagramRect.top - 0.5 &&
          rect.bottom <= diagramRect.bottom + 0.5,
      isTrue,
      reason:
          'Text "$textContent" rect $rect escapes diagram bounds $diagramRect ($contextLabel)',
    );
    expect(
      _rectsOverlap(rect, mascotRect),
      isFalse,
      reason:
          'Text "$textContent" rect $rect intersects mascot rect $mascotRect ($contextLabel)',
    );

    allTextRects.add((label: textContent, rect: rect));
  }

  for (var i = 0; i < allTextRects.length; i++) {
    for (var j = i + 1; j < allTextRects.length; j++) {
      expect(
        _rectsOverlap(allTextRects[i].rect, allTextRects[j].rect),
        isFalse,
        reason:
            'Text "${allTextRects[i].label}" (${allTextRects[i].rect}) overlaps '
            '"${allTextRects[j].label}" (${allTextRects[j].rect}) in $contextLabel',
      );
    }
  }
}

const _layoutMatrix = <({
  String name,
  ThemeMode mode,
  double width,
  double textScale,
  Locale locale,
})>[
  (
    name: 'light_400_1x_en',
    mode: ThemeMode.light,
    width: 400,
    textScale: 1.0,
    locale: Locale('en'),
  ),
  (
    name: 'dark_400_1x_en',
    mode: ThemeMode.dark,
    width: 400,
    textScale: 1.0,
    locale: Locale('en'),
  ),
  (
    name: 'light_400_2x_en',
    mode: ThemeMode.light,
    width: 400,
    textScale: 2.0,
    locale: Locale('en'),
  ),
  (
    name: 'dark_320_2x_en',
    mode: ThemeMode.dark,
    width: 320,
    textScale: 2.0,
    locale: Locale('en'),
  ),
  (
    name: 'light_320_1x_en',
    mode: ThemeMode.light,
    width: 320,
    textScale: 1.0,
    locale: Locale('en'),
  ),
  (
    name: 'light_400_1x_ar_rtl',
    mode: ThemeMode.light,
    width: 400,
    textScale: 1.0,
    locale: Locale('ar'),
  ),
  (
    name: 'dark_400_2x_ar_rtl',
    mode: ThemeMode.dark,
    width: 400,
    textScale: 2.0,
    locale: Locale('ar'),
  ),
  (
    name: 'light_620_1x_en',
    mode: ThemeMode.light,
    width: 620,
    textScale: 1.0,
    locale: Locale('en'),
  ),
  (
    name: 'dark_620_1x_ar_rtl',
    mode: ThemeMode.dark,
    width: 620,
    textScale: 1.0,
    locale: Locale('ar'),
  ),
];

void main() {
  group('ChildrensPrivacyDiagram (Lesson 9)', () {
    final expectedKeys = <Key>[
      for (var i = 0; i < 4; i++) ChildrensPrivacyDiagram.pillarBadgeKey(i),
      for (var i = 0; i < 4; i++) ChildrensPrivacyDiagram.pillarTitleKey(i),
      for (var i = 0; i < 4; i++) ChildrensPrivacyDiagram.pillarDetailKey(i),
      ChildrensPrivacyDiagram.disclaimerNoteKey,
    ];

    for (final c in _layoutMatrix) {
      testWidgets('clean layout, bounds, and zero overlap (${c.name})', (
        tester,
      ) async {
        tester.view.physicalSize = Size(c.width, 1600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final l10n = lookupAppLocalizations(c.locale);
        final labels = _childrensPrivacyLabels(l10n);

        await tester.pumpWidget(
          _app(
            mode: c.mode,
            textScale: c.textScale,
            locale: c.locale,
            home: Scaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: ChildrensPrivacyDiagram(labels: labels),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final diagramFinder = find.byType(ChildrensPrivacyDiagram);
        _assertCleanDiagramLayout(
          tester,
          diagramFinder: diagramFinder,
          mascotKey: ChildrensPrivacyDiagram.mascotKey,
          expectedTextKeys: expectedKeys,
          contextLabel: 'ChildrensPrivacyDiagram ${c.name}',
        );

        // Verify circular step badges never stretch vertically at 200% scale
        for (var i = 0; i < 4; i++) {
          final badgeRect = tester.getRect(
            find.byKey(ChildrensPrivacyDiagram.pillarBadgeKey(i)),
          );
          expect(
            badgeRect.height,
            lessThanOrEqualTo(48.0),
            reason: 'Badge $i stretched in ${c.name}',
          );
        }

        // Verify TalkBack semantic summary
        expect(
          find.bySemanticsLabel(labels.semanticDescription),
          findsOneWidget,
        );
      });
    }
  });

  group('SensorsLocationDiagram (Lesson 10)', () {
    final expectedKeys = <Key>[
      for (var i = 0; i < 3; i++) SensorsLocationDiagram.sensorTitleKey(i),
      for (var i = 0; i < 3; i++) SensorsLocationDiagram.sensorSaferKey(i),
      for (var i = 0; i < 3; i++) SensorsLocationDiagram.sensorWatchKey(i),
      SensorsLocationDiagram.honestyNoteKey,
    ];

    for (final c in _layoutMatrix) {
      testWidgets('clean layout, bounds, and zero overlap (${c.name})', (
        tester,
      ) async {
        tester.view.physicalSize = Size(c.width, 1600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final l10n = lookupAppLocalizations(c.locale);
        final labels = _sensorsLocationLabels(l10n);

        await tester.pumpWidget(
          _app(
            mode: c.mode,
            textScale: c.textScale,
            locale: c.locale,
            home: Scaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: SensorsLocationDiagram(labels: labels),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final diagramFinder = find.byType(SensorsLocationDiagram);
        _assertCleanDiagramLayout(
          tester,
          diagramFinder: diagramFinder,
          mascotKey: SensorsLocationDiagram.mascotKey,
          expectedTextKeys: expectedKeys,
          contextLabel: 'SensorsLocationDiagram ${c.name}',
        );

        expect(
          find.bySemanticsLabel(labels.semanticDescription),
          findsOneWidget,
        );
      });
    }
  });

  group('AskAppMakerDiagram (Lesson 11)', () {
    final expectedKeys = <Key>[
      for (var i = 0; i < 3; i++) AskAppMakerDiagram.stepBadgeKey(i),
      for (var i = 0; i < 3; i++) AskAppMakerDiagram.stepTitleKey(i),
      for (var i = 0; i < 3; i++) AskAppMakerDiagram.stepDetailKey(i),
      AskAppMakerDiagram.leaveOutTitleKey,
      AskAppMakerDiagram.leaveOutDetailKey,
      AskAppMakerDiagram.honestyNoteKey,
    ];

    for (final c in _layoutMatrix) {
      testWidgets('clean layout, rail alignment, RTL, and zero overlap (${c.name})', (
        tester,
      ) async {
        tester.view.physicalSize = Size(c.width, 1600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final l10n = lookupAppLocalizations(c.locale);
        final labels = _askAppMakerLabels(l10n);

        await tester.pumpWidget(
          _app(
            mode: c.mode,
            textScale: c.textScale,
            locale: c.locale,
            home: Scaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: AskAppMakerDiagram(labels: labels),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final diagramFinder = find.byType(AskAppMakerDiagram);
        _assertCleanDiagramLayout(
          tester,
          diagramFinder: diagramFinder,
          mascotKey: AskAppMakerDiagram.mascotKey,
          expectedTextKeys: expectedKeys,
          contextLabel: 'AskAppMakerDiagram ${c.name}',
        );

        // Straight vertical rail alignment across all 3 icon nodes
        final node0 = tester.getRect(
          find.byKey(AskAppMakerDiagram.stepNodeKey(0)),
        );
        final node1 = tester.getRect(
          find.byKey(AskAppMakerDiagram.stepNodeKey(1)),
        );
        final node2 = tester.getRect(
          find.byKey(AskAppMakerDiagram.stepNodeKey(2)),
        );
        expect((node0.center.dx - node1.center.dx).abs(), lessThan(0.5));
        expect((node1.center.dx - node2.center.dx).abs(), lessThan(0.5));
        expect(node0.bottom, lessThan(node1.top));
        expect(node1.bottom, lessThan(node2.top));

        // Verify RTL mirrors the rail to the trailing (right) side of the card
        final title0 = tester.getRect(
          find.byKey(AskAppMakerDiagram.stepTitleKey(0)),
        );
        if (c.locale.languageCode == 'ar') {
          expect(node0.left, greaterThan(title0.right));
        } else {
          expect(node0.right, lessThan(title0.left));
        }

        // Verify step badges stay compact at 200% scale
        for (var i = 0; i < 3; i++) {
          final badgeRect = tester.getRect(
            find.byKey(AskAppMakerDiagram.stepBadgeKey(i)),
          );
          expect(
            badgeRect.height,
            lessThanOrEqualTo(48.0),
            reason: 'Badge $i stretched in ${c.name}',
          );
        }

        expect(
          find.bySemanticsLabel(labels.semanticDescription),
          findsOneWidget,
        );
      });
    }
  });
}
