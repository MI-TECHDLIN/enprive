// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Enprive';

  @override
  String get appTagline => 'Evidence-first app privacy reviews';

  @override
  String get homePrivacySubtitle => 'Your reviews stay on this phone.';

  @override
  String get stateNoConcern => 'No concern identified';

  @override
  String get stateNoConcernSubtitle =>
      'No concern identified in the reviewed evidence. This is not a safety certification.';

  @override
  String get stateReviewRecommended => 'Review recommended';

  @override
  String get stateReviewRecommendedSubtitle =>
      'One or more policy parts or phone permissions need a closer look.';

  @override
  String get stateInsufficientEvidence => 'Insufficient evidence';

  @override
  String get stateInsufficientEvidenceSubtitle =>
      'We need more privacy policy text before we can check what this app does.';

  @override
  String get chipOnDevice => 'On this device';

  @override
  String get chipInCloud => 'In the cloud';

  @override
  String get chipLocationUnavailable => 'Source not available';

  @override
  String get chipOfflineDeterministic => 'Checked offline on this phone';

  @override
  String get chipUnknown => 'Source unknown';

  @override
  String get statusSourceMatched => 'Matched in policy';

  @override
  String get statusDeviceObserved => 'Seen on this phone';

  @override
  String get statusInterpretation => 'Deni\'s explanation';

  @override
  String get statusUnverified => 'Not found in policy';

  @override
  String get statusStale => 'Older check';

  @override
  String get btnCheckApp => 'Check an app';

  @override
  String get btnPasteTerms => 'Paste terms or URL';

  @override
  String get btnWhyThisFinding => 'Why this finding?';

  @override
  String get btnSaveToReceipts => 'Save to Receipts';

  @override
  String get btnDiscard => 'Discard';

  @override
  String get btnAskDeni => 'Ask Deni';

  @override
  String get btnUseCloud => 'Use cloud for this check';

  @override
  String get btnReviewManually => 'Review manually';

  @override
  String get btnGetStarted => 'Get started';

  @override
  String get btnContinue => 'Continue';

  @override
  String get deniIntro =>
      'Hi, I\'m Deni. I can help you understand what this policy says, show you the evidence behind a concern, and explain what Enprive could not verify.';

  @override
  String get cloudConsentDisclosure =>
      'To check this in the cloud, Enprive will send only the text shown above (with personal details hidden) for this one request. Your apps and phone permissions will never be sent.';

  @override
  String get permissionLimitationNotice =>
      'Your phone shows whether this permission is allowed. It does not prove whether the app actually accessed or sent data.';

  @override
  String get navHome => 'Home';

  @override
  String get navCheck => 'Check';

  @override
  String get navReceipts => 'Receipts';

  @override
  String get navLearn => 'Learn';

  @override
  String get navSettings => 'Settings';

  @override
  String get languageTitle => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get languageSubtitle =>
      'Applies to app interface, explanations, and voice read-aloud';

  @override
  String get homeHeroHeadline => 'A clearer look at the\napps children use';

  @override
  String get whatWeCheckTitle => 'What we check for';

  @override
  String get checkQuoteTitle => 'Exact policy quotes';

  @override
  String get checkQuoteDesc =>
      'Highlights data sharing, voice recording, and how long data is kept using exact quotes.';

  @override
  String get checkPermissionTitle => 'Phone permission mismatches';

  @override
  String get checkPermissionDesc =>
      'Compares Camera, Mic, and Location access against what the policy claims.';

  @override
  String get checkSelectTitle => 'Select text anywhere';

  @override
  String get checkSelectDesc =>
      'Highlight terms in any app and tap Enprive Check from Android’s menu.';

  @override
  String get recentlyReviewed => 'Recently reviewed';

  @override
  String verifiedClausesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matched quotes',
      one: '1 matched quote',
    );
    return '$_temp0';
  }

  @override
  String get modePasteText => 'Paste text';

  @override
  String get modePolicyLink => 'Policy link';

  @override
  String get hintAppName => 'App name';

  @override
  String get defaultSubjectTitle => 'Privacy Policy';

  @override
  String get selectedExcerptTitle => 'Selected Policy Excerpt';

  @override
  String get hintPastePolicy => 'Paste privacy policy text here…';

  @override
  String get btnReviewOnPhone => 'Review on this phone';

  @override
  String get onboardingIntroHeadline => 'Hi, I\'m Deni. 👋';

  @override
  String get onboardingIntroLead =>
      'Let\'s make app privacy easier to understand.';

  @override
  String get onboardingIntroBody =>
      'I\'ll help you uncover what an app\'s privacy policy really says, highlight the exact passages that matter, and explain what your device reports.\n\nNo guessing. No false promises. Just clear explanations and evidence to help you make informed decisions.';

  @override
  String get onboardingIntroFooter => 'Know what you\'re agreeing to.';

  @override
  String get splashQuote => 'Know what you\'re agreeing to';

  @override
  String get onboardingStep1Question => 'How should I explain\nprivacy terms?';

  @override
  String get depthQuickMultiline => 'Quick &\nplain';

  @override
  String get depthBalancedMultiline => 'Balanced\nview';

  @override
  String get depthFullMultiline => 'Full\ndetail';

  @override
  String get onboardingReadinessTitle => 'Private by default\non this phone';

  @override
  String get onboardingReadinessSubtitle =>
      'Designed so parents and teachers can inspect apps without sharing device data.';

  @override
  String get readinessRow1Title => 'Checked here first';

  @override
  String get readinessRow1Desc =>
      'Policies are read on your phone before anything else.';

  @override
  String get readinessRow2Title => 'Your apps stay yours';

  @override
  String get readinessRow2Desc =>
      'The apps on this phone and their permissions never leave it.';

  @override
  String get readinessRow3Title => 'Personal details hidden';

  @override
  String get readinessRow3Desc =>
      'If you choose cloud help, names, emails, and phone numbers are hidden before anything is sent.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get privateAnalysisTitle => 'Private analysis on this phone';

  @override
  String get onDeviceReadyMsg => 'On-device AI is active and ready.';

  @override
  String get localScannerProtectedMsg =>
      'Ready to check policies offline on this phone.';

  @override
  String get statusChecking => 'Checking…';

  @override
  String get btnCheckReadiness => 'Check readiness';

  @override
  String get howShouldDeniExplain => 'How should Deni explain things?';

  @override
  String get depthQuick => 'Quick';

  @override
  String get depthBalanced => 'Balanced';

  @override
  String get depthFull => 'Full detail';

  @override
  String get preferencesSection => 'Preferences';

  @override
  String get meetDeniGuide => 'Meet Deni & setup guide';

  @override
  String clearSavedReceiptsCount(int count) {
    return 'Clear saved receipts ($count)';
  }

  @override
  String get btnClear => 'Clear';

  @override
  String get confirmClearReceiptsTitle => 'Clear saved receipts?';

  @override
  String confirmClearReceiptsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This removes $count saved reviews from your phone.',
      one: 'This removes 1 saved review from your phone.',
    );
    return '$_temp0';
  }

  @override
  String get btnCancel => 'Cancel';

  @override
  String get receiptsTitle => 'Receipts';

  @override
  String get tooltipSearch => 'Search';

  @override
  String get hintSearchReceipts => 'Search saved reviews...';

  @override
  String get filterAll => 'All';

  @override
  String get filterReview => 'Review';

  @override
  String get filterNoConcern => 'No concern';

  @override
  String get emptyFilteredTitle => 'No matching receipts';

  @override
  String get emptyReceiptsTitle => 'No saved receipts yet';

  @override
  String get emptyFilteredBody => 'Try selecting another filter above.';

  @override
  String get emptyReceiptsBody =>
      'Bookmark any app review to keep a private copy on your phone.';

  @override
  String get btnStartReview => 'Start a review';

  @override
  String get btnOpenReceipt => 'Open receipt';

  @override
  String get btnDelete => 'Delete';

  @override
  String get checkingPhoneReadiness =>
      'Checking private analysis readiness on this phone…';

  @override
  String get geminiNanoReadyMsg =>
      'On-device AI is ready on this phone. Reviews stay completely on your device.';

  @override
  String get modelDownloadingMsg =>
      'Downloading private on-device model in the background.';

  @override
  String get modelDownloadableMsg =>
      'On-device model can be downloaded over Wi-Fi.';

  @override
  String get localScannerDefaultMsg =>
      'This phone checks policies offline on your device by default.';

  @override
  String get preparingPrivateAnalysis => 'Preparing private analysis…';

  @override
  String get onDeviceAiReadyTitle => 'On-device AI ready';

  @override
  String get localScannerActiveTitle => 'Offline check ready';

  @override
  String get privateAnalysisSheetSubtitle =>
      'Your installed apps and permission checks never leave your phone.';

  @override
  String get btnDone => 'Done';

  @override
  String get btnCheckAgain => 'Check again';

  @override
  String get reviewingOnPhone => 'Reviewing on this phone.';

  @override
  String get readingClausesInitial => 'Reading policy text on this phone…';

  @override
  String progressStepCounter(int current, int total) {
    return '$current of $total';
  }

  @override
  String stepsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String get thoughtSignaturePrefix => 'Check ID';

  @override
  String get viewStreamedThoughts => 'How Enprive checked this';

  @override
  String get hideStreamedThoughts => 'Hide how Enprive checked this';

  @override
  String get analysisTraceDefaultTitle => 'How this review was checked';

  @override
  String get savedToLocalReceiptsSnack => 'Saved to your local receipts.';

  @override
  String get snapshotSheetTitle => 'Reviewed policy text';

  @override
  String get snapshotSourcePrefix => 'Source';

  @override
  String get snapshotReviewedPrefix => 'Reviewed';

  @override
  String get snapshotDigestPrefix => 'Document fingerprint';

  @override
  String get statFindings => 'Findings';

  @override
  String get statVerified => 'Verified';

  @override
  String get statOsGranted => 'Allowed on phone';

  @override
  String get statUnverified => 'Not found';

  @override
  String get keyFindingsTitle => 'Key Findings';

  @override
  String get reviewedExcerptTitle => 'Reviewed Excerpt';

  @override
  String get permissionsOnPhoneTitle => 'Permissions on this phone';

  @override
  String get viewReviewedSnapshot => 'View reviewed policy text';

  @override
  String get btnSavedToReceipts => 'Saved to Receipts';

  @override
  String get observedOnPhoneLabel => 'Seen on this phone';

  @override
  String get quoteVerifiedLabel => 'Exact quote from policy';

  @override
  String get unverifiedClaimLabel => 'Not found in policy';

  @override
  String get categoryDataCollection => 'Data Collection';

  @override
  String get categorySharing => 'Third-Party Sharing';

  @override
  String get categoryTracking => 'Location & Tracking';

  @override
  String get categoryRetention => 'Retention & Voice';

  @override
  String get categoryParentalControls => 'Parental Controls';

  @override
  String get labelInPlainLanguage => 'In plain language';

  @override
  String get labelOnThisPhone => 'On this phone';

  @override
  String get labelWhatRemainsUnknown => 'What we still don\'t know';

  @override
  String get presetQuestionMeaning => 'What does this mean for my child?';

  @override
  String get presetQuestionOptOut => 'Can we turn this off or opt out?';

  @override
  String get presetQuestionUnknown => 'What is still unknown here?';

  @override
  String get readingCitedClause => 'Reading the policy quote…';

  @override
  String get deniAnswerTitle => 'Deni’s Answer';

  @override
  String get stepsAndReasoning => 'How Deni checked this';

  @override
  String get chooseReviewModeTitle => 'Choose how to review this text';

  @override
  String get cloudNeverSendsAppsNote =>
      'Installed apps and phone permissions are never sent.';

  @override
  String get tooltipClose => 'Close';

  @override
  String get checkAppSheetSubtitle =>
      'Checked locally on your phone. Your app list is never uploaded.';

  @override
  String get appsOnThisPhone => 'Apps on this phone';

  @override
  String get hintSearchApps => 'Search apps…';

  @override
  String get noMatchingApps => 'No matching apps found on this phone.';

  @override
  String get permissionInspectionTitle => 'Phone permissions checked';

  @override
  String get addAppPrivacyPolicyBtn => 'Add this app\'s privacy policy';

  @override
  String get snapshotDigestLabel => 'Document fingerprint';

  @override
  String get snapshotDigestExplanation =>
      'A unique code that helps verify this is the exact text Enprive checked. If even one letter changes, this code changes too.';

  @override
  String get copyDigestBtn => 'Copy fingerprint';

  @override
  String get digestCopiedMsg => 'Document fingerprint copied';

  @override
  String get permissionGrantedBadge => 'Allowed on this phone';

  @override
  String get permissionNotGrantedBadge => 'Not allowed';

  @override
  String get checkingPolicyWithCloudAi => 'Checking policy with cloud AI.';

  @override
  String get preparingCloudAiStream =>
      'Hiding personal details before cloud check…';

  @override
  String get cancellingAnalysis => 'Cancelling…';

  @override
  String get analysisCancelledNotice => 'Review cancelled.';

  @override
  String get cloudTimedOutNotice =>
      'Cloud AI timed out before responding. No automatic retry was sent.';

  @override
  String get cloudFallbackBannerTitle => 'The cloud check could not finish';

  @override
  String get cloudFallbackBannerBody =>
      'This is the on-device result from your phone, and nothing was sent again. Your policy text is kept. Nothing is saved until you tap Save.';

  @override
  String get cloudFallbackRetryAction => 'Try the cloud check again';

  @override
  String get appPickerFilterAll => 'All apps';

  @override
  String get appPickerFilterDownloaded => 'Downloaded';

  @override
  String get appPickerFilterSystem => 'System';

  @override
  String get appPickerRecentlyChecked => 'Recently checked';

  @override
  String get appPickerStatusPolicySaved => 'Policy review saved';

  @override
  String get appPickerStatusPermissionsInspected => 'Permissions checked';

  @override
  String get appPickerStatusNotReviewed => 'Not reviewed';

  @override
  String get appPickerSearchHint => 'Search by app name or App ID…';

  @override
  String get appPickerEmptyInstalledTitle => 'No installed apps available';

  @override
  String get appPickerEmptyInstalledBody =>
      'We couldn\'t find any apps to check on this phone.';

  @override
  String get intakeModeDocument => 'Document';

  @override
  String get intakeActionInspectText => 'Check policy text';

  @override
  String get intakeActionFetchUrl => 'Open & check policy';

  @override
  String get intakeActionChooseDocument => 'Choose PDF, TXT, or DOCX';

  @override
  String get intakeActionReplaceDocument => 'Choose replacement document';

  @override
  String get intakeWorkingLabel => 'Working…';

  @override
  String get intakeCancelFetch => 'Cancel fetch';

  @override
  String get intakeUrlHint => 'https://example.com/privacy-policy';

  @override
  String get intakeUrlDisclosure =>
      'Loads this public web page directly. Adding a link here does not prove app ownership.';

  @override
  String get intakePasteLocalNote =>
      'Checked locally on this phone first. Nothing is uploaded without your permission.';

  @override
  String get intakeDocumentCardTitle => 'Import PDF, TXT, or DOCX policy file';

  @override
  String get intakeDocumentCardBody =>
      'We read the text right on your phone (up to 10 MB). Your file is never uploaded.';

  @override
  String get intakeCompareWithAppPrompt =>
      'Compare with an installed app (optional)';

  @override
  String get intakeCompareWithAppHint =>
      'Runs locally on this phone. App lists never leave your device.';

  @override
  String get intakeCompareWithAppChange => 'Change';

  @override
  String get intakeCompareWithAppRemove => 'Remove';

  @override
  String get intakeLockedAppContextLabel => 'Selected app';

  @override
  String get intakeFindPolicyOnPlayStore => 'Find policy link on Play Store';

  @override
  String get intakePlayStoreHelperNote =>
      'Opens the Play Store so you can copy the app\'s privacy policy link. Enprive never copies it automatically or assumes the link is official.';

  @override
  String get intakePlayStoreUnavailable =>
      'Could not open Google Play Store on this device. Paste the policy URL or text manually instead.';

  @override
  String get intakeRecoverySwitchPaste => 'Paste text instead';

  @override
  String get intakeRecoverySwitchDocument => 'Import document';

  @override
  String get intakeRecoveryRetryUrl => 'Retry fetch';

  @override
  String get intakeExpiredDocumentShareNotice =>
      'The originally shared file link can no longer be reopened. Choose a replacement PDF, TXT, or DOCX file or paste the policy text manually.';

  @override
  String get intakeAssociationWarningTitle => 'App-policy identity check';

  @override
  String get intakeAssociationContinueAnyway => 'Continue anyway';

  @override
  String get intakeAssociationChangeApp => 'Change selected app';

  @override
  String get intakeAssociationInspectWithoutApp => 'Check policy without app';

  @override
  String get intakeModeSelectorSemanticLabel => 'Policy input method';

  @override
  String get tooltipClearSearch => 'Clear search';

  @override
  String get intakeRecoveryEditUrl => 'Edit URL';

  @override
  String get voiceSummaryTitle => 'Deni’s plain-language summary';

  @override
  String get voiceSummaryPreparing => 'Preparing plain-language summary…';

  @override
  String get voiceSynthesizingExpressive =>
      'Preparing Deni’s expressive voice…';

  @override
  String get voiceBtnListenOffline => 'Listen';

  @override
  String get voiceBtnStop => 'Stop';

  @override
  String get voiceBtnExpressiveCloud => 'Expressive voice';

  @override
  String get voiceBtnSummarizeCloud => 'Summarize with Cloud AI';

  @override
  String get voiceBadgeExpressive => 'Expressive cloud voice';

  @override
  String get voiceBadgeDeviceOffline => 'Phone voice · Offline';

  @override
  String get voiceViewSourceQuote => 'Source quote';

  @override
  String get voiceHideSourceQuote => 'Hide quote';

  @override
  String get voiceInspectFinding => 'Inspect finding';

  @override
  String get voiceConsentTitle => 'Choose Deni’s voice';

  @override
  String get voiceConsentDisclosure =>
      'To read this summary aloud with Deni’s expressive cloud voice, Enprive will send only the summary text shown above (with personal details hidden) for this one request. Your apps and phone permissions are never sent.';

  @override
  String get voiceConsentPrimaryAction => 'Use expressive voice once';

  @override
  String get voiceConsentSecondaryAction => 'Speak on this phone';

  @override
  String get voiceConsentPayloadLabel => 'Exact spoken script';

  @override
  String get voiceSummaryConsentTitle => 'Summarize findings with Cloud AI';

  @override
  String get voiceSummaryConsentDisclosure =>
      'To summarize these policy quotes in plain language in the cloud, Enprive will send only the text shown above (with personal details hidden) for this one request. Your apps and phone permissions are never sent.';

  @override
  String get voiceFallbackDeviceNotice =>
      'Expressive cloud voice was unavailable: using this phone\'s offline voice instead.';

  @override
  String get voiceUnavailableNotice =>
      'Voice playback is unavailable for this language on this phone. You can read Deni’s summary above.';

  @override
  String get voiceTooltipReadSummary =>
      'Listen to Deni’s plain-language summary';

  @override
  String get voiceTooltipStopReading => 'Stop reading aloud';

  @override
  String findingsCountUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'findings',
      one: 'finding',
    );
    return '$_temp0';
  }

  @override
  String findingsCountPhrase(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count findings',
      one: '1 finding',
      zero: 'No findings',
    );
    return '$_temp0';
  }

  @override
  String quotesVerifiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quotes verified in policy',
      one: '1 quote verified in policy',
    );
    return '$_temp0';
  }

  @override
  String observedOnPhoneCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count observed on this phone',
      one: '1 observed on this phone',
    );
    return '$_temp0';
  }

  @override
  String get permissionAllowedOnPhone => 'Allowed on this phone';

  @override
  String get permissionNotAllowedOnPhone => 'Not allowed';

  @override
  String get permissionMismatchChip => 'Not in policy';

  @override
  String get howEnpriveCheckedThis => 'How Enprive checked this';

  @override
  String get hideHowEnpriveChecked => 'Hide how Enprive checked this';

  @override
  String get consentWhatWouldBeSent => 'What would be sent';

  @override
  String get consentSentScope =>
      'Only the text in the preview leaves this phone, for this one request.';

  @override
  String consentMaskedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personal details are hidden first.',
      one: '1 personal detail is hidden first.',
      zero: 'No personal details were found to hide.',
    );
    return '$_temp0';
  }

  @override
  String get consentStaysOnPhone =>
      'Your app list and phone permissions stay on this phone.';

  @override
  String receiptDeletedSnack(String title) {
    return 'Deleted $title';
  }

  @override
  String get btnUndo => 'Undo';

  @override
  String get readinessPromiseMaskedTitle => 'Personal details hidden';

  @override
  String get readinessPromiseMaskedLine =>
      'If you choose cloud, names, emails and numbers are hidden first.';

  @override
  String findingDetailTitle(int index, int total) {
    return 'Finding $index of $total';
  }

  @override
  String get findingReviewChip => 'Review';

  @override
  String get askDeniAboutThis => 'Ask Deni about this';

  @override
  String get labelWhatPolicySays => 'What the policy says';

  @override
  String get labelWhatAndroidReports => 'What your phone shows';

  @override
  String get sourceButtonTooltip => 'Reviewed source';

  @override
  String get linkInstalledAppBtn => 'Link an installed app';

  @override
  String get linkInstalledAppCardTitle => 'Compare with an app on this phone';

  @override
  String get linkInstalledAppCardBody =>
      'Pick an installed app to compare its phone permissions with this policy in the same review. Your app list stays on this phone.';

  @override
  String get linkAppPickerTitle => 'Link an installed app';

  @override
  String get changeLinkedAppPickerTitle => 'Change linked app';

  @override
  String get linkAppPickerSubtitle =>
      'Pick an app on this phone to compare its permissions with this policy. Your app list never leaves this phone.';

  @override
  String get linkedAppCurrentlySelectedBadge => 'Linked';

  @override
  String get linkedAppSectionLabel => 'Linked app on this phone';

  @override
  String get btnChangeLinkedApp => 'Change app';

  @override
  String get btnUnlinkApp => 'Unlink app';

  @override
  String get btnUpdatePrivacyPolicy => 'Attach updated privacy policy';

  @override
  String linkedAppSnack(String appName) {
    return 'Linked $appName. Permissions compared on this phone.';
  }

  @override
  String linkedAppCheckMatchSnack(String appName) {
    return 'Linked $appName. Check the app-policy match note below.';
  }

  @override
  String linkedAppUnchangedSnack(String appName) {
    return '$appName is already linked with the same permissions.';
  }

  @override
  String unlinkedAppSnack(String appName) {
    return 'Unlinked $appName. Showing the policy review only.';
  }

  @override
  String get associationStatusPackageTitle => 'App ID found in this policy';

  @override
  String associationStatusPackageBody(String packageName, String appName) {
    return 'This policy mentions $packageName. That suggests it may describe $appName, though text alone does not prove who owns this policy.';
  }

  @override
  String get associationStatusNameTitle => 'App name found in this policy';

  @override
  String associationStatusNameBody(String appName) {
    return 'This policy mentions $appName. That suggests it may describe this app, though a name match does not prove who owns this policy.';
  }

  @override
  String get associationStatusUnverifiedTitle => 'Linked by you for comparison';

  @override
  String associationStatusUnverifiedBody(String appName) {
    return 'This policy does not name $appName or its App ID. Double-check that it is the right policy: linking it here does not prove ownership.';
  }

  @override
  String associationStatusUnverifiedUrlHostBody(String appName) {
    return 'The web address includes words from $appName, but the policy text itself does not name this app. Double-check that it is the right policy: linking it here does not prove ownership.';
  }

  @override
  String get associationStatusUnmatchedTitle =>
      'This policy may be for a different app';

  @override
  String associationStatusUnmatchedBody(String appName, String otherApps) {
    return 'This policy does not mention $appName. Instead, it names $otherApps. Check that you linked the right app or opened the right policy.';
  }

  @override
  String get associationStatusAmbiguousConflictTitle =>
      'This policy mentions more than one app';

  @override
  String associationStatusAmbiguousConflictBody(
    String appName,
    String otherApps,
  ) {
    return 'This policy mentions $appName alongside $otherApps. It may cover several apps or a shared company policy, so check that it applies here.';
  }

  @override
  String get associationStatusAmbiguousPeerTitle =>
      'More than one app on this phone has a similar name';

  @override
  String associationStatusAmbiguousPeerBody(String appName, String otherApps) {
    return 'This policy mentions $appName without listing one exact App ID, and other apps on your phone ($otherApps) have a similar name. Make sure you linked the right one.';
  }

  @override
  String associationStatusAmbiguousGenericBody(String appName) {
    return 'This policy could refer to more than one app. Double-check that it applies to $appName.';
  }

  @override
  String get associationOwnershipLimitation =>
      'Text and web links never prove who published or owns a policy.';

  @override
  String permissionComparisonMismatchNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count permissions on this phone are not clearly mentioned in this policy. A mismatch is a prompt to look closer, not proof of wrongdoing.',
      one: '1 permission on this phone is not clearly mentioned in this policy. A mismatch is a prompt to look closer, not proof of wrongdoing.',
    );
    return '$_temp0';
  }

  @override
  String get permissionComparisonNoMismatchNote =>
      'None of the checked permissions on this phone contradict this policy. Permissions alone cannot show what an app actually sends.';

  @override
  String get permissionComparisonLimitationNote =>
      'Your phone shows permission settings on this phone only. This comparison is a prompt to look closer, never proof of wrongdoing or that data was sent.';

  @override
  String get permissionNotRequestedOnPhone => 'Not requested by app';

  @override
  String get permissionsEmptyComparisonTitle =>
      'No sensitive permissions matched in this check';

  @override
  String permissionsEmptyComparisonBody(
    int requestedCount,
    int grantedCount,
    String appName,
  ) {
    return 'Your phone lists $requestedCount permissions ($grantedCount allowed) for $appName, with none in the sensitive categories checked here (location, camera, microphone, contacts, photos, or ad ID).';
  }

  @override
  String get sourceDeviceInspection => 'Checked on this phone';

  @override
  String get appIdPrefix => 'App ID';

  @override
  String get advancedDetailsTitle => 'Advanced details';

  @override
  String get advancedDetailsSubtitle =>
      'Technical details that verify when and where this policy text was checked.';

  @override
  String get sourceSectionTitle => 'Where this policy came from';

  @override
  String get cloudPayloadLabel => 'Exact text to be sent';

  @override
  String get cloudPayloadNoPiiLabel => 'No personal details found';

  @override
  String cloudPayloadHiddenCount(int count) {
    return 'Hidden ($count)';
  }

  @override
  String get summarySourceOnDevice => 'Summarized on this phone';

  @override
  String get summarySourceInCloud => 'Summarized in the cloud';

  @override
  String get summarySourceOffline => 'Summarized offline on this phone';

  @override
  String get summarySourceUnknown => 'Summary source unknown';

  @override
  String get notFromPolicySuffix => 'From your phone settings, not the policy';

  @override
  String get learnHeaderSubtitle => 'Offline privacy guides & diagrams';

  @override
  String get learnFilterAll => 'All topics';

  @override
  String get learnFilterPolicies => 'Policies';

  @override
  String get learnFilterPermissions => 'Permissions';

  @override
  String get learnFilterSharing => 'Sharing';

  @override
  String get learnFilterEvidence => 'Evidence';

  @override
  String learnLessonStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String get learnDeckTitle => 'Practice privacy habits locally';

  @override
  String get learnDeckBody =>
      '100% offline lessons with diagrams. Your installed apps and receipts never enter Learn.';

  @override
  String get learnDeckCheckBtn => 'Apply it · Check an app';

  @override
  String get learnCheckAppBridgeBtn => 'Check an app on this phone';

  @override
  String get learnSectionDiagram => 'How it works';

  @override
  String get learnSectionSteps => 'Key steps';

  @override
  String get learnSectionQuickCheck => 'Quick check';

  @override
  String get learnTooltipListenLesson => 'Read this lesson aloud offline';

  @override
  String get learnTooltipStopLesson => 'Stop reading lesson aloud';

  @override
  String get learnVoiceUnavailableNotice =>
      'Offline voice playback is not available for this language on this phone. You can read the lesson below.';

  @override
  String get learnQuickCheckCorrectBadge => 'Right answer';

  @override
  String get learnQuickCheckTryAgainBadge => 'Try another choice';

  @override
  String learnLessonProgress(int current, int total) {
    return 'Lesson $current of $total';
  }

  @override
  String get learnBackTooltip => 'Back to Learn';

  @override
  String get learnPreviousLesson => 'Previous';

  @override
  String get learnNextLesson => 'Next';

  @override
  String learnLessonNavPreviousSemantic(String title) {
    return 'Previous lesson: $title';
  }

  @override
  String learnLessonNavNextSemantic(String title) {
    return 'Next lesson: $title';
  }

  @override
  String get learnPolicyFolderTitle => 'Privacy policies';

  @override
  String get learnPolicyTitle =>
      'What a privacy policy is (and what it can\'t prove)';

  @override
  String get learnPolicySubtitle =>
      'What developers promise vs. what stays unknown';

  @override
  String get learnPolicyIntro =>
      'A privacy policy is a developer\'s public statement explaining what data an app says it collects, why it uses it, who may receive it, and what choices families have.';

  @override
  String get learnPolicyStep1 =>
      'Look for four basics: what data is collected, why the app needs it, who else may get it, and how you can ask for deletion.';

  @override
  String get learnPolicyStep2 =>
      'Confusing wording is common. A 2026 study of children\'s learning apps found that very few policies were easy to read, and most apps did not fully match what their policies stated.';

  @override
  String get learnPolicyStep3 =>
      'A privacy policy only shows what a developer says on paper. Reading it cannot prove what the app actually sends over the internet.';

  @override
  String get learnPolicyStep4 =>
      'Comparing a policy with your phone\'s permission settings gives a clearer view, while remembering that Enprive cannot see live internet traffic.';

  @override
  String get learnPolicyQuickQuestion =>
      'What does reading an app\'s privacy policy prove?';

  @override
  String get learnPolicyQuickOption1 =>
      'That the app never sends data to anyone';

  @override
  String get learnPolicyQuickOption2 =>
      'What the developer says: not what the app actually sends';

  @override
  String get learnPolicyQuickOption3 =>
      'That the phone\'s camera and mic are switched off';

  @override
  String get learnPolicyQuickCorrectFeedback =>
      'That\'s right. A policy is the developer\'s public statement, not proof of what the app actually sends over the internet.';

  @override
  String get learnPolicyQuickTryAgainFeedback =>
      'Not quite. Reading a policy only tells you what the developer says: it cannot prove internet activity or turn off phone permissions.';

  @override
  String get learnDiagramPolicySaysTitle => 'Policy says';

  @override
  String get learnDiagramPolicySaysBody => 'Developer\'s written promise';

  @override
  String get learnDiagramPolicyQuoteSample =>
      '\"We may share data with partners…\"';

  @override
  String get learnDiagramPhoneShowsTitle => 'Phone shows';

  @override
  String get learnDiagramPhoneShowsBody => 'Permissions allowed here';

  @override
  String get learnDiagramUnknownTitle => 'Still unknown';

  @override
  String get learnDiagramUnknownBody =>
      'Live internet traffic Enprive can\'t see';

  @override
  String get learnDiagramPolicyCaption =>
      'A policy is a promise, not proof of behavior';

  @override
  String get learnDiagramPolicySemantic =>
      'Diagram comparing three parts of app privacy. First, Policy says: the developer\'s written promise. Second, Phone shows: the permissions allowed on this phone. Third, inside a dashed boundary, Still unknown: live internet traffic that Enprive cannot see. A privacy policy is a promise, not proof of behavior.';

  @override
  String get learnPermissionsFolderTitle => 'Phone permissions';

  @override
  String get learnPermissionsTitle => 'Android permissions explained';

  @override
  String get learnPermissionsSubtitle =>
      'The four Android choices & where to review them';

  @override
  String get learnPermissionsIntro =>
      'Permissions are gates that control whether an app can reach sensors and data on your phone, such as the camera, microphone, location, photos, contacts, or notifications.';

  @override
  String get learnPermissionsStep1 =>
      'Ask whether the permission fits the feature: a math quiz or reading app rarely needs your location, contacts, or camera.';

  @override
  String get learnPermissionsStep2 =>
      'Android offers up to four choices: Don\'t allow, Ask every time, Allow only while using the app, and All the time (for background location).';

  @override
  String get learnPermissionsStep3 =>
      'Start with the narrowest choice that lets the feature work, such as Ask every time or While using the app.';

  @override
  String get learnPermissionsStep4 =>
      'Open Android Settings and check Privacy Dashboard to see which apps recently accessed Camera, Microphone, or Location.';

  @override
  String get learnPermissionsStep5 =>
      'Turn permissions off anytime in App Settings, or keep Pause app activity if unused on so Android removes old permissions automatically. An allowed permission shows capability, not proof that data was sent.';

  @override
  String get learnPermissionsQuickQuestion =>
      'A math practice app asks for your camera and you aren\'t sure why. What is the best first step?';

  @override
  String get learnPermissionsQuickOption1 =>
      'Tap Don\'t allow and see if the math exercises still work';

  @override
  String get learnPermissionsQuickOption2 =>
      'Choose All the time so the popup doesn\'t come back';

  @override
  String get learnPermissionsQuickOption3 =>
      'Assume the app has already uploaded photos';

  @override
  String get learnPermissionsQuickCorrectFeedback =>
      'Right. Tapping Don\'t allow lets you check if the app works without the camera, and you can change permissions anytime in Android Settings.';

  @override
  String get learnPermissionsQuickTryAgainFeedback =>
      'Try a narrower choice first. Tap Don\'t allow to test if the feature still works, and remember an allowed permission shows capability, not proof of an upload.';

  @override
  String get learnDiagramPermLadderTitle => 'From narrowest to broadest access';

  @override
  String get learnDiagramPermDenyTitle => 'Don\'t allow';

  @override
  String get learnDiagramPermDenyDetail =>
      'Blocked: app cannot use this sensor';

  @override
  String get learnDiagramPermAskTitle => 'Ask every time';

  @override
  String get learnDiagramPermAskDetail => 'One-time access when you tap allow';

  @override
  String get learnDiagramPermWhileUsingTitle => 'While using the app';

  @override
  String get learnDiagramPermWhileUsingDetail =>
      'Only while the app is open on screen';

  @override
  String get learnDiagramPermAllTimeTitle => 'All the time';

  @override
  String get learnDiagramPermAllTimeDetail =>
      'Background access even when closed';

  @override
  String get learnDiagramPermFitNote =>
      'Does it fit? Math quiz + Camera = ask why';

  @override
  String get learnDiagramPermSemantic =>
      'Four-step Android permission ladder from narrowest to broadest access. Step 1, Don\'t allow: blocked, the app cannot use this sensor. Step 2, Ask every time: one-time access when you tap allow. Step 3, While using the app: access only while the app is open on screen. Step 4, All the time: background access even when closed, marked with a dashed border for extra caution. Bottom tip: Does it fit? A math quiz asking for the camera is a reason to ask why.';

  @override
  String get learnSharingFolderTitle => 'Ads & third parties';

  @override
  String get learnSharingTitle =>
      'Who else gets data: ads, analytics & third parties';

  @override
  String get learnSharingSubtitle =>
      'App maker vs. helpers, analytics & ad networks';

  @override
  String get learnSharingIntro =>
      'Many free apps connect to other companies behind the scenes. Knowing who receives information helps families tell the difference between running the app and tracking kids across apps.';

  @override
  String get learnSharingStep1 =>
      'First party means the app maker itself: for example, saving homework progress or quiz scores so the app works.';

  @override
  String get learnSharingStep2 =>
      'Helper companies are third parties that handle behind-the-scenes jobs like cloud storage or crash reports so bugs get fixed.';

  @override
  String get learnSharingStep3 =>
      'Analytics tools measure how screens are used, while ad networks and data brokers may use an advertising ID to show targeted ads or profile activity across apps.';

  @override
  String get learnSharingStep4 =>
      'Watch for broad phrases like \'trusted partners\' or \'business purposes,\' and check whether a policy explains how to opt out of personalized ads.';

  @override
  String get learnSharingQuickQuestion =>
      'A policy says the app shares information with \'third-party partners.\' What is the best next question to ask?';

  @override
  String get learnSharingQuickOption1 => 'Assume that means the app has no ads';

  @override
  String get learnSharingQuickOption2 =>
      'Assume every partner does the exact same job';

  @override
  String get learnSharingQuickOption3 =>
      'Check whether those partners are helpers (like hosting) or ad networks that track across apps';

  @override
  String get learnSharingQuickCorrectFeedback =>
      'Spot on. Helper services keep the app running, while ad networks and data brokers may track activity across apps.';

  @override
  String get learnSharingQuickTryAgainFeedback =>
      'Look closer at what each partner does. Not all third parties are the same: some host data or fix crashes, while others run ads or tracking.';

  @override
  String get learnDiagramThirdPartyYou => 'You';

  @override
  String get learnDiagramThirdPartyApp => 'Learning app';

  @override
  String get learnDiagramThirdPartyHosting => 'Helpers & crashes';

  @override
  String get learnDiagramThirdPartyAnalytics => 'Analytics';

  @override
  String get learnDiagramThirdPartyAds => 'Ad networks';

  @override
  String get learnDiagramThirdPartyFirstParty => 'First party';

  @override
  String get learnDiagramThirdPartyThirdParty => 'Third parties';

  @override
  String get learnDiagramThirdPartySemantic =>
      'Flow diagram showing where data from a child\'s learning app can go. You connect to the learning app, which connects with a solid line to the app maker (first party) and with dashed lines to third parties: helper and crash tools, analytics tools, and ad networks marked for extra attention.';

  @override
  String get learnEvidenceFolderTitle => 'Reading Enprive';

  @override
  String get learnEvidenceTitle => 'How to read Enprive\'s evidence';

  @override
  String get learnEvidenceSubtitle =>
      'Evidence layers, categories & honest limits';

  @override
  String get learnEvidenceIntro =>
      'Enprive separates what a privacy policy says, what your phone shows, and what stays unknown, and groups findings by topic, never as a safety grade.';

  @override
  String get learnEvidenceStep1 =>
      'Five topic categories group every finding with the same icon and color as the Review screen. Color marks the topic, never a safety score.';

  @override
  String learnEvidenceStep2(String sourceMatched) {
    return '$sourceMatched means Enprive found an exact quote word for word in the policy text you checked.';
  }

  @override
  String learnEvidenceStep3(String deviceObserved) {
    return '$deviceObserved means your phone reported a permission setting on this device: not proof that data was sent.';
  }

  @override
  String learnEvidenceStep4(String interpretation, String unverified) {
    return '$interpretation is Deni\'s plain-language explanation, while $unverified marks details Enprive could not find. Silence in a policy is never a promise.';
  }

  @override
  String learnEvidenceStep5(
    String reviewRecommended,
    String noConcern,
    String insufficientEvidence,
  ) {
    return 'Reviews end with one of three calm outcomes: $reviewRecommended, $noConcern (which is never a safety certification), or $insufficientEvidence.';
  }

  @override
  String learnEvidenceQuickQuestion(String deviceObserved) {
    return 'On a Review screen, what does \'$deviceObserved\' mean?';
  }

  @override
  String get learnEvidenceQuickOption1 =>
      'The app is certified safe for children';

  @override
  String get learnEvidenceQuickOption2 =>
      'Your phone shows this permission setting on this device: not proof that data was uploaded';

  @override
  String get learnEvidenceQuickOption3 =>
      'The app has definitely uploaded your child\'s data';

  @override
  String get learnEvidenceQuickCorrectFeedback =>
      'That\'s right. That label reflects Android\'s permission state on this device; it cannot prove uploads or certify safety.';

  @override
  String get learnEvidenceQuickTryAgainFeedback =>
      'Not quite. That label only shows what your phone reports about a permission setting: it never proves uploads and is never a safety certification.';

  @override
  String get learnDiagramEvidencePolicyDetail =>
      'Exact quote matched in the policy text';

  @override
  String get learnDiagramEvidencePhoneDetail =>
      'Phone permissions on this device';

  @override
  String get learnDiagramEvidenceDeniDetail =>
      'Plain-language explanation by Deni';

  @override
  String get learnDiagramEvidenceUnknownDetail =>
      'Silence in a policy is not a promise';

  @override
  String learnDiagramEvidenceSemantic(
    String sourceMatched,
    String deviceObserved,
    String interpretation,
    String unverified,
  ) {
    return 'Four evidence layers used on Enprive\'s Review screen: 1, $sourceMatched, an exact quote matched in the privacy policy; 2, $deviceObserved, phone permissions on this device; 3, $interpretation, Deni\'s plain-language explanation; and 4, separated by a dashed line, $unverified, because silence in a policy is not a promise.';
  }

  @override
  String get learnDiagramCategoriesTitle =>
      'Five topic categories on the Review screen';

  @override
  String get learnDiagramCategoriesNote =>
      'Color and icon mark the topic, never a safety score.';

  @override
  String learnDiagramCategoriesSemantic(
    String dataCollection,
    String sharing,
    String tracking,
    String retention,
    String parentalControls,
  ) {
    return 'Five evidence categories shown on Enprive\'s Review screen, each with its own icon and color: $dataCollection, $sharing, $tracking, $retention, and $parentalControls. Color and icon mark the topic, never a safety score.';
  }

  @override
  String get learnDataCollectionFolderTitle => 'Data apps collect';

  @override
  String get learnDataCollectionTitle => 'What Data Apps Collect';

  @override
  String get learnDataCollectionSubtitle =>
      'The difference between what you type and what runs quietly';

  @override
  String get learnDataCollectionIntro1 =>
      'Apps gather information in two ways. Some data comes from what you actively enter: your name, email, photos, voice recordings, or homework answers. Other data is collected automatically in the background, like your IP address (the address your phone uses on the internet), device identifiers, advertising ID (a code ads use to recognize your phone), crash logs, and when you open the app.';

  @override
  String get learnDataCollectionStep1 =>
      'What you type: Your name, school, email, photos, voice clips, and homework answers are data you choose to give.';

  @override
  String get learnDataCollectionStep2 =>
      'What runs quietly: The app can collect an advertising ID, device identifiers, IP address, crash reports, and usage timing without you pressing a button. Quiet collection is not automatically bad: these signals help apps run smoothly.';

  @override
  String get learnDataCollectionStep3 =>
      'Sensitive child data: Location, microphone recordings, camera photos, and biometric data like voiceprints (data about your body or voice) carry higher privacy risk for children.';

  @override
  String get learnDataCollectionStep4 =>
      'Play Store note: Google Play\'s Data Safety section is the developer\'s own description. It is a hint, not proof, and does not include data processed only on your device or kept briefly in memory.';

  @override
  String get learnDataCollectionQuizQuestion =>
      'Which of these is an example of data that runs quietly in the background?';

  @override
  String get learnDataCollectionQuizChoiceA =>
      'A photo you upload for your profile';

  @override
  String get learnDataCollectionQuizChoiceB =>
      'Your advertising ID and device identifiers';

  @override
  String get learnDataCollectionQuizChoiceC =>
      'A homework answer you type in the app';

  @override
  String get learnDataCollectionQuizFeedbackRight =>
      'Correct: advertising IDs and device identifiers are collected automatically without you typing them.';

  @override
  String get learnDataCollectionQuizFeedbackWrong =>
      'Not quite: that is data you actively enter. Data that runs quietly includes advertising IDs, device identifiers, IP address, and usage timing.';

  @override
  String get learnDataCollectionDiagramYouTypeTitle => 'What you type or give';

  @override
  String get learnDataCollectionDiagramYouTypeItem1 => 'Name, email, school';

  @override
  String get learnDataCollectionDiagramYouTypeItem2 => 'Photos and videos';

  @override
  String get learnDataCollectionDiagramYouTypeItem3 => 'Voice recordings';

  @override
  String get learnDataCollectionDiagramYouTypeItem4 => 'Homework answers';

  @override
  String get learnDataCollectionDiagramRunsQuietlyTitle => 'What runs quietly';

  @override
  String get learnDataCollectionDiagramRunsQuietlyItem1 => 'Advertising ID';

  @override
  String get learnDataCollectionDiagramRunsQuietlyItem2 => 'Device identifiers';

  @override
  String get learnDataCollectionDiagramRunsQuietlyItem3 => 'IP address';

  @override
  String get learnDataCollectionDiagramRunsQuietlyItem4 =>
      'Crash logs and usage timing';

  @override
  String get learnDataCollectionDiagramQuietNote =>
      'Quiet does not mean bad: these signals help apps run smoothly.';

  @override
  String get learnDataCollectionDiagramSemanticDescription =>
      'A split diagram showing two categories of data collection. The top card titled \"What you type or give\" lists four chips: Name email school, Photos and videos, Voice recordings, Homework answers. The bottom card titled \"What runs quietly\" lists four chips: Advertising ID, Device identifiers, IP address, Crash logs and usage timing. A small note reads \"Quiet does not mean bad: these signals help apps run smoothly.\" Deni the mascot sits below in a thinking pose.';

  @override
  String get learnDataCollectionCheckBridge =>
      'Check an app on this phone to see what data it collects.';

  @override
  String get learnDataCollectionHonestyNote =>
      'This lesson explains common data types. It does not prove what any specific app collects or sends. Only the app\'s exact policy text and your phone\'s permission settings can show that.';

  @override
  String get learnRetentionFolderTitle => 'Retention and deletion';

  @override
  String get learnRetentionTitle => 'Retention and Deletion';

  @override
  String get learnRetentionSubtitle =>
      'Uninstalling an app does not erase data already on company servers';

  @override
  String get learnRetentionIntro1 =>
      'When you delete an app from your phone, the app\'s files on your device are removed, but any data already uploaded to the company\'s servers stays there. Privacy policies should say how long they keep your data, how to ask for deletion, and what happens to backups, but many policies use vague phrases like \"as long as reasonably necessary.\"';

  @override
  String get learnRetentionStep1 =>
      'Data collected: While you use the app, your information is sent to and stored on the company\'s servers.';

  @override
  String get learnRetentionStep2 =>
      'Stored on servers: Your data can stay on company systems even after you stop using the app.';

  @override
  String get learnRetentionStep3 =>
      'Uninstall does not delete server data: Removing the app from your phone only deletes local files, not the copies on company servers.';

  @override
  String get learnRetentionStep4 =>
      'Deletion request: You can ask the company to delete your account and data; policies should say how long this takes.';

  @override
  String get learnRetentionStep5 =>
      'Unknown retention: Policies that say \"as long as needed\" or \"for business purposes\" leave the actual deletion timeline unclear.';

  @override
  String get learnRetentionQuizQuestion =>
      'What happens to your data on company servers when you uninstall an app from your phone?';

  @override
  String get learnRetentionQuizChoiceA => 'It is deleted automatically';

  @override
  String get learnRetentionQuizChoiceB =>
      'It may stay on the servers - uninstalling the app does not delete it';

  @override
  String get learnRetentionQuizChoiceC => 'It is anonymized immediately';

  @override
  String get learnRetentionQuizFeedbackRight =>
      'Correct: uninstalling only removes the app from your phone. Data on company servers may stay until you request deletion.';

  @override
  String get learnRetentionQuizFeedbackWrong =>
      'Not quite: uninstalling an app does not delete data already uploaded to company servers. You need to request account deletion.';

  @override
  String get learnRetentionDiagramCollected => 'Data collected during use';

  @override
  String get learnRetentionDiagramStored => 'Stored on company servers';

  @override
  String get learnRetentionDiagramUninstall =>
      'You uninstall the app - phone files go, server data stays';

  @override
  String get learnRetentionDiagramDeleteRequest =>
      'You request account deletion';

  @override
  String get learnRetentionDiagramUnknownTail =>
      'Unknown retention - policy says \"as long as needed\"';

  @override
  String get learnRetentionDiagramSemanticDescription =>
      'A five-step timeline showing the data lifecycle. Step 1: Data collected during use, with a database icon. Step 2: Stored on company servers, with a server icon. Step 3: You uninstall the app - phone files go, server data stays, with a smartphone icon. Step 4: You request account deletion, with a trash icon. Step 5: Unknown retention - policy says \"as long as needed,\" shown with a dashed arrow and a help circle icon. Deni the mascot stands below holding a receipt.';

  @override
  String get learnRetentionCheckBridge =>
      'Check an app on this phone to see what its policy says about retention.';

  @override
  String get learnRetentionHonestyNote =>
      'This lesson describes common retention patterns. It does not prove what any specific company actually does with your data. Only the exact policy text and a deletion request can show that.';

  @override
  String get learnUnclearPoliciesFolderTitle => 'Unclear policies';

  @override
  String get learnUnclearPoliciesTitle =>
      'Spotting Unclear Policies & Tricky Buttons';

  @override
  String get learnUnclearPoliciesSubtitle =>
      'How to recognize vague language and pressured consent screens';

  @override
  String get learnUnclearPoliciesIntro1 =>
      'Some privacy policies use fuzzy words that make it hard to know what actually happens to your data. Consent screens can also use design tricks, like a big bright \"Accept All\" button next to a tiny \"Manage Settings\" link, to push you into agreeing without reading.';

  @override
  String get learnUnclearPoliciesStep1 =>
      'Policy fog signs: Watch for open-ended phrases like \"may share with trusted partners,\" \"for business purposes,\" or \"retain as needed\": they leave the real details unspecified.';

  @override
  String get learnUnclearPoliciesStep2 =>
      'Silence is not a promise: If a policy never mentions the microphone, ads, or location, it does not guarantee the app avoids them.';

  @override
  String get learnUnclearPoliciesStep3 =>
      'Missing basics: A trustworthy policy has a clear effective date, a contact email, and one unified document: not a hidden children\'s addendum.';

  @override
  String get learnUnclearPoliciesStep4 =>
      'Pressured consent (dark patterns): Giant \"Accept All\" buttons, pre-checked marketing boxes, nagging re-prompts, and hard-to-find cancellation paths are designed to override your choice.';

  @override
  String get learnUnclearPoliciesStep5 =>
      'Balanced choice: A fair screen shows equal \"Allow\" and \"Don\'t allow\" buttons, with optional toggles unchecked by default.';

  @override
  String get learnUnclearPoliciesQuizQuestion =>
      'Which phrase in a privacy policy is a \"foggy\" signal that details are missing?';

  @override
  String get learnUnclearPoliciesQuizChoiceA =>
      'We do not sell your personal information to third parties';

  @override
  String get learnUnclearPoliciesQuizChoiceB =>
      'We may share data with trusted partners for business purposes';

  @override
  String get learnUnclearPoliciesQuizChoiceC =>
      'You can request deletion by emailing privacy@example.com';

  @override
  String get learnUnclearPoliciesQuizFeedbackRight =>
      'Correct: \"may share with trusted partners for business purposes\" is vague and does not say who the partners are or what data is shared.';

  @override
  String get learnUnclearPoliciesQuizFeedbackWrong =>
      'Not quite: that phrase is specific and actionable. Foggy phrases use open-ended language like \"may share\" or \"as needed\" without details.';

  @override
  String get learnUnclearPoliciesDiagramClearTitle => 'Clear policy sentence';

  @override
  String get learnUnclearPoliciesDiagramClearExample =>
      'We collect your name and email to create your account. We do not share this with advertisers.';

  @override
  String get learnUnclearPoliciesDiagramFoggyTitle => 'Foggy policy sentence';

  @override
  String get learnUnclearPoliciesDiagramFoggyExample =>
      'We may share your information with trusted partners for business purposes as needed.';

  @override
  String get learnUnclearPoliciesDiagramTipsTitle => 'How to spot the fog';

  @override
  String get learnUnclearPoliciesDiagramTip1 =>
      'Look for \"may,\" \"could,\" or \"as needed\": they leave the door open.';

  @override
  String get learnUnclearPoliciesDiagramTip2 =>
      'Check if the policy names the specific companies data goes to.';

  @override
  String get learnUnclearPoliciesDiagramTip3 =>
      'Silence on a topic like ads or microphone is not a promise the app avoids it.';

  @override
  String get learnUnclearPoliciesDiagramSilenceNote =>
      'Silence in a policy is not a promise.';

  @override
  String get learnUnclearPoliciesDiagramSemanticDescription =>
      'A side-by-side comparison of a clear policy sentence and a foggy one. The left card labeled \"Clear\" shows: \"We collect your name and email to create your account. We do not share this with advertisers.\" The right card labeled \"Foggy\" shows: \"We may share your information with trusted partners for business purposes as needed.\" Below, a tips card titled \"How to spot the fog\" lists three tips: Look for \"may,\" \"could,\" or \"as needed\": they leave the door open. Check if the policy names the specific companies data goes to. Silence on a topic like ads or microphone is not a promise the app avoids it. A note on the foggy card reads \"Silence in a policy is not a promise.\" Deni the mascot peeks over the cards.';

  @override
  String get learnUnclearPoliciesCheckBridge =>
      'Check an app on this phone to test its consent screen and policy clarity.';

  @override
  String get learnUnclearPoliciesHonestyNote =>
      'This lesson describes common unclear patterns. It does not prove any specific app uses dark patterns or hides data practices. Only reading the exact policy and seeing the real consent screen can show that.';

  @override
  String get learnSafeSharingFolderTitle => 'Safe sharing habits';

  @override
  String get learnSafeSharingTitle => 'Safe-Sharing Habits for Kids';

  @override
  String get learnSafeSharingSubtitle =>
      'Stop, Think, Connect - age-appropriate steps for sharing online';

  @override
  String get learnSafeSharingIntro1 =>
      'Before you post a photo, video, your name, or your location, pause and use the three steps: Stop, Think, Connect. This lesson is for reading together with a trusted adult. Younger kids (ages 5-7) ask before tapping. Older kids (8-11) use nicknames and strong passwords. Teens (12-17) manage digital footprints (the trail of things you post) and two-factor authentication (a second check, like a code, when you sign in).';

  @override
  String get learnSafeSharingStep1 =>
      'Stop: Pause before you post a photo, video, name, school, or location. Ask a trusted adult if you are not sure.';

  @override
  String get learnSafeSharingStep2 =>
      'Think: Does this reveal my school, home, or where I am right now? Did I ask my friends before sharing their photos or tagging them?';

  @override
  String get learnSafeSharingStep3 =>
      'Connect: Share only with people you trust. Keep personal details like your full name, birthday, address, and phone number private.';

  @override
  String get learnSafeSharingStep4 =>
      'The Cafeteria Test: Would I be okay if everyone at school (or my whole class) saw this photo or message? Even disappearing posts can be screenshotted and stay online permanently.';

  @override
  String get learnSafeSharingStep5 =>
      'Age 5-7: Ask a trusted adult before typing your name or tapping popups. Age 8-11: Use a nickname (not real name, birthday, and school), strong passwords, never share SMS or OTP codes (one-time codes sent by text message - never share them). Age 12-17: Review privacy settings, turn on two-factor authentication, know how to report problems.';

  @override
  String get learnSafeSharingQuizQuestion =>
      'What is the \"Cafeteria Test\" for sharing online?';

  @override
  String get learnSafeSharingQuizChoiceA =>
      'Only share things you would eat in the cafeteria';

  @override
  String get learnSafeSharingQuizChoiceB =>
      'Ask: would I be okay if everyone at school saw this photo or message?';

  @override
  String get learnSafeSharingQuizChoiceC => 'Share only during lunch break';

  @override
  String get learnSafeSharingQuizFeedbackRight =>
      'Correct: the Cafeteria Test means asking yourself if you would be comfortable with everyone seeing what you post.';

  @override
  String get learnSafeSharingQuizFeedbackWrong =>
      'Not quite: the Cafeteria Test is a mental check: would you be okay if someone showed your post to the whole cafeteria?';

  @override
  String get learnSafeSharingDiagramStop => 'Stop - pause before you post';

  @override
  String get learnSafeSharingDiagramThink =>
      'Think - does this reveal where I am or who I am with?';

  @override
  String get learnSafeSharingDiagramConnect =>
      'Connect - share with people you trust, ask an adult if unsure';

  @override
  String get learnSafeSharingDiagramCafeteriaTest =>
      'The Cafeteria Test: Would I be okay if everyone at school saw this? Even disappearing posts can be screenshotted and stay online permanently.';

  @override
  String get learnSafeSharingDiagramSemanticDescription =>
      'A four-part diagram teaching safe sharing habits. Step 1: Stop - pause before you post, with a hand icon. Step 2: Think - does this reveal where I am or who I am with, with a brain icon. Step 3: Connect - share with people you trust, ask an adult if unsure, with a users icon. Step 4: The Cafeteria Test callout asks \"Would I be okay if everyone at school saw this? Even disappearing posts can be screenshotted and stay online permanently.\" Deni the mascot stands beside the callout with a raised hand.';

  @override
  String get learnSafeSharingCheckBridge =>
      'Check an app together with a parent to see how it handles sharing.';

  @override
  String get learnSafeSharingHonestyNote =>
      'This lesson shares general safe-sharing habits. It does not guarantee any app will protect what you share. Always read the app\'s policy and use your phone\'s privacy settings.';

  @override
  String get translationDraftNotice =>
      'Some translations are AI-generated drafts and may contain mistakes. Native speakers are reviewing them.';

  @override
  String get homeQuickSettingsTitle => 'Quick Settings Companion';

  @override
  String get homeQuickSettingsSubtitle =>
      'Ask Deni about the app you\'re using anytime';

  @override
  String get appearanceSectionTitle => 'Appearance';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get quickSettingsSectionTitle => 'Connect Enprive to Quick Settings';

  @override
  String get quickSettingsSectionSubtitle =>
      'Add Enprive Check to your Android Quick Settings panel so you can ask Deni about applications without leaving what you\'re doing.';

  @override
  String get quickSettingsTileTitle => 'Enprive Check tile';

  @override
  String get quickSettingsTileSubtitle =>
      'Add Enprive Check to Quick Settings to ask Deni about the app you\'re using without searching for Enprive first.';

  @override
  String get quickSettingsStatusAdded => 'Added';

  @override
  String get quickSettingsStatusManual => 'Manual';

  @override
  String get quickSettingsStatusNotAdded => 'Not added';

  @override
  String get usageAccessStatusGranted => 'Granted';

  @override
  String get usageAccessStatusNotGranted => 'Not granted';

  @override
  String get usageAccessTitle => 'Allow Usage Access (optional)';

  @override
  String get usageAccessExplanation =>
      'Enprive uses Usage Access only when you tap Enprive Check to identify the app you were just using. This helps Deni find the correct app and its privacy information. Enprive does not continuously monitor your screen.';

  @override
  String get usageAccessManageLink => 'How to manage / revoke';

  @override
  String get usageAccessManageTitle => 'Manage or revoke Usage Access';

  @override
  String get usageAccessManageBody =>
      'Usage Access is a special Android Settings toggle (not an automatic popup). You can turn it off anytime under Android Settings -> Apps -> Special app access -> Usage access -> enprive. Deni remains usable without it via manual app selection.';

  @override
  String get openDeniCompanionTitle => 'Open Deni Companion';

  @override
  String get openDeniCompanionSubtitle =>
      'Check a recent or selected app\'s permissions without Quick Settings.';

  @override
  String get btnGotIt => 'Got it';

  @override
  String get quickSettingsReadyDialogTitle =>
      'Enprive Check is ready in Quick Settings';

  @override
  String get quickSettingsReadyDialogBody =>
      'Swipe down twice from the top of your screen and tap \"Enprive Check\" anytime you want Deni to explain an app\'s permissions.';

  @override
  String get quickSettingsManualDialogTitle => 'Add Enprive Check manually';

  @override
  String get quickSettingsManualDialogBody =>
      '1. Swipe down twice from the top of your Android screen to open Quick Settings.\n2. Tap the Edit (pencil) button.\n3. Find \"Enprive Check\" and drag it into your active Quick Settings tiles.';

  @override
  String get quickSettingsSnackAdded =>
      'Enprive Check added to your Quick Settings tray.';

  @override
  String get quickSettingsSnackAlreadyAdded =>
      'Enprive Check is already in your Quick Settings tray.';

  @override
  String get quickSettingsSnackDeclined =>
      'Request dismissed. Enprive won\'t ask again unless you choose Edit in Quick Settings.';

  @override
  String get quickSettingsSnackManual =>
      'Swipe down Quick Settings, tap Edit, and drag Enprive Check into your tiles.';

  @override
  String get quickSettingsSnackUnavailable =>
      'System prompt unavailable here; you can drag Enprive Check manually from Quick Settings Edit.';

  @override
  String get usageAccessOpenFailedSnack =>
      'Could not open Usage Access Settings on this device.';

  @override
  String get companionTitle => 'Deni: Enprive Companion';

  @override
  String get companionSubtitle =>
      'Ask Deni about an app\'s permissions and what its privacy policy says.';

  @override
  String get companionTooltipReturnToPrev => 'Return to previous app';

  @override
  String get companionTooltipBack => 'Back';

  @override
  String get companionLockedBadge => 'LOCK SCREEN PROTECTED';

  @override
  String get companionLockedTitle => 'Unlock your phone to continue';

  @override
  String get companionLockedBody =>
      'Enprive hides app names, declared permissions, and review evidence while the device is locked.';

  @override
  String get companionCheckUnlockBtn => 'Check unlock state';

  @override
  String get companionCheckingAppHeadline =>
      'Checking which app you were using…';

  @override
  String get companionCheckingAppSubtitle =>
      'Checking once on this phone without watching your screen.';

  @override
  String get companionGeneralGuideHeadline =>
      'General Android permission guide';

  @override
  String get companionGeneralGuideSubtitle =>
      'No app selected. Enprive explains Android permissions using local guidance only.';

  @override
  String companionLookingAtHeadline(String appName) {
    return 'You\'re looking at $appName.';
  }

  @override
  String get companionLookingAtSubtitle =>
      'Permissions listed below come from the app on your phone: Android still controls whichever popup is on screen.';

  @override
  String get companionThisAppFallback => 'this app';

  @override
  String companionSawAppAgo(String appName, int seconds) {
    return 'We saw $appName ${seconds}s ago. Is this correct?';
  }

  @override
  String companionThinkUsingApp(String appName) {
    return 'We think you\'re using $appName. Is this correct?';
  }

  @override
  String companionAppIdLine(String packageName) {
    return 'App ID: $packageName';
  }

  @override
  String companionConfirmAppBtn(String appName) {
    return 'Confirm · $appName';
  }

  @override
  String get companionChooseAnotherAppBtn => 'Choose another app';

  @override
  String get companionWithoutAppContextBtn => 'Without app context';

  @override
  String get companionMultipleAppsTitle => 'Multiple apps were active just now';

  @override
  String get companionMultipleAppsPrompt =>
      'Confirm which application you want to inspect:';

  @override
  String companionSecondsAgo(int seconds) {
    return '${seconds}s ago';
  }

  @override
  String get companionSelectAppTitle => 'Select the app you want to check';

  @override
  String get companionSelectAppBody =>
      'Choose the application manually from installed apps, or continue without app context.';

  @override
  String get companionChooseAppManuallyBtn => 'Choose app manually';

  @override
  String get companionOpenUsageAccessBtn => 'Open Usage Access Settings';

  @override
  String get companionContinueWithoutAppBtn => 'Continue without app context';

  @override
  String get companionAddTileBtn => 'Add Enprive Check tile';

  @override
  String get companionContinuingWithoutApp => 'Continuing without app context';

  @override
  String get companionSwitchAppBtn => 'Switch app';

  @override
  String get companionPermissionsReadLocally =>
      'Permissions shown below are read directly from your phone.';

  @override
  String get companionPickPermissionType => 'Pick a permission type to explore';

  @override
  String get companionPickAppBtn => 'Pick an app';

  @override
  String get companionCouldNotReadPermsTitle =>
      'Couldn\'t read app permissions';

  @override
  String get companionCouldNotReadPermsBody =>
      'Android prevented inspecting this app\'s permissions.';

  @override
  String get companionUnsurePermBtn => 'I\'m not sure which permission';

  @override
  String get companionWhichPermissionPrompt =>
      'Which permission would you like to understand?';

  @override
  String get companionPermissionsListDisclaimer =>
      'These are permissions the app lists on your phone, not necessarily the popup on your screen right now.';

  @override
  String get companionNoSensitivePermsMsg =>
      'This app doesn\'t ask for any sensitive permissions on your phone.';

  @override
  String get companionGuidedMatchTitle =>
      'Match what the popup on your screen asked for';

  @override
  String get companionGuidedMatchSubtitle =>
      'Enprive cannot read your current Android prompt directly. Choose the wording closest to what appeared on screen:';

  @override
  String get companionSection1Title => '1. What this permission means';

  @override
  String get companionSection2Title => '2. What the app asks for on your phone';

  @override
  String get companionSection3Title => '3. What its privacy policy says';

  @override
  String get companionSection4Title => '4. Why this might relate to a feature';

  @override
  String get companionSection4Fallback =>
      'No verified developer feature explanation found. Describe below what feature you were trying to use if you want Deni to check relevance.';

  @override
  String get companionSection5Title => '5. What remains unknown';

  @override
  String get companionSection6Title => '6. Questions you can ask Deni';

  @override
  String get companionAddPolicyBtn => 'Add privacy policy';

  @override
  String get companionCheckUpdatedPolicyBtn => 'Check updated privacy policy';

  @override
  String companionVerifyPolicyTitle(String appName) {
    return 'Verify policy for $appName';
  }

  @override
  String get companionFeatureFieldLabel => 'Feature you were using (optional)';

  @override
  String get companionFeatureFieldHint =>
      'e.g., scanning a QR code, recording voice practice';

  @override
  String get companionQuestionFieldLabel => 'Ask Deni a question';

  @override
  String get companionQuestionFieldHint =>
      'What happens if I deny this permission?';

  @override
  String get companionReceiptSavedTitle => 'Saved in Enprive Receipts';

  @override
  String get companionReceiptUnsavedTitle => 'Review not saved to Enprive yet';

  @override
  String get companionReceiptSavedBody =>
      'Stored locally in your Enprive Receipts archive.';

  @override
  String get companionReceiptUpdatedUnsavedBody =>
      'Updated policy review kept in this session only. Leaving Companion discards this draft and keeps your saved receipt unchanged.';

  @override
  String get companionReceiptUnsavedBody =>
      'Kept in this session only. Leaving Companion will discard it unless you save it.';

  @override
  String get companionSaveReceiptBtn => 'Save receipt to Enprive';

  @override
  String get companionSaveReceiptFailed =>
      'Could not save receipt. Kept in this session: try again.';

  @override
  String get companionSavedLocalReceiptsSnack => 'Saved to local Receipts.';

  @override
  String companionDoneReturnToApp(String appName) {
    return 'Done · Return to $appName';
  }

  @override
  String get companionDoneReturnToPrev => 'Done · Return to previous app';

  @override
  String get companionOpenFullAppBtn => 'Open full Enprive app';

  @override
  String get companionCloudTimeoutSnack =>
      'Cloud analysis took too long and was stopped before completing.';

  @override
  String get companionAnalysisCancelledSnack => 'Analysis cancelled.';

  @override
  String get companionCloudAnswerTimeoutSnack =>
      'Cloud answer timed out cleanly.';

  @override
  String get companionQuestionCancelledSnack => 'Question cancelled.';

  @override
  String get companionTileAddedSnack =>
      'Enprive Check added to Android Quick Settings.';

  @override
  String get companionTileAlreadyAddedSnack =>
      'Enprive Check is already in your Quick Settings.';

  @override
  String get companionTileDeclinedSnack =>
      'Tile request dismissed. You can add it anytime from Settings or Quick Settings Edit.';

  @override
  String get companionTileManualSnack =>
      'Swipe down Quick Settings twice, tap Edit, and drag Enprive Check into your tiles.';

  @override
  String get companionTileUnavailableSnack =>
      'Android could not show the Quick Settings prompt on this device. You can drag Enprive Check manually from Quick Settings Edit.';

  @override
  String get companionUsageOptionalReason =>
      'Usage Access is optional. You can choose an app manually or allow Usage Access for one-tap identification.';

  @override
  String get companionPermPreciseLocation => 'Precise location';

  @override
  String get companionPermBackgroundLocation => 'Background location';

  @override
  String get companionPermCamera => 'Camera';

  @override
  String get companionPermMicrophone => 'Microphone';

  @override
  String get companionPermAdId => 'Google Advertising ID';

  @override
  String companionPermDeclaredBy(String permission, String appName) {
    return 'Android permission ($permission) declared by $appName.';
  }

  @override
  String get companionPermStatusAdId => 'Listed by app · Ad ID';

  @override
  String get companionPermStatusAllowed => 'Listed by app · Allowed';

  @override
  String get companionPermStatusNotAllowed => 'Listed by app · Not allowed';

  @override
  String get guidedCatLocation => 'Location';

  @override
  String get guidedCatContacts => 'Contacts';

  @override
  String get guidedCatPhotosMedia => 'Photos and media';

  @override
  String get guidedCatNotifications => 'Notifications';

  @override
  String get guidedCatNearbyDevices => 'Nearby devices';

  @override
  String get guidedCatCalendar => 'Calendar';

  @override
  String get guidedCatPhone => 'Phone';

  @override
  String get guidedCatSms => 'SMS';

  @override
  String get companionFallbackUsageNotEnabled =>
      'Usage Access has not been enabled in Android Settings.';

  @override
  String get companionFallbackUsageUnavailable =>
      'Android UsageStatsManager is unavailable.';

  @override
  String get companionFallbackTransientUi =>
      'Only Android system or permission prompt UI appeared in recent usage events; choose the app manually.';

  @override
  String get companionFallbackVisibilityRestricted =>
      'The most recently active app cannot be inspected under Android package visibility restrictions. Please choose an app from the list or paste its policy.';

  @override
  String get companionFallbackUnlockRequired =>
      'Unlock your device before viewing app context.';

  @override
  String get consentReasonPolicyTooDetailed =>
      'This policy is too detailed for on-device AI processing.';

  @override
  String get consentReasonExcerptTooDetailed =>
      'This finding excerpt is too detailed for on-device AI processing.';

  @override
  String get consentReasonOnDeviceUnavailable =>
      'On-device AI is unavailable on this phone right now.';

  @override
  String get consentReasonOnDeviceCannotAnswer =>
      'On-device AI could not answer from this device right now.';

  @override
  String get consentReasonVoiceTooLong =>
      'These verified findings exceed on-device summary limits. You can use the offline summary now or send the redacted findings to Cloud AI once.';

  @override
  String get consentReasonVoiceUnavailable =>
      'On-device AI is unavailable on this phone right now. Showing Enprive\'s offline plain-language summary.';

  @override
  String get consentReasonVoiceTimedOut =>
      'On-device summary timed out. Showing Enprive\'s offline plain-language summary.';

  @override
  String get unsavedExitTitle => 'Save this privacy review?';

  @override
  String get unsavedExitModifiedBody =>
      'Unsaved reviews are discarded when you close this screen, so nothing is stored on your phone without your choice. Your original saved receipt will remain unchanged.';

  @override
  String get unsavedExitDraftBody =>
      'Unsaved reviews are discarded when you close this screen, so nothing is stored on your phone without your choice.';

  @override
  String get unsavedExitDiscardBtn => 'Discard without saving';

  @override
  String get unsavedExitContinueBtn => 'Continue reviewing';

  @override
  String updatePrivacyPolicyForTitle(String title) {
    return 'Update privacy policy for $title';
  }

  @override
  String get reviewSaveFailedError =>
      'Could not save receipt. Your review draft is still open.';

  @override
  String get reviewRemovedFromReceiptsSnack => 'Removed from saved receipts.';

  @override
  String get reviewRemoveFailedSnack => 'Could not remove saved receipt.';

  @override
  String get reviewModifiedDraftTitle => 'New draft from saved receipt';

  @override
  String get reviewModifiedDraftBody =>
      'Save to Receipts to keep this updated review: your original saved receipt remains unchanged.';

  @override
  String get btnRetrySave => 'Retry save';

  @override
  String get sourceKindUrl => 'Public web link';

  @override
  String get sourceKindPdf => 'Local PDF file';

  @override
  String get sourceKindDocx => 'Local Word (DOCX) file';

  @override
  String get sourceKindTextFile => 'Local text file';

  @override
  String get sourceKindSharedText => 'Shared text';

  @override
  String get sourceKindSelectedText => 'Selected text';

  @override
  String get sourceKindPhonePermissions => 'Phone permissions';

  @override
  String get sourceKindPastedText => 'Pasted text';

  @override
  String get extractionStatusExtracted => 'Read on this phone';

  @override
  String get extractionStatusNone => 'Provided on this phone';

  @override
  String get extractionStatusUnsupported => 'Unsupported file type';

  @override
  String get extractionStatusTooLarge => 'File too large';

  @override
  String get extractionStatusEmpty => 'No readable text';

  @override
  String get extractionStatusReadError => 'Could not read file';

  @override
  String get extractionStatusPasswordProtected => 'Password-protected';

  @override
  String get extractionStatusPermissionDenied => 'Permission denied';

  @override
  String get extractionStatusCancelled => 'Cancelled';

  @override
  String advancedDetailsCheckedAt(String timestamp) {
    return 'Checked at: $timestamp';
  }

  @override
  String advancedDetailsCanonicalUrl(String url) {
    return 'Canonical URL: $url';
  }

  @override
  String advancedDetailsRedirectedFrom(String url) {
    return 'Redirected from: $url';
  }

  @override
  String advancedDetailsFileLine(String filename) {
    return 'File: $filename';
  }

  @override
  String advancedDetailsStatusSuffix(String status) {
    return 'Status: $status';
  }

  @override
  String advancedDetailsSha256Hash(String hash) {
    return 'SHA-256 source hash: $hash';
  }

  @override
  String get semanticsPrimaryNavigation => 'Primary navigation';

  @override
  String semanticsProcessingLocation(String label) {
    return 'Processing location: $label';
  }

  @override
  String get semanticsDeniMascot => 'Deni, your privacy guide';

  @override
  String get quoteCollapsibleDefaultHeader => 'Exact Policy Excerpt';

  @override
  String get askMakerCardTitle => 'Ask the app maker';

  @override
  String get askMakerCardSubtitle =>
      'Draft a polite message with the exact policy quotes Enprive found.';

  @override
  String get askMakerBtnOpen => 'Write a message';

  @override
  String get askMakerSingleFindingBtn => 'Ask the app maker about this quote';

  @override
  String get askMakerSheetTitle => 'Ask the app maker';

  @override
  String askMakerQuotesUsedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Based on $count verified quotes',
      one: 'Based on 1 verified quote',
    );
    return '$_temp0';
  }

  @override
  String get askMakerEmailFieldLabel => 'Developer email (optional)';

  @override
  String get askMakerEmailFoundHint => 'Found in the policy text';

  @override
  String get askMakerEmailEmptyHint =>
      'Add an email address, or leave blank to choose in your email app';

  @override
  String get askMakerSubjectFieldLabel => 'Subject';

  @override
  String askMakerDefaultSubject(String appName) {
    return 'Privacy questions about $appName';
  }

  @override
  String get askMakerBodyFieldLabel => 'Your message (you can edit any part)';

  @override
  String get askMakerResetDraftBtn => 'Reset draft';

  @override
  String get askMakerPolishWithCloudBtn => 'Polish questions with cloud AI';

  @override
  String get askMakerPolishingStatus => 'Polishing questions...';

  @override
  String get askMakerConsentTitle => 'Polish questions with cloud AI?';

  @override
  String get askMakerConsentDisclosure =>
      'To polish these questions in the cloud, Enprive will send only the verified policy quotes shown above (with personal details hidden) for this one request. Your edits, email addresses, apps, and phone permissions are never sent.';

  @override
  String get askMakerSelfSendNotice =>
      'Enprive never sends messages for you. You review and send this yourself.';

  @override
  String get askMakerBtnCopy => 'Copy';

  @override
  String get askMakerBtnShare => 'Share';

  @override
  String get askMakerBtnEmail => 'Open in email app';

  @override
  String get askMakerCopiedSnack => 'Message copied to clipboard.';

  @override
  String get askMakerNoEmailAppSnack =>
      'No email app was found on this phone. Your message was copied to the clipboard instead.';

  @override
  String get askMakerShareUnavailableSnack =>
      'Could not open the share sheet on this phone. Your message was copied to the clipboard instead.';

  @override
  String get askMakerCloudFallbackSnack =>
      'Cloud polish was unavailable. Keeping your offline draft.';

  @override
  String get askMakerReplaceEditsTitle => 'Replace your edits?';

  @override
  String get askMakerReplaceEditsBody =>
      'You edited this message. Polishing with cloud AI will update the questions while keeping the exact policy quotes.';

  @override
  String get askMakerReplaceEditsConfirm => 'Update draft';

  @override
  String askMakerTemplateGreeting(String appName) {
    return 'Hello $appName team,';
  }

  @override
  String get askMakerTemplateIntro =>
      'I am reviewing your app for a child and have a few questions about your privacy policy:';

  @override
  String get askMakerTemplateQuotePrefix => 'Your policy says:';

  @override
  String get askMakerTemplateQuestionPrefix => 'Question:';

  @override
  String get askMakerTemplateClosing =>
      'Thank you for helping parents and teachers understand how your app handles children\'s data.';

  @override
  String get askMakerQuestionSharing =>
      'Which specific third-party partners receive this data, and can I turn off external sharing or advertising identifiers for a child\'s account?';

  @override
  String get askMakerQuestionTracking =>
      'Does the app work for a child if location access is turned off, and how long are location records kept?';

  @override
  String get askMakerQuestionRetention =>
      'Can we opt out of having a child\'s recordings kept or used for model training, and how can a parent or teacher request full deletion?';

  @override
  String get askMakerQuestionDataCollection =>
      'Which app features require this information, and is it linked to a child\'s profile across sessions?';

  @override
  String get askMakerQuestionParentalConsent =>
      'Which core learning or kid features remain available when optional permissions are turned off?';

  @override
  String get askMakerPhonePermSectionTitle =>
      'Phone permission question (seen on this phone, not in the policy text)';

  @override
  String askMakerPhonePermQuestion(String permissions) {
    return 'On this Android phone, the app requests $permissions, which I did not see explained in your privacy policy. Why does the app ask for this, and can a child use the app without allowing it?';
  }

  @override
  String learnVideoTitle(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconds',
      one: '1 second',
    );
    return 'Watch this lesson ($_temp0)';
  }

  @override
  String get learnVideoNote =>
      'Opens YouTube. Nothing is loaded until you tap.';

  @override
  String get learnVideoButton => 'Watch on YouTube';

  @override
  String get learnVideoOpenFailed =>
      'Could not open the video. Check that you have a browser or the YouTube app, then try again.';

  @override
  String get watchAppsSettingTitle => 'Watch my checked apps for changes';

  @override
  String get watchAppsSettingSubtitle =>
      'Check saved apps on this phone about once a day and whenever you open Enprive, and alert you when an update asks for new permissions.';

  @override
  String get watchAppsNotifPrimeTitle =>
      'Get a quiet alert if this app changes?';

  @override
  String get watchAppsNotifPrimeBody =>
      'Enprive can check your saved apps on this phone about once a day and tell you if an update asks for a new permission like Location, Camera, or Microphone. Nothing leaves your phone.';

  @override
  String get watchAppsNotifPrimeAllowBtn => 'Turn on alerts';

  @override
  String get watchAppsNotifPrimeSkipBtn => 'Keep in-app alerts only';

  @override
  String get changeAlertNotifChannelName => 'App permission changes';

  @override
  String get changeAlertNotifChannelDesc =>
      'Alerts when a saved app on this phone asks for a new sensitive permission';

  @override
  String changeAlertNotifTitle(String appName) {
    return '$appName permissions changed';
  }

  @override
  String changeAlertNotifSingleAskedBody(
    String appName,
    String permissionName,
  ) {
    return '$appName now asks for $permissionName. Review?';
  }

  @override
  String changeAlertNotifSingleAllowedBody(
    String permissionName,
    String appName,
  ) {
    return '$permissionName is now allowed for $appName. Review?';
  }

  @override
  String changeAlertNotifMultipleBody(
    String appName,
    int count,
    String permissionName,
  ) {
    return '$appName now asks for $count new permissions, including $permissionName. Review?';
  }

  @override
  String changeAlertBannerTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count checked apps changed on this phone',
      one: '1 checked app changed on this phone',
    );
    return '$_temp0';
  }

  @override
  String changeAlertBannerSingleAsked(String appName, String permissionName) {
    return '$appName now asks for $permissionName.';
  }

  @override
  String changeAlertBannerSingleAllowed(String permissionName, String appName) {
    return '$permissionName is now allowed for $appName.';
  }

  @override
  String changeAlertBannerMultiple(
    String appName,
    int count,
    String permissionName,
  ) {
    return '$appName has $count permission changes, including $permissionName.';
  }

  @override
  String get changeAlertCardChip => 'Permissions changed';

  @override
  String get changeAlertBtnViewChanges => 'What changed';

  @override
  String whatChangedSheetTitle(String appName) {
    return 'What changed in $appName';
  }

  @override
  String whatChangedVersionLine(String oldVersion, String newVersion) {
    return 'Updated from $oldVersion to $newVersion';
  }

  @override
  String get whatChangedBeforeLabel => 'When you saved this check';

  @override
  String get whatChangedNowLabel => 'Now on this phone';

  @override
  String get whatChangedStateNotRequested => 'Not asked for by the app';

  @override
  String get whatChangedStateRequestedNotAllowed =>
      'Asked for by the app (currently not allowed)';

  @override
  String get whatChangedStateAllowed => 'Allowed on this phone';

  @override
  String get whatChangedWhatItAllowsLabel => 'What this permission allows';

  @override
  String whatChangedNewPermissionHeader(String permissionName) {
    return 'New permission: $permissionName';
  }

  @override
  String whatChangedNewlyAllowedHeader(String permissionName) {
    return 'Newly allowed: $permissionName';
  }

  @override
  String whatChangedRemovedNote(String permissions) {
    return 'No longer asked for by this app: $permissions';
  }

  @override
  String get whatChangedCalibratedNotice =>
      'Your phone shows whether this permission is requested or allowed. It does not prove whether the app actually accessed or sent data.';

  @override
  String get whatChangedBtnReviewApp => 'Review this app';

  @override
  String get whatChangedBtnMarkSeen => 'Mark as seen';

  @override
  String whatChangedMarkedSeenSnack(String appName) {
    return 'Updated saved baseline for $appName.';
  }

  @override
  String get learnChildrensPrivacyFolderTitle => 'Children\'s accounts';

  @override
  String get learnChildrensPrivacyTitle =>
      'Children\'s Accounts and Privacy Protections';

  @override
  String get learnChildrensPrivacySubtitle =>
      'Four key questions families and teachers check for kids\' apps';

  @override
  String get learnChildrensPrivacyIntro =>
      'Children deserve extra privacy care as they grow, and the job of protecting them belongs to app makers and adults, not kids tapping \"Agree.\" Age rules vary by country, so families and teachers worldwide look for four core protections in apps children use.';

  @override
  String get learnChildrensPrivacyStep1 =>
      'Age and parent permission: Check whether the app asks a parent or guardian before creating a child\'s account or sharing data outside the app. Age limits differ by country (often 13, 16, or 18).';

  @override
  String get learnChildrensPrivacyStep2 =>
      'Private by default: Look for settings that start out private for children, with location sharing, public profiles, and ad profiling turned off unless an adult chooses otherwise.';

  @override
  String get learnChildrensPrivacyStep3 =>
      'Minimal data and clear deletion: A child\'s learning app should ask only for what it needs to work and explain how a parent can review or delete the child\'s data.';

  @override
  String get learnChildrensPrivacyStep4 =>
      'Separate child and adult profiles: When a child uses a parent\'s phone or account, apps may treat them like an adult. Use child accounts or supervised profiles when available.';

  @override
  String get learnChildrensPrivacyStep5 =>
      'Informational guide only: Enprive shows what a privacy policy says and what permissions are on this phone. It is not legal advice and cannot certify that an app follows any country\'s law.';

  @override
  String get learnChildrensPrivacyQuizQuestion =>
      'What is the best thing to check first when setting up a learning app for a child?';

  @override
  String get learnChildrensPrivacyQuizChoiceA =>
      'Whether the app has a bright cartoon icon';

  @override
  String get learnChildrensPrivacyQuizChoiceB =>
      'Whether parent permission, private defaults, and data deletion are clearly explained';

  @override
  String get learnChildrensPrivacyQuizChoiceC =>
      'Whether the app is free to download in the app store';

  @override
  String get learnChildrensPrivacyQuizFeedbackRight =>
      'Correct: checking parent permission, private defaults, and deletion steps shows how the app says it treats children\'s data.';

  @override
  String get learnChildrensPrivacyQuizFeedbackWrong =>
      'Not quite: icons and free downloads do not tell you how a child\'s data is handled. Check parent permission, private defaults, and deletion steps instead.';

  @override
  String get learnChildrensPrivacyDiagramPillar1Title =>
      'Age & parent permission';

  @override
  String get learnChildrensPrivacyDiagramPillar1Detail =>
      'Age rules vary by country (often 13 to 18). Look for clear parent approval steps.';

  @override
  String get learnChildrensPrivacyDiagramPillar2Title => 'Private by default';

  @override
  String get learnChildrensPrivacyDiagramPillar2Detail =>
      'Location sharing, public profiles, and ad tracking should start turned off.';

  @override
  String get learnChildrensPrivacyDiagramPillar3Title => 'Minimal data';

  @override
  String get learnChildrensPrivacyDiagramPillar3Detail =>
      'Ask only for what the learning activity genuinely needs.';

  @override
  String get learnChildrensPrivacyDiagramPillar4Title => 'View & delete';

  @override
  String get learnChildrensPrivacyDiagramPillar4Detail =>
      'Parents should have a clear way to review, turn off, or erase data.';

  @override
  String get learnChildrensPrivacyDiagramDisclaimer =>
      'Questions families ask worldwide: rules vary by country, and this is not legal advice.';

  @override
  String get learnChildrensPrivacyDiagramSemantic =>
      'A four-pillar diagram of privacy questions for children\'s apps. 1: Age and parent permission, age rules vary by country and look for clear parent approval steps. 2: Private by default, location sharing, public profiles, and ad tracking should start turned off. 3: Minimal data, ask only for what the learning activity genuinely needs. 4: View and delete, parents should have a clear way to review, turn off, or erase data. Below, Deni raises a hand beside a note: Questions families ask worldwide: rules vary by country, and this is not legal advice.';

  @override
  String get learnSensorsLocationFolderTitle => 'Location, mic & camera';

  @override
  String get learnSensorsLocationTitle => 'Location, Camera, and Microphone';

  @override
  String get learnSensorsLocationSubtitle =>
      'How sensitive phone sensors work and how to keep them tight';

  @override
  String get learnSensorsLocationIntro =>
      'Your phone\'s location, microphone, and camera can reveal where a child is, what they look like, and what is said at home or in class. Learning apps sometimes need one of these for a real feature, like scanning homework or reading aloud, so it helps to check each one carefully.';

  @override
  String get learnSensorsLocationStep1 =>
      'Location (approximate vs. precise): Android lets you choose \"Approximate\" (general neighborhood) instead of \"Precise\" (exact building), and \"Only while using\" instead of \"All the time.\"';

  @override
  String get learnSensorsLocationStep2 =>
      'Microphone: Reading or language apps may need the mic during speaking practice, while a silent quiz usually does not. Watch for Android\'s green dot at the top of the screen when the mic is active.';

  @override
  String get learnSensorsLocationStep3 =>
      'Camera and photos: A camera permission may help scan a worksheet, but check the policy to see whether photos stay on your phone or get uploaded. Photos can also carry hidden location details.';

  @override
  String get learnSensorsLocationStep4 =>
      'Check recent use anytime: Open Android Settings and view Privacy Dashboard to see which apps used location, camera, or mic recently, and turn off any you do not need.';

  @override
  String get learnSensorsLocationStep5 =>
      'Capability is not proof: Seeing a permission turned on in Enprive shows what the app can reach on this phone. It does not prove the app recorded audio, took photos, or sent your location.';

  @override
  String get learnSensorsLocationQuizQuestion =>
      'A local library or weather app asks for location. Which choice usually gives the most privacy while still working?';

  @override
  String get learnSensorsLocationQuizChoiceA =>
      'Allow all the time with precise location';

  @override
  String get learnSensorsLocationQuizChoiceB =>
      'Turn on camera and microphone too just in case';

  @override
  String get learnSensorsLocationQuizChoiceC =>
      'Approximate location, allowed only while using the app';

  @override
  String get learnSensorsLocationQuizFeedbackRight =>
      'Correct: approximate location while using the app shares only a general area and stops when you close the app.';

  @override
  String get learnSensorsLocationQuizFeedbackWrong =>
      'Not quite: most everyday apps do not need your exact street or background tracking. Start with approximate location only while using the app.';

  @override
  String get learnSensorsLocationDiagramLocTitle => 'Location';

  @override
  String get learnSensorsLocationDiagramLocSafer =>
      'Prefer approximate, only while using';

  @override
  String get learnSensorsLocationDiagramLocWatch =>
      'Ask why if it wants \"All the time\"';

  @override
  String get learnSensorsLocationDiagramMicTitle => 'Microphone';

  @override
  String get learnSensorsLocationDiagramMicSafer =>
      'Allow only for voice or speaking tasks';

  @override
  String get learnSensorsLocationDiagramMicWatch =>
      'Watch for Android\'s green active dot';

  @override
  String get learnSensorsLocationDiagramCamTitle => 'Camera';

  @override
  String get learnSensorsLocationDiagramCamSafer =>
      'Allow only for scanning or photo tasks';

  @override
  String get learnSensorsLocationDiagramCamWatch =>
      'Check if photos stay on phone or upload';

  @override
  String get learnSensorsLocationDiagramHonestyNote =>
      'A turned-on permission shows what an app can reach, not proof that it recorded or sent data.';

  @override
  String get learnSensorsLocationDiagramSemantic =>
      'A three-sensor guide for Location, Microphone, and Camera. Location: prefer approximate only while using, and ask why if it wants all the time. Microphone: allow only for voice or speaking tasks, and watch for Android\'s green active dot. Camera: allow only for scanning or photo tasks, and check if photos stay on phone or upload. Below, Deni points beside a note: A turned-on permission shows what an app can reach, not proof that it recorded or sent data.';

  @override
  String get learnAskMakerFolderTitle => 'Ask the app maker';

  @override
  String get learnAskMakerTitle => 'Asking an App Maker a Question';

  @override
  String get learnAskMakerSubtitle =>
      'How to turn a policy quote or permission into a clear question';

  @override
  String get learnAskMakerIntro =>
      'When a privacy policy is vague or an app asks for a surprising permission, you do not have to guess. Writing a short, polite question based on the exact words you checked is one of the best ways to get clear answers before a child uses an app.';

  @override
  String get learnAskMakerStep1 =>
      'Start with real evidence: Copy the exact sentence from the privacy policy or name the phone permission you saw on this device so the app maker knows what you are asking about.';

  @override
  String get learnAskMakerStep2 =>
      'Ask specific questions: Ask who receives the data, how long it is kept, how to delete a child\'s account, or whether learning features still work if an optional permission is turned off.';

  @override
  String get learnAskMakerStep3 =>
      'Leave out private details: Never include a child\'s full name, school, birthday, home address, or photos when emailing an app maker.';

  @override
  String get learnAskMakerStep4 =>
      'You review and send it yourself: Enprive can help draft a polite note from the policy text you checked, but it never sends messages for you. Save any reply alongside your receipt.';

  @override
  String get learnAskMakerStep5 =>
      'Check again if the policy changes: If the reply is still unclear or the app updates its policy later, review the new text, tighten phone permissions, or stop using the app and request deletion.';

  @override
  String get learnAskMakerQuizQuestion =>
      'When you email an app maker to ask about a vague privacy clause, what should you include?';

  @override
  String get learnAskMakerQuizChoiceA =>
      'Your child\'s full name, school, and birthday so they can look up the account';

  @override
  String get learnAskMakerQuizChoiceB =>
      'The exact policy quote or permission and a short, specific question, without private child details';

  @override
  String get learnAskMakerQuizChoiceC =>
      'A list of every other app installed on your phone';

  @override
  String get learnAskMakerQuizFeedbackRight =>
      'Correct: quoting the exact line and asking a specific question gets clearer answers while keeping your child\'s personal details private.';

  @override
  String get learnAskMakerQuizFeedbackWrong =>
      'Not quite: never share a child\'s private details or other installed apps. Quote the exact policy line or permission and ask one clear question.';

  @override
  String get learnAskMakerDiagramStep1Title => 'Start with evidence';

  @override
  String get learnAskMakerDiagramStep1Detail =>
      'Point to the exact policy quote or phone permission you saw.';

  @override
  String get learnAskMakerDiagramStep2Title => 'Ask a clear question';

  @override
  String get learnAskMakerDiagramStep2Detail =>
      'Ask who gets data, how long it stays, or how to delete it.';

  @override
  String get learnAskMakerDiagramStep3Title => 'Review and send yourself';

  @override
  String get learnAskMakerDiagramStep3Detail =>
      'Enprive helps draft it, never sends it for you. Keep the reply.';

  @override
  String get learnAskMakerDiagramLeaveOutTitle =>
      'Leave out private child details';

  @override
  String get learnAskMakerDiagramLeaveOutDetail =>
      'Do not include a child\'s full name, school, birthday, or photos in your message.';

  @override
  String get learnAskMakerDiagramHonestyNote =>
      'A company\'s reply is their statement, not proof of what the app sends.';

  @override
  String get learnAskMakerDiagramSemantic =>
      'A three-step guide for asking an app maker a question. Step 1: Start with evidence, point to the exact policy quote or phone permission you saw. Step 2: Ask a clear question, ask who gets data, how long it stays, or how to delete it. Step 3: Review and send yourself, Enprive helps draft it and never sends it for you, keep the reply. A dashed reminder box says: Leave out private child details, do not include a child\'s full name, school, birthday, or photos in your message. Below, Deni holds a receipt beside a note: A company\'s reply is their statement, not proof of what the app sends.';

  @override
  String get onDeviceAiStatusLabel => 'On-device AI';

  @override
  String get onDeviceAiStatusChecking => 'Checking...';

  @override
  String get onDeviceAiStatusReady => 'Ready on this phone';

  @override
  String get onDeviceAiStatusDownloadable =>
      'Ready to download on Wi-Fi, using the offline scanner for now';

  @override
  String get onDeviceAiStatusDownloading =>
      'Downloading the on-device model...';

  @override
  String onDeviceAiStatusDownloadingPercent(int percent) {
    return 'Downloading the on-device model, $percent%';
  }

  @override
  String get onDeviceAiStatusUnsupported =>
      'Not supported on this phone, using the offline scanner';

  @override
  String get onDeviceAiStatusError =>
      'Could not check right now, using the offline scanner';

  @override
  String get onDeviceAiStatusExplanation =>
      'Enprive always checks policies on your phone first and never uses the cloud unless you say yes.';

  @override
  String onDeviceAiStatusSemantics(String status) {
    return 'On-device AI: $status';
  }

  @override
  String get learnResourceTypeVideo => 'Video';

  @override
  String get learnResourceTypeArticle => 'Article';

  @override
  String learnVideoDurationShort(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sec',
      one: '1 sec',
    );
    return '$_temp0';
  }

  @override
  String learnArticleReadTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min read',
      one: '1 min read',
    );
    return '$_temp0';
  }

  @override
  String get learnSectionWatchAndRead => 'Watch and read';

  @override
  String get learnSectionWatchAndReadSubtitle =>
      'Short videos and plain-language articles you can open when you want to go deeper.';

  @override
  String get learnArticleNote => 'Opens Medium. Nothing loads until you tap.';

  @override
  String get learnArticleButton => 'Read the article';

  @override
  String get learnArticleOpenFailed =>
      'Could not open the article. Check that you have a browser or the Medium app, then try again.';

  @override
  String get learnArticlePolicyTitle =>
      'What a privacy policy is and what it cannot prove';

  @override
  String get learnArticlePolicySummary =>
      'Why written promises are a useful starting point, not proof of what an app does.';

  @override
  String get learnArticlePermissionsTitle =>
      'Android permissions explained for parents and teachers';

  @override
  String get learnArticlePermissionsSummary =>
      'How phone permission locks work and when an access request fits the app.';

  @override
  String get learnArticleThirdPartiesTitle =>
      'Who else gets data: ads, analytics and outside companies';

  @override
  String get learnArticleThirdPartiesSummary =>
      'How helpers, analytics tools and ad networks plug into everyday apps.';

  @override
  String get learnArticleEvidenceTitle => 'How to read Enprive\'s evidence';

  @override
  String get learnArticleEvidenceSummary =>
      'How Enprive keeps quotes, phone permissions, explanations and unknowns apart.';

  @override
  String get learnSectionBehindTheApp => 'Behind the app';

  @override
  String get learnArticleBehindTitle => 'Why I built Enprive';

  @override
  String get learnArticleBehindSummary =>
      'The story behind Enprive\'s calm, offline-first approach for families and classrooms.';
}
