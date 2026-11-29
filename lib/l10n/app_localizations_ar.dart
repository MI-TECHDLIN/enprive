// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Enprive';

  @override
  String get appTagline => 'مراجعات خصوصية للتطبيقات قائمة على الأدلة';

  @override
  String get homePrivacySubtitle => 'تبقى مراجعاتك على هذا الهاتف.';

  @override
  String get stateNoConcern => 'لم يُرصد ما يثير القلق';

  @override
  String get stateNoConcernSubtitle =>
      'لا يوجد ما يثير القلق في الأدلة التي تمت مراجعتها. هذه ليست شهادة أمان.';

  @override
  String get stateReviewRecommended => 'يُوصى بالمراجعة';

  @override
  String get stateReviewRecommendedSubtitle =>
      'يحتاج جزء أو أكثر من السياسة أو أذونات الهاتف إلى نظرة أدق.';

  @override
  String get stateInsufficientEvidence => 'أدلة غير كافية';

  @override
  String get stateInsufficientEvidenceSubtitle =>
      'نحتاج إلى مزيد من نص سياسة الخصوصية قبل أن نتمكن من فحص ما يفعله هذا التطبيق.';

  @override
  String get chipOnDevice => 'على هذا الجهاز';

  @override
  String get chipInCloud => 'في السحابة';

  @override
  String get chipLocationUnavailable => 'المصدر غير متاح';

  @override
  String get chipOfflineDeterministic => 'تم الفحص دون إنترنت على هذا الهاتف';

  @override
  String get chipUnknown => 'المصدر غير معروف';

  @override
  String get statusSourceMatched => 'مطابق في السياسة';

  @override
  String get statusDeviceObserved => 'مرصود على هذا الهاتف';

  @override
  String get statusInterpretation => 'شرح Deni';

  @override
  String get statusUnverified => 'غير موجود في السياسة';

  @override
  String get statusStale => 'فحص قديم';

  @override
  String get btnCheckApp => 'فحص تطبيق';

  @override
  String get btnPasteTerms => 'لصق الشروط أو الرابط';

  @override
  String get btnWhyThisFinding => 'لماذا هذه النتيجة؟';

  @override
  String get btnSaveToReceipts => 'حفظ في الإيصالات';

  @override
  String get btnDiscard => 'تجاهل';

  @override
  String get btnAskDeni => 'اسأل ديني';

  @override
  String get btnUseCloud => 'استخدام السحابة لهذا الفحص';

  @override
  String get btnReviewManually => 'مراجعة يدوية';

  @override
  String get btnGetStarted => 'ابدأ الآن';

  @override
  String get btnContinue => 'متابعة';

  @override
  String get deniIntro =>
      'مرحبًا، أنا ديني. أساعدك على فهم ما تقوله سياسة الخصوصية هذه، وأعرض لك الدليل النصي الدقيق، وأوضح ما تعذّر على Enprive التحقق منه.';

  @override
  String get cloudConsentDisclosure =>
      'لفحص هذا النص في السحابة، سيرسل Enprive النص المعروض أعلاه فقط (بعد إخفاء التفاصيل الشخصية) لهذا الطلب الواحد. لن تُرسل تطبيقاتك ولا أذونات هاتفك أبدًا.';

  @override
  String get permissionLimitationNotice =>
      'يعرض هاتفك ما إذا كان هذا الإذن مسموحًا به أم لا. ولا يثبت ذلك ما إذا كان التطبيق قد وصل إلى البيانات أو أرسلها فعلًا.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navCheck => 'فحص';

  @override
  String get navReceipts => 'الإيصالات';

  @override
  String get navLearn => 'تعلّم';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get chooseLanguage => 'اختر اللغة';

  @override
  String get languageSubtitle =>
      'ينطبق على واجهة التطبيق والشروحات والقراءة الصوتية';

  @override
  String get homeHeroHeadline =>
      'نظرة أوضح على\nالتطبيقات التي يستخدمها الأطفال';

  @override
  String get whatWeCheckTitle => 'ما الذي نفحصه';

  @override
  String get checkQuoteTitle => 'اقتباسات دقيقة من السياسة';

  @override
  String get checkQuoteDesc =>
      'يبرز مشاركة البيانات والتسجيل الصوتي ومدة الاحتفاظ بالبيانات باستخدام اقتباسات دقيقة.';

  @override
  String get checkPermissionTitle => 'تعارض أذونات الهاتف';

  @override
  String get checkPermissionDesc =>
      'يقارن صلاحيات الكاميرا والميكروفون والموقع بما تنص عليه السياسة.';

  @override
  String get checkSelectTitle => 'تحديد النص في أي مكان';

  @override
  String get checkSelectDesc =>
      'ظلّل البنود في أي تطبيق واضغط Enprive Check من قائمة Android.';

  @override
  String get recentlyReviewed => 'المراجعات الأخيرة';

  @override
  String verifiedClausesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اقتباس مطابق',
      many: '$count اقتباسًا مطابقًا',
      few: '$count اقتباسات مطابقة',
      two: 'اقتباسان مطابقان',
      one: 'اقتباس واحد مطابق',
      zero: '0 اقتباسات مطابقة',
    );
    return '$_temp0';
  }

  @override
  String get modePasteText => 'لصق نص';

  @override
  String get modePolicyLink => 'رابط السياسة';

  @override
  String get hintAppName => 'اسم التطبيق';

  @override
  String get defaultSubjectTitle => 'سياسة الخصوصية';

  @override
  String get selectedExcerptTitle => 'مقتطف السياسة المحدد';

  @override
  String get hintPastePolicy => 'الصق نص سياسة الخصوصية هنا…';

  @override
  String get btnReviewOnPhone => 'المراجعة على هذا الهاتف';

  @override
  String get onboardingIntroHeadline => 'مرحبًا، أنا ديني. 👋';

  @override
  String get onboardingIntroLead => 'لنجعل فهم خصوصية التطبيقات أسهل.';

  @override
  String get onboardingIntroBody =>
      'سأساعدك على كشف ما تقوله سياسة خصوصية التطبيق حقًا، وإبراز المقاطع المهمة بدقة، وشرح ما يرصدُه جهازك.\n\nلا تخمين ولا وعود زائفة. فقط شروحات واضحة وأدلة تساعدك على اتخاذ قرارات واعية.';

  @override
  String get onboardingIntroFooter => 'اعرف تمامًا ما توافق عليه.';

  @override
  String get splashQuote => 'اعرف تمامًا ما توافق عليه';

  @override
  String get onboardingStep1Question => 'كيف تفضل أن أشرح\nشروط الخصوصية؟';

  @override
  String get depthQuickMultiline => 'موجز\nوبسيط';

  @override
  String get depthBalancedMultiline => 'عرض\nمتوازن';

  @override
  String get depthFullMultiline => 'تفاصيل\nكاملة';

  @override
  String get onboardingReadinessTitle => 'خصوصية افتراضية\nعلى هذا الهاتف';

  @override
  String get onboardingReadinessSubtitle =>
      'صُمم لتمكين الآباء والمعلمين من فحص التطبيقات دون مشاركة بيانات الجهاز.';

  @override
  String get readinessRow1Title => 'يُفحص هنا أولًا';

  @override
  String get readinessRow1Desc => 'تُقرأ السياسات على هاتفك قبل أي إجراء آخر.';

  @override
  String get readinessRow2Title => 'تطبيقاتك تبقى لك وحدك';

  @override
  String get readinessRow2Desc =>
      'التطبيقات المثبتة على هذا الهاتف وأذوناتها لا تغادره أبدًا.';

  @override
  String get readinessRow3Title => 'إخفاء التفاصيل الشخصية';

  @override
  String get readinessRow3Desc =>
      'إذا اخترت المساعدة السحابية، تُخفى الأسماء وعناوين البريد الإلكتروني وأرقام الهاتف قبل إرسال أي شيء.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get privateAnalysisTitle => 'تحليل خاص على هذا الهاتف';

  @override
  String get onDeviceReadyMsg => 'الذكاء الاصطناعي على الجهاز نشط وجاهز.';

  @override
  String get localScannerProtectedMsg =>
      'جاهز لفحص السياسات دون إنترنت على هذا الهاتف.';

  @override
  String get statusChecking => 'جارٍ التحقق…';

  @override
  String get btnCheckReadiness => 'التحقق من الجاهزية';

  @override
  String get howShouldDeniExplain => 'كيف ينبغي أن يشرح ديني؟';

  @override
  String get depthQuick => 'سريع';

  @override
  String get depthBalanced => 'متوازن';

  @override
  String get depthFull => 'تفصيلي';

  @override
  String get preferencesSection => 'التفضيلات';

  @override
  String get meetDeniGuide => 'التعرّف على ديني ودليل الإعداد';

  @override
  String clearSavedReceiptsCount(int count) {
    return 'مسح الإيصالات المحفوظة ($count)';
  }

  @override
  String get btnClear => 'مسح';

  @override
  String get confirmClearReceiptsTitle => 'هل تريد مسح الإيصالات المحفوظة؟';

  @override
  String confirmClearReceiptsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيؤدي هذا إلى إزالة $count مراجعة محفوظة من هاتفك.',
      many: 'سيؤدي هذا إلى إزالة $count مراجعة محفوظة من هاتفك.',
      few: 'سيؤدي هذا إلى إزالة $count مراجعات محفوظة من هاتفك.',
      two: 'سيؤدي هذا إلى إزالة مراجعتين محفوظتين من هاتفك.',
      one: 'سيؤدي هذا إلى إزالة مراجعة واحدة محفوظة من هاتفك.',
      zero: 'لن يتم حذف أي مراجعة.',
    );
    return '$_temp0';
  }

  @override
  String get btnCancel => 'إلغاء';

  @override
  String get receiptsTitle => 'الإيصالات';

  @override
  String get tooltipSearch => 'بحث';

  @override
  String get hintSearchReceipts => 'ابحث في المراجعات المحفوظة...';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterReview => 'مراجعة';

  @override
  String get filterNoConcern => 'لا قلق';

  @override
  String get emptyFilteredTitle => 'لا توجد إيصالات مطابقة';

  @override
  String get emptyReceiptsTitle => 'لا توجد إيصالات محفوظة بعد';

  @override
  String get emptyFilteredBody => 'جرّب اختيار عامل تصفية آخر أعلاه.';

  @override
  String get emptyReceiptsBody =>
      'احفظ أي مراجعة لتطبيق بالضغط على الإشارة المرجعية للاحتفاظ بنسخة خاصة على هاتفك.';

  @override
  String get btnStartReview => 'بدء مراجعة';

  @override
  String get btnOpenReceipt => 'فتح الإيصال';

  @override
  String get btnDelete => 'حذف';

  @override
  String get checkingPhoneReadiness =>
      'جارٍ التحقق من جاهزية التحليل الخاص على هذا الهاتف…';

  @override
  String get geminiNanoReadyMsg =>
      'الذكاء الاصطناعي على الجهاز جاهز على هذا الهاتف. تبقى المراجعات بالكامل على جهازك.';

  @override
  String get modelDownloadingMsg => 'جارٍ تنزيل النموذج الخاص في الخلفية.';

  @override
  String get modelDownloadableMsg =>
      'يمكن تنزيل النموذج على الجهاز عبر شبكة Wi-Fi.';

  @override
  String get localScannerDefaultMsg =>
      'يفحص هذا الهاتف السياسات دون إنترنت على جهازك افتراضيًا.';

  @override
  String get preparingPrivateAnalysis => 'جارٍ تجهيز التحليل الخاص…';

  @override
  String get onDeviceAiReadyTitle => 'الذكاء الاصطناعي المحلي جاهز';

  @override
  String get localScannerActiveTitle => 'الفحص دون إنترنت جاهز';

  @override
  String get privateAnalysisSheetSubtitle =>
      'تطبيقاتك المثبتة وفحوصات الأذونات لا تغادر هاتفك أبدًا.';

  @override
  String get btnDone => 'تم';

  @override
  String get btnCheckAgain => 'التحقق مجددًا';

  @override
  String get reviewingOnPhone => 'جارٍ المراجعة على هذا الهاتف…';

  @override
  String get readingClausesInitial => 'جارٍ قراءة نص السياسة على هذا الهاتف…';

  @override
  String progressStepCounter(int current, int total) {
    return '$current من $total';
  }

  @override
  String stepsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      many: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: '0 خطوات',
    );
    return '$_temp0';
  }

  @override
  String get thoughtSignaturePrefix => 'معرّف الفحص';

  @override
  String get viewStreamedThoughts => 'كيف فحص Enprive هذا';

  @override
  String get hideStreamedThoughts => 'إخفاء طريقة فحص Enprive';

  @override
  String get analysisTraceDefaultTitle => 'كيف تم التحقق من هذه المراجعة';

  @override
  String get savedToLocalReceiptsSnack => 'تم الحفظ في إيصالاتك المحلية.';

  @override
  String get snapshotSheetTitle => 'نص السياسة الذي تمت مراجعته';

  @override
  String get snapshotSourcePrefix => 'المصدر';

  @override
  String get snapshotReviewedPrefix => 'تاريخ المراجعة';

  @override
  String get snapshotDigestPrefix => 'بصمة المستند';

  @override
  String get statFindings => 'النتائج';

  @override
  String get statVerified => 'موثّقة';

  @override
  String get statOsGranted => 'مسموح على الهاتف';

  @override
  String get statUnverified => 'غير موجود';

  @override
  String get keyFindingsTitle => 'أبرز النتائج';

  @override
  String get reviewedExcerptTitle => 'المقتطف الذي تمت مراجعته';

  @override
  String get permissionsOnPhoneTitle => 'الأذونات على هذا الهاتف';

  @override
  String get viewReviewedSnapshot => 'عرض نص السياسة الذي تمت مراجعته';

  @override
  String get btnSavedToReceipts => 'محفوظ في الإيصالات';

  @override
  String get observedOnPhoneLabel => 'مرصود على هذا الهاتف';

  @override
  String get quoteVerifiedLabel => 'اقتباس دقيق من السياسة';

  @override
  String get unverifiedClaimLabel => 'غير موجود في السياسة';

  @override
  String get categoryDataCollection => 'جمع البيانات';

  @override
  String get categorySharing => 'المشاركة مع أطراف ثالثة';

  @override
  String get categoryTracking => 'الموقع والتتبع';

  @override
  String get categoryRetention => 'الاحتفاظ والصوت';

  @override
  String get categoryParentalControls => 'رقابة الوالدين';

  @override
  String get labelInPlainLanguage => 'بلغة واضحة';

  @override
  String get labelOnThisPhone => 'على هذا الهاتف';

  @override
  String get labelWhatRemainsUnknown => 'ما الذي ما زلنا لا نعرفه';

  @override
  String get presetQuestionMeaning => 'ماذا يعني هذا لطفلي؟';

  @override
  String get presetQuestionOptOut => 'هل يمكننا إيقاف هذا أو رفضه؟';

  @override
  String get presetQuestionUnknown => 'ما الذي لا يزال غير واضح هنا؟';

  @override
  String get readingCitedClause => 'جارٍ قراءة اقتباس السياسة…';

  @override
  String get deniAnswerTitle => 'إجابة ديني';

  @override
  String get stepsAndReasoning => 'كيف فحص Deni هذا';

  @override
  String get chooseReviewModeTitle => 'اختر طريقة مراجعة هذا النص';

  @override
  String get cloudNeverSendsAppsNote =>
      'لا يتم إرسال التطبيقات المثبتة وأذونات الهاتف أبدًا.';

  @override
  String get tooltipClose => 'إغلاق';

  @override
  String get checkAppSheetSubtitle =>
      'يتم الفحص محليًا على هاتفك. لا يتم رفع قائمة تطبيقاتك أبدًا.';

  @override
  String get appsOnThisPhone => 'التطبيقات على هذا الهاتف';

  @override
  String get hintSearchApps => 'ابحث عن التطبيقات…';

  @override
  String get noMatchingApps =>
      'لم يتم العثور على تطبيقات مطابقة على هذا الهاتف.';

  @override
  String get permissionInspectionTitle => 'تم فحص أذونات الهاتف';

  @override
  String get addAppPrivacyPolicyBtn => 'إضافة سياسة خصوصية هذا التطبيق';

  @override
  String get snapshotDigestLabel => 'بصمة المستند';

  @override
  String get snapshotDigestExplanation =>
      'رمز فريد يساعد على التحقق من أن هذا هو النص نفسه الذي فحصه Enprive. إذا تغيّر حرف واحد فقط، يتغيّر هذا الرمز أيضًا.';

  @override
  String get copyDigestBtn => 'نسخ البصمة';

  @override
  String get digestCopiedMsg => 'تم نسخ بصمة المستند';

  @override
  String get permissionGrantedBadge => 'مسموح على هذا الهاتف';

  @override
  String get permissionNotGrantedBadge => 'غير مسموح';

  @override
  String get checkingPolicyWithCloudAi =>
      'جارٍ فحص السياسة باستخدام الذكاء الاصطناعي السحابي.';

  @override
  String get preparingCloudAiStream =>
      'جارٍ إخفاء التفاصيل الشخصية قبل الفحص السحابي…';

  @override
  String get cancellingAnalysis => 'جارٍ الإلغاء…';

  @override
  String get analysisCancelledNotice => 'تم إلغاء المراجعة.';

  @override
  String get cloudTimedOutNotice =>
      'انتهت مهلة الذكاء الاصطناعي السحابي قبل الاستجابة. لم يتم إرسال أي محاولة إعادة تلقائية.';

  @override
  String get cloudFallbackBannerTitle => 'تعذّر إكمال الفحص السحابي';

  @override
  String get cloudFallbackBannerBody =>
      'هذه هي النتيجة من فحص هاتفك، ولم يُرسَل أي شيء مرة أخرى. نص السياسة محفوظ لديك. لا يُحفظ شيء حتى تضغط على حفظ.';

  @override
  String get cloudFallbackRetryAction => 'جرّب الفحص السحابي مرة أخرى';

  @override
  String get appPickerFilterAll => 'كل التطبيقات';

  @override
  String get appPickerFilterDownloaded => 'المُنزَّلة';

  @override
  String get appPickerFilterSystem => 'النظام';

  @override
  String get appPickerRecentlyChecked => 'فُحصت مؤخرًا';

  @override
  String get appPickerStatusPolicySaved => 'تم حفظ مراجعة السياسة';

  @override
  String get appPickerStatusPermissionsInspected => 'تم فحص الأذونات';

  @override
  String get appPickerStatusNotReviewed => 'لم تُراجع';

  @override
  String get appPickerSearchHint => 'ابحث باسم التطبيق أو App ID…';

  @override
  String get appPickerEmptyInstalledTitle => 'لا توجد تطبيقات مثبتة متاحة';

  @override
  String get appPickerEmptyInstalledBody =>
      'لم نتمكن من العثور على أي تطبيقات لفحصها على هذا الهاتف.';

  @override
  String get intakeModeDocument => 'مستند';

  @override
  String get intakeActionInspectText => 'فحص نص السياسة';

  @override
  String get intakeActionFetchUrl => 'فتح السياسة وفحصها';

  @override
  String get intakeActionChooseDocument => 'اختر ملف PDF أو TXT أو DOCX';

  @override
  String get intakeActionReplaceDocument => 'اختر مستندًا بديلًا';

  @override
  String get intakeWorkingLabel => 'جارٍ العمل…';

  @override
  String get intakeCancelFetch => 'إلغاء الجلب';

  @override
  String get intakeUrlHint => 'https://example.com/privacy-policy';

  @override
  String get intakeUrlDisclosure =>
      'يفتح صفحة الويب العامة هذه مباشرة. إضافة رابط هنا لا تثبت ملكية التطبيق.';

  @override
  String get intakePasteLocalNote =>
      'يُفحص محليًا على هذا الهاتف أولًا. لا يُرفع أي شيء دون إذنك.';

  @override
  String get intakeDocumentCardTitle => 'استيراد ملف سياسة PDF أو TXT أو DOCX';

  @override
  String get intakeDocumentCardBody =>
      'نقرأ النص مباشرة على هاتفك (حتى 10 MB). لا يُرفع ملفك أبدًا.';

  @override
  String get intakeCompareWithAppPrompt => 'المقارنة مع تطبيق مثبت (اختياري)';

  @override
  String get intakeCompareWithAppHint =>
      'يعمل محليًا على هذا الهاتف. قائمة تطبيقاتك لا تغادر جهازك أبدًا.';

  @override
  String get intakeCompareWithAppChange => 'تغيير';

  @override
  String get intakeCompareWithAppRemove => 'إزالة';

  @override
  String get intakeLockedAppContextLabel => 'التطبيق المحدد';

  @override
  String get intakeFindPolicyOnPlayStore =>
      'البحث عن رابط السياسة في Play Store';

  @override
  String get intakePlayStoreHelperNote =>
      'يفتح Play Store حتى تتمكن من نسخ رابط سياسة خصوصية التطبيق. لا ينسخه Enprive تلقائيًا ولا يفترض أن الرابط رسمي.';

  @override
  String get intakePlayStoreUnavailable =>
      'تعذّر فتح Google Play Store على هذا الجهاز. الصق رابط السياسة أو نصها يدويًا بدلًا من ذلك.';

  @override
  String get intakeRecoverySwitchPaste => 'لصق النص بدلًا من ذلك';

  @override
  String get intakeRecoverySwitchDocument => 'استيراد مستند';

  @override
  String get intakeRecoveryRetryUrl => 'إعادة محاولة الجلب';

  @override
  String get intakeExpiredDocumentShareNotice =>
      'لم يعد بالإمكان إعادة فتح رابط الملف المُشارك أصلًا. اختر ملف PDF أو TXT أو DOCX بديلًا أو الصق نص السياسة يدويًا.';

  @override
  String get intakeAssociationWarningTitle => 'فحص تطابق التطبيق والسياسة';

  @override
  String get intakeAssociationContinueAnyway => 'المتابعة على أي حال';

  @override
  String get intakeAssociationChangeApp => 'تغيير التطبيق المحدد';

  @override
  String get intakeAssociationInspectWithoutApp => 'فحص السياسة دون تطبيق';

  @override
  String get intakeModeSelectorSemanticLabel => 'طريقة إدخال السياسة';

  @override
  String get tooltipClearSearch => 'مسح البحث';

  @override
  String get intakeRecoveryEditUrl => 'تعديل الرابط';

  @override
  String get voiceSummaryTitle => 'ملخص Deni بلغة واضحة';

  @override
  String get voiceSummaryPreparing => 'جارٍ إعداد الملخص بلغة واضحة…';

  @override
  String get voiceSynthesizingExpressive => 'جارٍ تجهيز صوت Deni التعبيري…';

  @override
  String get voiceBtnListenOffline => 'استمع';

  @override
  String get voiceBtnStop => 'إيقاف';

  @override
  String get voiceBtnExpressiveCloud => 'صوت تعبيري';

  @override
  String get voiceBtnSummarizeCloud => 'التلخيص بالذكاء الاصطناعي السحابي';

  @override
  String get voiceBadgeExpressive => 'صوت سحابي تعبيري';

  @override
  String get voiceBadgeDeviceOffline => 'صوت الهاتف · دون إنترنت';

  @override
  String get voiceViewSourceQuote => 'اقتباس المصدر';

  @override
  String get voiceHideSourceQuote => 'إخفاء الاقتباس';

  @override
  String get voiceInspectFinding => 'فحص النتيجة';

  @override
  String get voiceConsentTitle => 'اختر صوت Deni';

  @override
  String get voiceConsentDisclosure =>
      'لقراءة هذا الملخص بصوت عالٍ باستخدام صوت Deni السحابي التعبيري، سيرسل Enprive نص الملخص المعروض أعلاه فقط (بعد إخفاء التفاصيل الشخصية) لهذا الطلب الواحد. لن تُرسل تطبيقاتك ولا أذونات هاتفك أبدًا.';

  @override
  String get voiceConsentPrimaryAction => 'استخدام الصوت التعبيري مرة واحدة';

  @override
  String get voiceConsentSecondaryAction => 'القراءة على هذا الهاتف';

  @override
  String get voiceConsentPayloadLabel => 'النص المنطوق بدقة';

  @override
  String get voiceSummaryConsentTitle =>
      'تلخيص النتائج بالذكاء الاصطناعي السحابي';

  @override
  String get voiceSummaryConsentDisclosure =>
      'لتلخيص اقتباسات السياسة هذه بلغة واضحة في السحابة، سيرسل Enprive النص المعروض أعلاه فقط (بعد إخفاء التفاصيل الشخصية) لهذا الطلب الواحد. لن تُرسل تطبيقاتك ولا أذونات هاتفك أبدًا.';

  @override
  String get voiceFallbackDeviceNotice =>
      'الصوت السحابي التعبيري غير متاح: يتم استخدام صوت هذا الهاتف دون إنترنت بدلًا منه.';

  @override
  String get voiceUnavailableNotice =>
      'التشغيل الصوتي غير متاح لهذه اللغة على هذا الهاتف. يمكنك قراءة ملخص Deni أعلاه.';

  @override
  String get voiceTooltipReadSummary => 'الاستماع إلى ملخص Deni بلغة واضحة';

  @override
  String get voiceTooltipStopReading => 'إيقاف القراءة الصوتية';

  @override
  String findingsCountUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نتيجة',
      many: 'نتيجة',
      few: 'نتائج',
      two: 'نتيجتان',
      one: 'نتيجة',
      zero: 'نتائج',
    );
    return '$_temp0';
  }

  @override
  String findingsCountPhrase(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      many: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا توجد نتائج',
    );
    return '$_temp0';
  }

  @override
  String quotesVerifiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اقتباس موثّق في السياسة',
      many: '$count اقتباسًا موثّقًا في السياسة',
      few: '$count اقتباسات موثّقة في السياسة',
      two: 'اقتباسان موثّقان في السياسة',
      one: 'اقتباس واحد موثّق في السياسة',
      zero: '0 اقتباسات موثّقة في السياسة',
    );
    return '$_temp0';
  }

  @override
  String observedOnPhoneCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر مرصود على هذا الهاتف',
      many: '$count عنصرًا مرصودًا على هذا الهاتف',
      few: '$count عناصر مرصودة على هذا الهاتف',
      two: 'عنصران مرصودان على هذا الهاتف',
      one: 'عنصر واحد مرصود على هذا الهاتف',
      zero: '0 مرصود على هذا الهاتف',
    );
    return '$_temp0';
  }

  @override
  String get permissionAllowedOnPhone => 'مسموح على هذا الهاتف';

  @override
  String get permissionNotAllowedOnPhone => 'غير مسموح';

  @override
  String get permissionMismatchChip => 'غير مذكور في السياسة';

  @override
  String get howEnpriveCheckedThis => 'كيف فحص Enprive هذا';

  @override
  String get hideHowEnpriveChecked => 'إخفاء طريقة فحص Enprive';

  @override
  String get consentWhatWouldBeSent => 'ما الذي سيُرسل';

  @override
  String get consentSentScope =>
      'يغادر هذا الهاتف النص المعروض في المعاينة فقط، لهذا الطلب الواحد.';

  @override
  String consentMaskedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم إخفاء $count تفصيل شخصي أولًا.',
      many: 'تم إخفاء $count تفصيلًا شخصيًا أولًا.',
      few: 'تم إخفاء $count تفاصيل شخصية أولًا.',
      two: 'تم إخفاء تفصيلين شخصيين أولًا.',
      one: 'تم إخفاء تفصيل شخصي واحد أولًا.',
      zero: 'لم يُعثر على تفاصيل شخصية لإخفائها.',
    );
    return '$_temp0';
  }

  @override
  String get consentStaysOnPhone =>
      'قائمة تطبيقاتك وأذونات هاتفك تبقى على هذا الهاتف.';

  @override
  String receiptDeletedSnack(String title) {
    return 'تم حذف $title';
  }

  @override
  String get btnUndo => 'تراجع';

  @override
  String get readinessPromiseMaskedTitle => 'إخفاء التفاصيل الشخصية';

  @override
  String get readinessPromiseMaskedLine =>
      'إذا اخترت السحابة، تُخفى الأسماء وعناوين البريد والأرقام أولًا.';

  @override
  String findingDetailTitle(int index, int total) {
    return 'النتيجة $index من $total';
  }

  @override
  String get findingReviewChip => 'مراجعة';

  @override
  String get askDeniAboutThis => 'اسأل Deni عن هذا';

  @override
  String get labelWhatPolicySays => 'ما تقوله السياسة';

  @override
  String get labelWhatAndroidReports => 'ما يعرضه هاتفك';

  @override
  String get sourceButtonTooltip => 'المصدر الذي تمت مراجعته';

  @override
  String get linkInstalledAppBtn => 'ربط تطبيق مثبت';

  @override
  String get linkInstalledAppCardTitle => 'المقارنة مع تطبيق على هذا الهاتف';

  @override
  String get linkInstalledAppCardBody =>
      'اختر تطبيقًا مثبتًا لمقارنة أذوناته على الهاتف مع هذه السياسة في المراجعة نفسها. قائمة تطبيقاتك تبقى على هذا الهاتف.';

  @override
  String get linkAppPickerTitle => 'ربط تطبيق مثبت';

  @override
  String get changeLinkedAppPickerTitle => 'تغيير التطبيق المرتبط';

  @override
  String get linkAppPickerSubtitle =>
      'اختر تطبيقًا على هذا الهاتف لمقارنة أذوناته مع هذه السياسة. قائمة تطبيقاتك لا تغادر هذا الهاتف أبدًا.';

  @override
  String get linkedAppCurrentlySelectedBadge => 'مرتبط';

  @override
  String get linkedAppSectionLabel => 'التطبيق المرتبط على هذا الهاتف';

  @override
  String get btnChangeLinkedApp => 'تغيير التطبيق';

  @override
  String get btnUnlinkApp => 'إلغاء الربط';

  @override
  String get btnUpdatePrivacyPolicy => 'إرفاق سياسة خصوصية محدّثة';

  @override
  String linkedAppSnack(String appName) {
    return 'تم ربط $appName. تمت مقارنة الأذونات على هذا الهاتف.';
  }

  @override
  String linkedAppCheckMatchSnack(String appName) {
    return 'تم ربط $appName. راجع ملاحظة تطابق التطبيق والسياسة أدناه.';
  }

  @override
  String linkedAppUnchangedSnack(String appName) {
    return 'التطبيق $appName مرتبط بالفعل بالأذونات نفسها.';
  }

  @override
  String unlinkedAppSnack(String appName) {
    return 'تم إلغاء ربط $appName. يتم عرض مراجعة السياسة فقط.';
  }

  @override
  String get associationStatusPackageTitle =>
      'تم العثور على App ID في هذه السياسة';

  @override
  String associationStatusPackageBody(String packageName, String appName) {
    return 'تذكر هذه السياسة $packageName. يشير ذلك إلى أنها قد تصف $appName، لكن النص وحده لا يثبت من يملك هذه السياسة.';
  }

  @override
  String get associationStatusNameTitle =>
      'تم العثور على اسم التطبيق في هذه السياسة';

  @override
  String associationStatusNameBody(String appName) {
    return 'تذكر هذه السياسة $appName. يشير ذلك إلى أنها قد تصف هذا التطبيق، لكن تطابق الاسم لا يثبت من يملك هذه السياسة.';
  }

  @override
  String get associationStatusUnverifiedTitle => 'ربطته أنت للمقارنة';

  @override
  String associationStatusUnverifiedBody(String appName) {
    return 'لا تذكر هذه السياسة اسم $appName ولا App ID الخاص به. تحقق جيدًا من أنها السياسة الصحيحة: ربطها هنا لا يثبت الملكية.';
  }

  @override
  String associationStatusUnverifiedUrlHostBody(String appName) {
    return 'يتضمن عنوان الويب كلمات من $appName، لكن نص السياسة نفسه لا يذكر هذا التطبيق. تحقق جيدًا من أنها السياسة الصحيحة: ربطها هنا لا يثبت الملكية.';
  }

  @override
  String get associationStatusUnmatchedTitle =>
      'قد تكون هذه السياسة لتطبيق مختلف';

  @override
  String associationStatusUnmatchedBody(String appName, String otherApps) {
    return 'لا تذكر هذه السياسة $appName. بل تذكر بدلًا منه $otherApps. تحقق من أنك ربطت التطبيق الصحيح أو فتحت السياسة الصحيحة.';
  }

  @override
  String get associationStatusAmbiguousConflictTitle =>
      'تذكر هذه السياسة أكثر من تطبيق';

  @override
  String associationStatusAmbiguousConflictBody(
    String appName,
    String otherApps,
  ) {
    return 'تذكر هذه السياسة $appName إلى جانب $otherApps. قد تغطي عدة تطبيقات أو تكون سياسة مشتركة للشركة، لذا تحقق من أنها تنطبق هنا.';
  }

  @override
  String get associationStatusAmbiguousPeerTitle =>
      'أكثر من تطبيق على هذا الهاتف له اسم مشابه';

  @override
  String associationStatusAmbiguousPeerBody(String appName, String otherApps) {
    return 'تذكر هذه السياسة $appName دون إدراج App ID واحد دقيق، وتوجد تطبيقات أخرى على هاتفك ($otherApps) تحمل اسمًا مشابهًا. تأكد من أنك ربطت التطبيق الصحيح.';
  }

  @override
  String associationStatusAmbiguousGenericBody(String appName) {
    return 'قد تشير هذه السياسة إلى أكثر من تطبيق. تحقق جيدًا من أنها تنطبق على $appName.';
  }

  @override
  String get associationOwnershipLimitation =>
      'لا تثبت النصوص ولا روابط الويب أبدًا من نشر السياسة أو من يملكها.';

  @override
  String permissionComparisonMismatchNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count إذن على هذا الهاتف غير مذكور بوضوح في هذه السياسة. هذا التعارض دعوة للنظر عن قرب، وليس دليلًا على مخالفة.',
      many:
          '$count إذنًا على هذا الهاتف غير مذكور بوضوح في هذه السياسة. هذا التعارض دعوة للنظر عن قرب، وليس دليلًا على مخالفة.',
      few:
          '$count أذونات على هذا الهاتف غير مذكورة بوضوح في هذه السياسة. هذا التعارض دعوة للنظر عن قرب، وليس دليلًا على مخالفة.',
      two: 'إذنان على هذا الهاتف غير مذكورين بوضوح في هذه السياسة. هذا التعارض دعوة للنظر عن قرب، وليس دليلًا على مخالفة.',
      one: 'إذن واحد على هذا الهاتف غير مذكور بوضوح في هذه السياسة. هذا التعارض دعوة للنظر عن قرب، وليس دليلًا على مخالفة.',
      zero: 'لا توجد أذونات غير مذكورة في هذه السياسة.',
    );
    return '$_temp0';
  }

  @override
  String get permissionComparisonNoMismatchNote =>
      'لا يتعارض أي من الأذونات المفحوصة على هذا الهاتف مع هذه السياسة. ولا يمكن للأذونات وحدها أن تُظهر ما يرسله التطبيق فعلًا.';

  @override
  String get permissionComparisonLimitationNote =>
      'يعرض هاتفك إعدادات الأذونات على هذا الهاتف فقط. هذه المقارنة دعوة للنظر عن قرب، وليست أبدًا دليلًا على مخالفة أو على إرسال بيانات.';

  @override
  String get permissionNotRequestedOnPhone => 'لم يطلبه التطبيق';

  @override
  String get permissionsEmptyComparisonTitle =>
      'لم تُطابق أي أذونات حساسة في هذا الفحص';

  @override
  String permissionsEmptyComparisonBody(
    int requestedCount,
    int grantedCount,
    String appName,
  ) {
    return 'يعرض هاتفك $requestedCount أذونات ($grantedCount مسموح بها) للتطبيق $appName، دون أي إذن ضمن الفئات الحساسة المفحوصة هنا (الموقع أو الكاميرا أو الميكروفون أو جهات الاتصال أو الصور أو معرّف الإعلانات).';
  }

  @override
  String get sourceDeviceInspection => 'تم الفحص على هذا الهاتف';

  @override
  String get appIdPrefix => 'App ID';

  @override
  String get advancedDetailsTitle => 'تفاصيل متقدمة';

  @override
  String get advancedDetailsSubtitle =>
      'تفاصيل تقنية تتحقق من وقت ومكان فحص نص هذه السياسة.';

  @override
  String get sourceSectionTitle => 'من أين جاءت هذه السياسة';

  @override
  String get cloudPayloadLabel => 'النص الدقيق الذي سيُرسل';

  @override
  String get cloudPayloadNoPiiLabel => 'لم يُعثر على تفاصيل شخصية';

  @override
  String cloudPayloadHiddenCount(int count) {
    return 'مخفي ($count)';
  }

  @override
  String get summarySourceOnDevice => 'ملخّص على هذا الهاتف';

  @override
  String get summarySourceInCloud => 'ملخّص في السحابة';

  @override
  String get summarySourceOffline => 'ملخّص دون إنترنت على هذا الهاتف';

  @override
  String get summarySourceUnknown => 'مصدر الملخص غير معروف';

  @override
  String get notFromPolicySuffix => 'من إعدادات هاتفك، وليس من السياسة';

  @override
  String get learnHeaderSubtitle => 'أدلة خصوصية ورسوم توضيحية دون إنترنت';

  @override
  String get learnFilterAll => 'كل المواضيع';

  @override
  String get learnFilterPolicies => 'السياسات';

  @override
  String get learnFilterPermissions => 'الأذونات';

  @override
  String get learnFilterSharing => 'المشاركة';

  @override
  String get learnFilterEvidence => 'الأدلة';

  @override
  String learnLessonStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      many: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: '0 خطوات',
    );
    return '$_temp0';
  }

  @override
  String get learnDeckTitle => 'تدرّب على عادات الخصوصية محليًا';

  @override
  String get learnDeckBody =>
      'دروس دون إنترنت بالكامل مع رسوم توضيحية. لا تدخل تطبيقاتك المثبتة ولا إيصالاتك أبدًا إلى قسم تعلّم.';

  @override
  String get learnDeckCheckBtn => 'طبّق ذلك · فحص تطبيق';

  @override
  String get learnCheckAppBridgeBtn => 'فحص تطبيق على هذا الهاتف';

  @override
  String get learnSectionDiagram => 'كيف يعمل ذلك';

  @override
  String get learnSectionSteps => 'الخطوات الأساسية';

  @override
  String get learnSectionQuickCheck => 'اختبار سريع';

  @override
  String get learnTooltipListenLesson => 'قراءة هذا الدرس بصوت عالٍ دون إنترنت';

  @override
  String get learnTooltipStopLesson => 'إيقاف القراءة الصوتية للدرس';

  @override
  String get learnVoiceUnavailableNotice =>
      'التشغيل الصوتي دون إنترنت غير متاح لهذه اللغة على هذا الهاتف. يمكنك قراءة الدرس أدناه.';

  @override
  String get learnQuickCheckCorrectBadge => 'إجابة صحيحة';

  @override
  String get learnQuickCheckTryAgainBadge => 'جرّب خيارًا آخر';

  @override
  String learnLessonProgress(int current, int total) {
    return 'الدرس $current من $total';
  }

  @override
  String get learnBackTooltip => 'العودة إلى تعلّم';

  @override
  String get learnPreviousLesson => 'السابق';

  @override
  String get learnNextLesson => 'التالي';

  @override
  String learnLessonNavPreviousSemantic(String title) {
    return 'الدرس السابق: $title';
  }

  @override
  String learnLessonNavNextSemantic(String title) {
    return 'الدرس التالي: $title';
  }

  @override
  String get learnPolicyFolderTitle => 'سياسات الخصوصية';

  @override
  String get learnPolicyTitle => 'ما هي سياسة الخصوصية (وما لا يمكنها إثباته)';

  @override
  String get learnPolicySubtitle =>
      'ما يعد به المطورون مقابل ما يبقى غير معروف';

  @override
  String get learnPolicyIntro =>
      'سياسة الخصوصية هي بيان عام من المطور يوضح البيانات التي يقول التطبيق إنه يجمعها، ولماذا يستخدمها، ومن قد يتلقاها، وما الخيارات المتاحة للعائلات.';

  @override
  String get learnPolicyStep1 =>
      'ابحث عن أربعة أساسيات: ما البيانات التي تُجمع، ولماذا يحتاجها التطبيق، ومن غيره قد يحصل عليها، وكيف يمكنك طلب الحذف.';

  @override
  String get learnPolicyStep2 =>
      'الصياغة المربكة شائعة. وجدت دراسة أُجريت عام 2026 حول تطبيقات تعلم الأطفال أن قلة قليلة من السياسات كانت سهلة القراءة، وأن معظم التطبيقات لم تتطابق بالكامل مع ما ذكرته سياساتها.';

  @override
  String get learnPolicyStep3 =>
      'تُظهر سياسة الخصوصية فقط ما يقوله المطور على الورق. قراءتها لا تثبت ما يرسله التطبيق فعلًا عبر الإنترنت.';

  @override
  String get learnPolicyStep4 =>
      'مقارنة السياسة بإعدادات أذونات هاتفك تمنحك صورة أوضح، مع تذكر أن Enprive لا يستطيع رؤية حركة الإنترنت المباشرة.';

  @override
  String get learnPolicyQuickQuestion =>
      'ما الذي تثبته قراءة سياسة خصوصية تطبيق ما؟';

  @override
  String get learnPolicyQuickOption1 =>
      'أن التطبيق لا يرسل البيانات إلى أي جهة أبدًا';

  @override
  String get learnPolicyQuickOption2 =>
      'ما يقوله المطور: وليس ما يرسله التطبيق فعلًا';

  @override
  String get learnPolicyQuickOption3 => 'أن كاميرا الهاتف وميكروفونه مغلقان';

  @override
  String get learnPolicyQuickCorrectFeedback =>
      'صحيح. السياسة هي بيان عام من المطور، وليست دليلًا على ما يرسله التطبيق فعلًا عبر الإنترنت.';

  @override
  String get learnPolicyQuickTryAgainFeedback =>
      'ليس تمامًا. قراءة السياسة تخبرك فقط بما يقوله المطور: لا يمكنها إثبات نشاط الإنترنت ولا إيقاف أذونات الهاتف.';

  @override
  String get learnDiagramPolicySaysTitle => 'السياسة تقول';

  @override
  String get learnDiagramPolicySaysBody => 'وعد المطور المكتوب';

  @override
  String get learnDiagramPolicyQuoteSample => '\"قد نشارك البيانات مع شركاء…\"';

  @override
  String get learnDiagramPhoneShowsTitle => 'الهاتف يعرض';

  @override
  String get learnDiagramPhoneShowsBody => 'الأذونات المسموح بها هنا';

  @override
  String get learnDiagramUnknownTitle => 'لا يزال غير معروف';

  @override
  String get learnDiagramUnknownBody =>
      'حركة الإنترنت المباشرة التي لا يراها Enprive';

  @override
  String get learnDiagramPolicyCaption =>
      'السياسة وعد مكتوب، وليست دليلًا على السلوك';

  @override
  String get learnDiagramPolicySemantic =>
      'رسم توضيحي يقارن بين ثلاثة أجزاء من خصوصية التطبيقات. أولًا، السياسة تقول: وعد المطور المكتوب. ثانيًا، الهاتف يعرض: الأذونات المسموح بها على هذا الهاتف. ثالثًا، داخل حدود متقطعة، لا يزال غير معروف: حركة الإنترنت المباشرة التي لا يستطيع Enprive رؤيتها. سياسة الخصوصية وعد، وليست دليلًا على السلوك.';

  @override
  String get learnPermissionsFolderTitle => 'أذونات الهاتف';

  @override
  String get learnPermissionsTitle => 'شرح أذونات Android';

  @override
  String get learnPermissionsSubtitle => 'خيارات Android الأربعة وأين تراجعها';

  @override
  String get learnPermissionsIntro =>
      'الأذونات هي بوابات تتحكم في ما إذا كان بإمكان التطبيق الوصول إلى الحساسات والبيانات على هاتفك، مثل الكاميرا والميكروفون والموقع والصور وجهات الاتصال والإشعارات.';

  @override
  String get learnPermissionsStep1 =>
      'اسأل هل يتناسب الإذن مع الميزة: نادرًا ما يحتاج تطبيق اختبارات رياضيات أو قراءة إلى موقعك أو جهات اتصالك أو الكاميرا.';

  @override
  String get learnPermissionsStep2 =>
      'يوفر Android ما يصل إلى أربعة خيارات: عدم السماح، السؤال كل مرة، السماح فقط أثناء استخدام التطبيق، والسماح طوال الوقت (للموقع في الخلفية).';

  @override
  String get learnPermissionsStep3 =>
      'ابدأ بالخيار الأضيق الذي يسمح للميزة بالعمل، مثل السؤال كل مرة أو أثناء استخدام التطبيق.';

  @override
  String get learnPermissionsStep4 =>
      'افتح إعدادات Android وتفقد لوحة بيانات الخصوصية لمعرفة التطبيقات التي وصلت مؤخرًا إلى الكاميرا أو الميكروفون أو الموقع.';

  @override
  String get learnPermissionsStep5 =>
      'أوقف الأذونات في أي وقت من إعدادات التطبيق، أو أبقِ خيار إيقاف نشاط التطبيق مؤقتًا إذا لم يُستخدم مُفعّلًا ليزيل Android الأذونات القديمة تلقائيًا. الإذن المسموح يُظهر القدرة، وليس دليلًا على إرسال بيانات.';

  @override
  String get learnPermissionsQuickQuestion =>
      'طلب تطبيق لتدريب الرياضيات إذن الكاميرا ولم تعرف السبب. ما أفضل خطوة أولى؟';

  @override
  String get learnPermissionsQuickOption1 =>
      'اضغط عدم السماح وتأكد هل ما زالت تمارين الرياضيات تعمل';

  @override
  String get learnPermissionsQuickOption2 =>
      'اختر طوال الوقت حتى لا تظهر النافذة مرة أخرى';

  @override
  String get learnPermissionsQuickOption3 =>
      'افترض أن التطبيق رفع صورًا بالفعل';

  @override
  String get learnPermissionsQuickCorrectFeedback =>
      'صحيح. الضغط على عدم السماح يتيح لك التأكد مما إذا كان التطبيق يعمل دون الكاميرا، ويمكنك تغيير الأذونات في أي وقت من إعدادات Android.';

  @override
  String get learnPermissionsQuickTryAgainFeedback =>
      'جرّب خيارًا أضيق أولًا. اضغط عدم السماح لتجربة ما إذا كانت الميزة لا تزال تعمل، وتذكر أن الإذن المسموح يُظهر القدرة، وليس دليلًا على رفع البيانات.';

  @override
  String get learnDiagramPermLadderTitle => 'من الأضيق إلى الأوسع وصولًا';

  @override
  String get learnDiagramPermDenyTitle => 'عدم السماح';

  @override
  String get learnDiagramPermDenyDetail =>
      'محظور: لا يمكن للتطبيق استخدام هذا الحساس';

  @override
  String get learnDiagramPermAskTitle => 'السؤال كل مرة';

  @override
  String get learnDiagramPermAskDetail =>
      'وصول لمرة واحدة عند الضغط على السماح';

  @override
  String get learnDiagramPermWhileUsingTitle => 'أثناء استخدام التطبيق';

  @override
  String get learnDiagramPermWhileUsingDetail =>
      'فقط بينما التطبيق مفتوح على الشاشة';

  @override
  String get learnDiagramPermAllTimeTitle => 'طوال الوقت';

  @override
  String get learnDiagramPermAllTimeDetail => 'وصول في الخلفية حتى عند إغلاقه';

  @override
  String get learnDiagramPermFitNote =>
      'هل يناسب الميزة؟ اختبار رياضيات + كاميرا = اسأل لماذا';

  @override
  String get learnDiagramPermSemantic =>
      'سلم أذونات Android من أربع خطوات من الأضيق إلى الأوسع وصولًا. الخطوة 1، عدم السماح: محظور، لا يمكن للتطبيق استخدام هذا الحساس. الخطوة 2، السؤال كل مرة: وصول لمرة واحدة عند الضغط على السماح. الخطوة 3، أثناء استخدام التطبيق: وصول فقط بينما التطبيق مفتوح على الشاشة. الخطوة 4، طوال الوقت: وصول في الخلفية حتى عند إغلاقه، ومميز بإطار متقطع لمزيد من الانتباه. نصيحة أسفل الرسم: هل يناسب الميزة؟ تطبيق رياضيات يطلب الكاميرا سبب وجيه للسؤال عن السبب.';

  @override
  String get learnSharingFolderTitle => 'الإعلانات والأطراف الثالثة';

  @override
  String get learnSharingTitle =>
      'من يحصل أيضًا على البيانات: الإعلانات والتحليلات والأطراف الثالثة';

  @override
  String get learnSharingSubtitle =>
      'صانع التطبيق مقابل المساعدين والتحليلات وشبكات الإعلانات';

  @override
  String get learnSharingIntro =>
      'تتصل كثير من التطبيقات المجانية بشركات أخرى في الخلفية. معرفة من يتلقى المعلومات تساعد العائلات على التمييز بين تشغيل التطبيق وتتبع الأطفال عبر التطبيقات.';

  @override
  String get learnSharingStep1 =>
      'الطرف الأول يعني صانع التطبيق نفسه: مثل حفظ تقدم الواجبات أو درجات الاختبارات حتى يعمل التطبيق.';

  @override
  String get learnSharingStep2 =>
      'الشركات المساعدة هي أطراف ثالثة تؤدي مهامًا خلف الكواليس مثل التخزين السحابي أو تقارير الأعطال لإصلاح الأخطاء.';

  @override
  String get learnSharingStep3 =>
      'تقيس أدوات التحليلات كيفية استخدام الشاشات، بينما قد تستخدم شبكات الإعلانات ووسطاء البيانات معرّف الإعلانات لعرض إعلانات موجهة أو تتبع النشاط عبر التطبيقات.';

  @override
  String get learnSharingStep4 =>
      'انتبه للعبارات الواسعة مثل \'شركاء موثوقين\' أو \'لأغراض تجارية\'، وتحقق مما إذا كانت السياسة تشرح كيفية رفض الإعلانات المخصصة.';

  @override
  String get learnSharingQuickQuestion =>
      'تقول إحدى السياسات إن التطبيق يشارك المعلومات مع \'شركاء من أطراف ثالثة\'. ما أفضل سؤال تطرحه بعد ذلك؟';

  @override
  String get learnSharingQuickOption1 =>
      'الافتراض أن ذلك يعني عدم وجود إعلانات في التطبيق';

  @override
  String get learnSharingQuickOption2 =>
      'الافتراض أن كل شريك يقوم بالدور نفسه تمامًا';

  @override
  String get learnSharingQuickOption3 =>
      'التحقق مما إذا كان هؤلاء الشركاء خدمات مساعدة (مثل الاستضافة) أم شبكات إعلانات تتبع النشاط عبر التطبيقات';

  @override
  String get learnSharingQuickCorrectFeedback =>
      'أصبت. الخدمات المساعدة تحافظ على عمل التطبيق، بينما قد تتبع شبكات الإعلانات ووسطاء البيانات النشاط عبر التطبيقات.';

  @override
  String get learnSharingQuickTryAgainFeedback =>
      'انظر عن قرب إلى دور كل شريك. ليست كل الأطراف الثالثة متشابهة: بعضها يستضيف البيانات أو يصلح الأعطال، بينما يشغّل بعضها الآخر الإعلانات أو التتبع.';

  @override
  String get learnDiagramThirdPartyYou => 'أنت';

  @override
  String get learnDiagramThirdPartyApp => 'تطبيق التعلم';

  @override
  String get learnDiagramThirdPartyHosting => 'مساعدون وأعطال';

  @override
  String get learnDiagramThirdPartyAnalytics => 'التحليلات';

  @override
  String get learnDiagramThirdPartyAds => 'شبكات الإعلانات';

  @override
  String get learnDiagramThirdPartyFirstParty => 'طرف أول';

  @override
  String get learnDiagramThirdPartyThirdParty => 'أطراف ثالثة';

  @override
  String get learnDiagramThirdPartySemantic =>
      'مخطط تدفق يوضح أين يمكن أن تذهب بيانات تطبيق تعلم للأطفال. تتصل أنت بتطبيق التعلم، ويتصل التطبيق بخط متصل بصانع التطبيق (طرف أول) وبخطوط متقطعة بأطراف ثالثة: أدوات المساعدة والأعطال، وأدوات التحليلات، وشبكات الإعلانات المميزة لمزيد من الانتباه.';

  @override
  String get learnEvidenceFolderTitle => 'قراءة نتائج Enprive';

  @override
  String get learnEvidenceTitle => 'كيف تقرأ أدلة Enprive';

  @override
  String get learnEvidenceSubtitle => 'طبقات الأدلة والفئات والحدود الصادقة';

  @override
  String get learnEvidenceIntro =>
      'يفصل Enprive بين ما تقوله سياسة الخصوصية، وما يعرضه هاتفك، وما يبقى غير معروف، ويجمّع النتائج حسب الموضوع لا كدرجة أمان أبدًا.';

  @override
  String get learnEvidenceStep1 =>
      'تجمّع خمس فئات موضوعية كل نتيجة بالأيقونة واللون نفسهما كما في شاشة المراجعة. يشير اللون إلى الموضوع، ولا يمثل درجة أمان أبدًا.';

  @override
  String learnEvidenceStep2(String sourceMatched) {
    return 'تعني عبارة $sourceMatched أن Enprive وجد اقتباسًا مطابقًا حرفيًا في نص السياسة الذي فحصته.';
  }

  @override
  String learnEvidenceStep3(String deviceObserved) {
    return 'تعني عبارة $deviceObserved أن هاتفك أبلغ عن إعداد إذن على هذا الجهاز: وليس دليلًا على إرسال بيانات.';
  }

  @override
  String learnEvidenceStep4(String interpretation, String unverified) {
    return 'تمثل عبارة $interpretation شرح Deni بلغة واضحة، بينما تشير عبارة $unverified إلى تفاصيل لم يعثر عليها Enprive. الصمت في السياسة ليس وعدًا أبدًا.';
  }

  @override
  String learnEvidenceStep5(
    String reviewRecommended,
    String noConcern,
    String insufficientEvidence,
  ) {
    return 'تنتهي المراجعات بواحدة من ثلاث نتائج هادئة: $reviewRecommended، أو $noConcern (وهي ليست شهادة أمان أبدًا)، أو $insufficientEvidence.';
  }

  @override
  String learnEvidenceQuickQuestion(String deviceObserved) {
    return 'في شاشة المراجعة، ماذا تعني عبارة \'$deviceObserved\'؟';
  }

  @override
  String get learnEvidenceQuickOption1 => 'أن التطبيق معتمد كآمن للأطفال';

  @override
  String get learnEvidenceQuickOption2 =>
      'أن هاتفك يعرض إعداد هذا الإذن على هذا الجهاز: وليس دليلًا على رفع البيانات';

  @override
  String get learnEvidenceQuickOption3 => 'أن التطبيق رفع بيانات طفلك بالتأكيد';

  @override
  String get learnEvidenceQuickCorrectFeedback =>
      'صحيح. تعكس هذه العلامة حالة إذن Android على هذا الجهاز؛ ولا يمكنها إثبات رفع البيانات أو منح شهادة أمان.';

  @override
  String get learnEvidenceQuickTryAgainFeedback =>
      'ليس تمامًا. تعرض هذه العلامة فقط ما يبلغ عنه هاتفك حول إعداد إذن ما: لا تثبت رفع البيانات أبدًا وليست شهادة أمان أبدًا.';

  @override
  String get learnDiagramEvidencePolicyDetail =>
      'اقتباس دقيق مطابق في نص السياسة';

  @override
  String get learnDiagramEvidencePhoneDetail => 'أذونات الهاتف على هذا الجهاز';

  @override
  String get learnDiagramEvidenceDeniDetail => 'شرح بلغة واضحة من Deni';

  @override
  String get learnDiagramEvidenceUnknownDetail => 'الصمت في السياسة ليس وعدًا';

  @override
  String learnDiagramEvidenceSemantic(
    String sourceMatched,
    String deviceObserved,
    String interpretation,
    String unverified,
  ) {
    return 'أربع طبقات أدلة مستخدمة في شاشة المراجعة في Enprive: 1، $sourceMatched، اقتباس دقيق مطابق في سياسة الخصوصية؛ 2، $deviceObserved، أذونات الهاتف على هذا الجهاز؛ 3، $interpretation، شرح Deni بلغة واضحة؛ و4، مفصولة بخط متقطع، $unverified، لأن الصمت في السياسة ليس وعدًا.';
  }

  @override
  String get learnDiagramCategoriesTitle => 'خمس فئات موضوعية في شاشة المراجعة';

  @override
  String get learnDiagramCategoriesNote =>
      'اللون والأيقونة يحددان الموضوع، وليسا درجة أمان أبدًا.';

  @override
  String learnDiagramCategoriesSemantic(
    String dataCollection,
    String sharing,
    String tracking,
    String retention,
    String parentalControls,
  ) {
    return 'خمس فئات للأدلة تظهر في شاشة المراجعة في Enprive، ولكل منها أيقونتها ولونها: $dataCollection، و$sharing، و$tracking، و$retention، و$parentalControls. اللون والأيقونة يحددان الموضوع، وليسا درجة أمان أبدًا.';
  }

  @override
  String get learnDataCollectionFolderTitle => 'البيانات التي تجمعها التطبيقات';

  @override
  String get learnDataCollectionTitle => 'ما البيانات التي تجمعها التطبيقات';

  @override
  String get learnDataCollectionSubtitle =>
      'الفرق بين ما تكتبه وما يعمل بهدوء في الخلفية';

  @override
  String get learnDataCollectionIntro1 =>
      'تجمع التطبيقات المعلومات بطريقتين. تأتي بعض البيانات مما تدخله بنفسك: اسمك أو بريدك الإلكتروني أو صورك أو تسجيلاتك الصوتية أو إجابات الواجبات. وتُجمع بيانات أخرى تلقائيًا في الخلفية، مثل عنوان IP (العنوان الذي يستخدمه هاتفك على الإنترنت) ومعرّفات الجهاز ومعرّف الإعلانات (رمز تستخدمه الإعلانات للتعرف على هاتفك) وسجلات الأعطال وأوقات فتح التطبيق.';

  @override
  String get learnDataCollectionStep1 =>
      'ما تكتبه: اسمك ومدرستك وبريدك الإلكتروني وصورك ومقاطعك الصوتية وإجابات الواجبات هي بيانات تختار تقديمها.';

  @override
  String get learnDataCollectionStep2 =>
      'ما يعمل بهدوء: يمكن للتطبيق جمع معرّف الإعلانات ومعرّفات الجهاز وعنوان IP وتقارير الأعطال وأوقات الاستخدام دون أن تضغط أي زر. الجمع الهادئ ليس سيئًا تلقائيًا: فهذه الإشارات تساعد التطبيقات على العمل بسلاسة.';

  @override
  String get learnDataCollectionStep3 =>
      'بيانات الأطفال الحساسة: يحمل الموقع وتسجيلات الميكروفون وصور الكاميرا والبيانات الحيوية مثل البصمات الصوتية (بيانات عن جسمك أو صوتك) مخاطر خصوصية أعلى للأطفال.';

  @override
  String get learnDataCollectionStep4 =>
      'ملاحظة حول Play Store: قسم أمان البيانات في Google Play هو وصف المطور نفسه. إنه تلميح وليس دليلًا، ولا يشمل البيانات التي تُعالج على جهازك فقط أو تُحفظ مؤقتًا في الذاكرة.';

  @override
  String get learnDataCollectionQuizQuestion =>
      'أي مما يلي مثال على بيانات تعمل بهدوء في الخلفية؟';

  @override
  String get learnDataCollectionQuizChoiceA => 'صورة ترفعها لملفك الشخصي';

  @override
  String get learnDataCollectionQuizChoiceB => 'معرّف الإعلانات ومعرّفات جهازك';

  @override
  String get learnDataCollectionQuizChoiceC => 'إجابة واجب تكتبها داخل التطبيق';

  @override
  String get learnDataCollectionQuizFeedbackRight =>
      'صحيح: تُجمع معرّفات الإعلانات ومعرّفات الجهاز تلقائيًا دون أن تكتبها.';

  @override
  String get learnDataCollectionQuizFeedbackWrong =>
      'ليس تمامًا: تلك بيانات تدخلها بنفسك. أما البيانات التي تعمل بهدوء فتشمل معرّفات الإعلانات ومعرّفات الجهاز وعنوان IP وأوقات الاستخدام.';

  @override
  String get learnDataCollectionDiagramYouTypeTitle => 'ما تكتبه أو تقدّمه';

  @override
  String get learnDataCollectionDiagramYouTypeItem1 => 'الاسم، البريد، المدرسة';

  @override
  String get learnDataCollectionDiagramYouTypeItem2 => 'الصور والفيديوهات';

  @override
  String get learnDataCollectionDiagramYouTypeItem3 => 'التسجيلات الصوتية';

  @override
  String get learnDataCollectionDiagramYouTypeItem4 => 'إجابات الواجبات';

  @override
  String get learnDataCollectionDiagramRunsQuietlyTitle => 'ما يعمل بهدوء';

  @override
  String get learnDataCollectionDiagramRunsQuietlyItem1 => 'معرّف الإعلانات';

  @override
  String get learnDataCollectionDiagramRunsQuietlyItem2 => 'معرّفات الجهاز';

  @override
  String get learnDataCollectionDiagramRunsQuietlyItem3 => 'عنوان IP';

  @override
  String get learnDataCollectionDiagramRunsQuietlyItem4 =>
      'سجلات الأعطال وأوقات الاستخدام';

  @override
  String get learnDataCollectionDiagramQuietNote =>
      'العمل بهدوء لا يعني أنه سيئ: هذه الإشارات تساعد التطبيقات على العمل بسلاسة.';

  @override
  String get learnDataCollectionDiagramSemanticDescription =>
      'رسم توضيحي مقسّم يعرض فئتين لجمع البيانات. البطاقة العلوية بعنوان \"ما تكتبه أو تقدّمه\" تسرد أربع شرائح: الاسم البريد المدرسة، الصور والفيديوهات، التسجيلات الصوتية، إجابات الواجبات. والبطاقة السفلية بعنوان \"ما يعمل بهدوء\" تسرد أربع شرائح: معرّف الإعلانات، معرّفات الجهاز، عنوان IP، سجلات الأعطال وأوقات الاستخدام. وتقول ملاحظة صغيرة \"العمل بهدوء لا يعني أنه سيئ: هذه الإشارات تساعد التطبيقات على العمل بسلاسة.\" ويجلس Deni أسفلها بوضعية تفكير.';

  @override
  String get learnDataCollectionCheckBridge =>
      'افحص تطبيقًا على هذا الهاتف لمعرفة البيانات التي يجمعها.';

  @override
  String get learnDataCollectionHonestyNote =>
      'يشرح هذا الدرس أنواع البيانات الشائعة. ولا يثبت ما يجمعه أو يرسله أي تطبيق بعينه. وحده نص السياسة الدقيق وإعدادات أذونات هاتفك يمكنهما إظهار ذلك.';

  @override
  String get learnRetentionFolderTitle => 'الاحتفاظ والحذف';

  @override
  String get learnRetentionTitle => 'الاحتفاظ بالبيانات وحذفها';

  @override
  String get learnRetentionSubtitle =>
      'إزالة تثبيت التطبيق لا تمحو البيانات الموجودة بالفعل على خوادم الشركة';

  @override
  String get learnRetentionIntro1 =>
      'عندما تحذف تطبيقًا من هاتفك، تُزال ملفات التطبيق من جهازك، لكن أي بيانات رُفعت بالفعل إلى خوادم الشركة تبقى هناك. ينبغي أن توضح سياسات الخصوصية مدة الاحتفاظ ببياناتك، وكيفية طلب الحذف، وما يحدث للنسخ الاحتياطية، لكن سياسات كثيرة تستخدم عبارات غامضة مثل \"للمدة اللازمة بشكل معقول\".';

  @override
  String get learnRetentionStep1 =>
      'جمع البيانات: أثناء استخدامك التطبيق، تُرسل معلوماتك وتُخزّن على خوادم الشركة.';

  @override
  String get learnRetentionStep2 =>
      'التخزين على الخوادم: يمكن أن تبقى بياناتك على أنظمة الشركة حتى بعد توقفك عن استخدام التطبيق.';

  @override
  String get learnRetentionStep3 =>
      'إزالة التثبيت لا تحذف بيانات الخادم: حذف التطبيق من هاتفك يزيل الملفات المحلية فقط، وليس النسخ الموجودة على خوادم الشركة.';

  @override
  String get learnRetentionStep4 =>
      'طلب الحذف: يمكنك أن تطلب من الشركة حذف حسابك وبياناتك؛ وينبغي أن توضح السياسات المدة التي يستغرقها ذلك.';

  @override
  String get learnRetentionStep5 =>
      'مدة احتفاظ غير معروفة: السياسات التي تقول \"للمدة اللازمة\" أو \"لأغراض تجارية\" تترك موعد الحذف الفعلي غير واضح.';

  @override
  String get learnRetentionQuizQuestion =>
      'ماذا يحدث لبياناتك على خوادم الشركة عندما تزيل تثبيت تطبيق من هاتفك؟';

  @override
  String get learnRetentionQuizChoiceA => 'تُحذف تلقائيًا';

  @override
  String get learnRetentionQuizChoiceB =>
      'قد تبقى على الخوادم: إزالة تثبيت التطبيق لا تحذفها';

  @override
  String get learnRetentionQuizChoiceC => 'تُجهَّل هويتها فورًا';

  @override
  String get learnRetentionQuizFeedbackRight =>
      'صحيح: إزالة التثبيت تزيل التطبيق من هاتفك فقط. وقد تبقى البيانات على خوادم الشركة حتى تطلب حذفها.';

  @override
  String get learnRetentionQuizFeedbackWrong =>
      'ليس تمامًا: إزالة تثبيت التطبيق لا تحذف البيانات المرفوعة بالفعل إلى خوادم الشركة. تحتاج إلى طلب حذف الحساب.';

  @override
  String get learnRetentionDiagramCollected => 'تُجمع البيانات أثناء الاستخدام';

  @override
  String get learnRetentionDiagramStored => 'تُخزّن على خوادم الشركة';

  @override
  String get learnRetentionDiagramUninstall =>
      'تزيل تثبيت التطبيق: تُحذف ملفات الهاتف وتبقى بيانات الخادم';

  @override
  String get learnRetentionDiagramDeleteRequest => 'تطلب حذف الحساب';

  @override
  String get learnRetentionDiagramUnknownTail =>
      'مدة احتفاظ غير معروفة: السياسة تقول \"للمدة اللازمة\"';

  @override
  String get learnRetentionDiagramSemanticDescription =>
      'خط زمني من خمس خطوات يوضح دورة حياة البيانات. الخطوة 1: تُجمع البيانات أثناء الاستخدام، مع أيقونة قاعدة بيانات. الخطوة 2: تُخزّن على خوادم الشركة، مع أيقونة خادم. الخطوة 3: تزيل تثبيت التطبيق: تُحذف ملفات الهاتف وتبقى بيانات الخادم، مع أيقونة هاتف ذكي. الخطوة 4: تطلب حذف الحساب، مع أيقونة سلة مهملات. الخطوة 5: مدة احتفاظ غير معروفة: السياسة تقول \"للمدة اللازمة\"، بسهم متقطع وأيقونة علامة استفهام. ويقف Deni أسفل المخطط حاملًا إيصالًا.';

  @override
  String get learnRetentionCheckBridge =>
      'افحص تطبيقًا على هذا الهاتف لمعرفة ما تقوله سياسته حول الاحتفاظ بالبيانات.';

  @override
  String get learnRetentionHonestyNote =>
      'يصف هذا الدرس أنماط الاحتفاظ الشائعة. ولا يثبت ما تفعله أي شركة بعينها ببياناتك. وحده نص السياسة الدقيق وطلب الحذف يمكنهما إظهار ذلك.';

  @override
  String get learnUnclearPoliciesFolderTitle => 'سياسات غير واضحة';

  @override
  String get learnUnclearPoliciesTitle =>
      'اكتشاف السياسات الغامضة والأزرار الخادعة';

  @override
  String get learnUnclearPoliciesSubtitle =>
      'كيف تميّز الصياغة الغامضة وشاشات الموافقة الضاغطة';

  @override
  String get learnUnclearPoliciesIntro1 =>
      'تستخدم بعض سياسات الخصوصية كلمات فضفاضة تصعّب معرفة ما يحدث لبياناتك فعلًا. كما قد تستخدم شاشات الموافقة حيل تصميم، مثل زر \"قبول الكل\" كبير وساطع بجانب رابط صغير جدًا لـ\"إدارة الإعدادات\"، لدفعك إلى الموافقة دون قراءة.';

  @override
  String get learnUnclearPoliciesStep1 =>
      'علامات ضبابية السياسة: انتبه للعبارات المفتوحة مثل \"قد نشارك مع شركاء موثوقين\" أو \"لأغراض تجارية\" أو \"نحتفظ حسب الحاجة\": فهي تترك التفاصيل الحقيقية غير محددة.';

  @override
  String get learnUnclearPoliciesStep2 =>
      'الصمت ليس وعدًا: إذا لم تذكر السياسة الميكروفون أو الإعلانات أو الموقع أبدًا، فذلك لا يضمن أن التطبيق يتجنبها.';

  @override
  String get learnUnclearPoliciesStep3 =>
      'أساسيات مفقودة: تتضمن السياسة الواضحة تاريخ سريان محددًا وبريدًا للتواصل ومستندًا واحدًا متكاملًا: وليس ملحقًا مخفيًا للأطفال.';

  @override
  String get learnUnclearPoliciesStep4 =>
      'الموافقة تحت الضغط (الأنماط المضللة): أزرار \"قبول الكل\" العملاقة ومربعات التسويق المحددة مسبقًا والطلبات المتكررة المزعجة ومسارات الإلغاء المخفية صُممت للتأثير على اختيارك.';

  @override
  String get learnUnclearPoliciesStep5 =>
      'اختيار متوازن: تعرض الشاشة العادلة زرّي \"السماح\" و\"عدم السماح\" بالتساوي، مع بقاء الخيارات الإضافية غير مفعّلة افتراضيًا.';

  @override
  String get learnUnclearPoliciesQuizQuestion =>
      'أي عبارة في سياسة الخصوصية تُعد إشارة \"ضبابية\" تدل على نقص التفاصيل؟';

  @override
  String get learnUnclearPoliciesQuizChoiceA =>
      'لا نبيع معلوماتك الشخصية لأطراف ثالثة';

  @override
  String get learnUnclearPoliciesQuizChoiceB =>
      'قد نشارك البيانات مع شركاء موثوقين لأغراض تجارية';

  @override
  String get learnUnclearPoliciesQuizChoiceC =>
      'يمكنك طلب الحذف عبر مراسلة privacy@example.com';

  @override
  String get learnUnclearPoliciesQuizFeedbackRight =>
      'صحيح: عبارة \"قد نشارك مع شركاء موثوقين لأغراض تجارية\" غامضة ولا توضح من هم الشركاء ولا ما البيانات التي تُشارك.';

  @override
  String get learnUnclearPoliciesQuizFeedbackWrong =>
      'ليس تمامًا: تلك العبارة محددة وواضحة. أما العبارات الضبابية فتستخدم صياغة مفتوحة مثل \"قد نشارك\" أو \"حسب الحاجة\" دون تفاصيل.';

  @override
  String get learnUnclearPoliciesDiagramClearTitle => 'جملة واضحة في السياسة';

  @override
  String get learnUnclearPoliciesDiagramClearExample =>
      'نجمع اسمك وبريدك الإلكتروني لإنشاء حسابك. ولا نشارك ذلك مع المعلنين.';

  @override
  String get learnUnclearPoliciesDiagramFoggyTitle => 'جملة ضبابية في السياسة';

  @override
  String get learnUnclearPoliciesDiagramFoggyExample =>
      'قد نشارك معلوماتك مع شركاء موثوقين لأغراض تجارية حسب الحاجة.';

  @override
  String get learnUnclearPoliciesDiagramTipsTitle => 'كيف تكتشف الغموض';

  @override
  String get learnUnclearPoliciesDiagramTip1 =>
      'ابحث عن \"قد\" أو \"يمكن\" أو \"حسب الحاجة\": فهي تترك الباب مفتوحًا.';

  @override
  String get learnUnclearPoliciesDiagramTip2 =>
      'تحقق هل تذكر السياسة أسماء الشركات المحددة التي تصلها البيانات.';

  @override
  String get learnUnclearPoliciesDiagramTip3 =>
      'الصمت حول موضوع مثل الإعلانات أو الميكروفون ليس وعدًا بأن التطبيق يتجنبه.';

  @override
  String get learnUnclearPoliciesDiagramSilenceNote =>
      'الصمت في السياسة ليس وعدًا.';

  @override
  String get learnUnclearPoliciesDiagramSemanticDescription =>
      'مقارنة جنبًا إلى جنب بين جملة واضحة في السياسة وأخرى ضبابية. البطاقة اليسرى بعنوان \"واضحة\" تعرض: \"نجمع اسمك وبريدك الإلكتروني لإنشاء حسابك. ولا نشارك ذلك مع المعلنين.\" والبطاقة اليمنى بعنوان \"ضبابية\" تعرض: \"قد نشارك معلوماتك مع شركاء موثوقين لأغراض تجارية حسب الحاجة.\" وأسفلها بطاقة نصائح بعنوان \"كيف تكتشف الغموض\" تسرد ثلاث نصائح: ابحث عن \"قد\" أو \"يمكن\" أو \"حسب الحاجة\": فهي تترك الباب مفتوحًا. تحقق هل تذكر السياسة أسماء الشركات المحددة التي تصلها البيانات. الصمت حول موضوع مثل الإعلانات أو الميكروفون ليس وعدًا بأن التطبيق يتجنبه. وتقرأ ملاحظة على البطاقة الضبابية \"الصمت في السياسة ليس وعدًا.\" ويطل Deni من فوق البطاقات.';

  @override
  String get learnUnclearPoliciesCheckBridge =>
      'افحص تطبيقًا على هذا الهاتف للتحقق من شاشة الموافقة ووضوح سياسته.';

  @override
  String get learnUnclearPoliciesHonestyNote =>
      'يصف هذا الدرس أنماطًا غامضة شائعة. ولا يثبت أن أي تطبيق بعينه يستخدم أنماطًا مضللة أو يخفي ممارسات البيانات. وحدها قراءة السياسة الدقيقة ورؤية شاشة الموافقة الفعلية يمكنهما إظهار ذلك.';

  @override
  String get learnSafeSharingFolderTitle => 'عادات المشاركة الآمنة';

  @override
  String get learnSafeSharingTitle => 'عادات المشاركة الواعية للأطفال';

  @override
  String get learnSafeSharingSubtitle =>
      'توقّف، فكّر، شارك بحذر: خطوات مناسبة لكل عمر عند النشر على الإنترنت';

  @override
  String get learnSafeSharingIntro1 =>
      'قبل نشر صورة أو فيديو أو اسمك أو موقعك، توقّف قليلًا واتبع الخطوات الثلاث: توقّف، فكّر، شارك بحذر. هذا الدرس مخصص للقراءة مع بالغ موثوق. الأطفال الأصغر سنًا (5-7 سنوات) يسألون قبل الضغط. والأكبر سنًا (8-11 سنة) يستخدمون أسماء مستعارة وكلمات مرور قوية. والمراهقون (12-17 سنة) يديرون بصمتهم الرقمية (الأثر الذي تتركه منشوراتك) والتحقق بخطوتين (تحقق إضافي مثل رمز عند تسجيل الدخول).';

  @override
  String get learnSafeSharingStep1 =>
      'توقّف: تمهّل قبل نشر صورة أو فيديو أو اسمك أو مدرستك أو موقعك. اسأل بالغًا موثوقًا إذا لم تكن متأكدًا.';

  @override
  String get learnSafeSharingStep2 =>
      'فكّر: هل يكشف هذا مدرستي أو منزلي أو مكاني الآن؟ هل استأذنت أصدقائي قبل مشاركة صورهم أو الإشارة إليهم؟';

  @override
  String get learnSafeSharingStep3 =>
      'شارك بحذر: شارك فقط مع أشخاص تثق بهم. حافظ على خصوصية تفاصيلك الشخصية مثل اسمك الكامل وتاريخ ميلادك وعنوانك ورقم هاتفك.';

  @override
  String get learnSafeSharingStep4 =>
      'اختبار المقصف المدرسي: هل سأشعر بالارتياح لو شاهد الجميع في المدرسة (أو كل صفي) هذه الصورة أو الرسالة؟ حتى المنشورات التي تختفي يمكن التقاط لقطة شاشة لها لتبقى على الإنترنت دائمًا.';

  @override
  String get learnSafeSharingStep5 =>
      'الأعمار 5-7: اسأل بالغًا موثوقًا قبل كتابة اسمك أو الضغط على النوافذ المنبثقة. الأعمار 8-11: استخدم اسمًا مستعارًا (لا الاسم الحقيقي ولا تاريخ الميلاد ولا المدرسة)، وكلمات مرور قوية، ولا تشارك رموز SMS أو OTP أبدًا (رموز لمرة واحدة تُرسل برسالة نصية، لا تشاركها أبدًا). الأعمار 12-17: راجع إعدادات الخصوصية، وفعّل التحقق بخطوتين، واعرف كيف تبلغ عن المشكلات.';

  @override
  String get learnSafeSharingQuizQuestion =>
      'ما هو \"اختبار المقصف المدرسي\" عند المشاركة على الإنترنت؟';

  @override
  String get learnSafeSharingQuizChoiceA =>
      'مشاركة الأشياء التي تأكلها في المقصف فقط';

  @override
  String get learnSafeSharingQuizChoiceB =>
      'أن تسأل نفسك: هل سأرتاح لو رأى الجميع في المدرسة هذه الصورة أو الرسالة؟';

  @override
  String get learnSafeSharingQuizChoiceC => 'المشاركة خلال استراحة الغداء فقط';

  @override
  String get learnSafeSharingQuizFeedbackRight =>
      'صحيح: يعني اختبار المقصف المدرسي أن تسأل نفسك هل ستشعر بالارتياح لو رأى الجميع ما تنشره.';

  @override
  String get learnSafeSharingQuizFeedbackWrong =>
      'ليس تمامًا: اختبار المقصف المدرسي هو فحص ذهني بسيط: هل ستشعر بالارتياح لو عرض شخص ما منشورك على كل من في المقصف؟';

  @override
  String get learnSafeSharingDiagramStop => 'توقّف: تمهّل قبل أن تنشر';

  @override
  String get learnSafeSharingDiagramThink =>
      'فكّر: هل يكشف هذا مكاني أو من معي؟';

  @override
  String get learnSafeSharingDiagramConnect =>
      'شارك بحذر: مع من تثق بهم فقط، واسأل بالغًا عند الشك';

  @override
  String get learnSafeSharingDiagramCafeteriaTest =>
      'اختبار المقصف المدرسي: هل سأرتاح لو رأى الجميع في المدرسة هذا؟ حتى المنشورات التي تختفي يمكن التقاط لقطة شاشة لها لتبقى على الإنترنت دائمًا.';

  @override
  String get learnSafeSharingDiagramSemanticDescription =>
      'رسم توضيحي من أربعة أجزاء يعلّم عادات المشاركة الواعية. الخطوة 1: توقّف: تمهّل قبل أن تنشر، مع أيقونة يد. الخطوة 2: فكّر: هل يكشف هذا مكاني أو من معي؟ مع أيقونة دماغ. الخطوة 3: شارك بحذر: مع من تثق بهم فقط، واسأل بالغًا عند الشك، مع أيقونة أشخاص. الخطوة 4: بطاقة اختبار المقصف المدرسي تسأل \"هل سأرتاح لو رأى الجميع في المدرسة هذا؟ حتى المنشورات التي تختفي يمكن التقاط لقطة شاشة لها لتبقى على الإنترنت دائمًا.\" ويقف Deni بجانب البطاقة رافعًا يده.';

  @override
  String get learnSafeSharingCheckBridge =>
      'افحص تطبيقًا مع أحد والديك لمعرفة كيف يتعامل مع المشاركة.';

  @override
  String get learnSafeSharingHonestyNote =>
      'يشارك هذا الدرس عادات عامة للمشاركة الواعية. ولا يضمن أن يحمي أي تطبيق ما تشاركه. اقرأ دائمًا سياسة التطبيق واستخدم إعدادات الخصوصية في هاتفك.';

  @override
  String get translationDraftNotice =>
      'بعض الترجمات مسودات مُنشأة بالذكاء الاصطناعي وقد تحتوي على أخطاء. يعمل متحدثون أصليون على مراجعتها.';

  @override
  String get homeQuickSettingsTitle => 'المرافق في الإعدادات السريعة';

  @override
  String get homeQuickSettingsSubtitle =>
      'اسأل Deni عن التطبيق الذي تستخدمه في أي وقت';

  @override
  String get appearanceSectionTitle => 'المظهر';

  @override
  String get themeModeSystem => 'النظام';

  @override
  String get themeModeLight => 'فاتح';

  @override
  String get themeModeDark => 'داكن';

  @override
  String get quickSettingsSectionTitle => 'ربط Enprive بالإعدادات السريعة';

  @override
  String get quickSettingsSectionSubtitle =>
      'أضف Enprive Check إلى لوحة الإعدادات السريعة في Android لتسأل Deni عن التطبيقات دون مغادرة ما تفعله.';

  @override
  String get quickSettingsTileTitle => 'مربع Enprive Check';

  @override
  String get quickSettingsTileSubtitle =>
      'أضف Enprive Check إلى الإعدادات السريعة لتسأل Deni عن التطبيق الذي تستخدمه دون البحث عن Enprive أولاً.';

  @override
  String get quickSettingsStatusAdded => 'تمت الإضافة';

  @override
  String get quickSettingsStatusManual => 'يدوي';

  @override
  String get quickSettingsStatusNotAdded => 'غير مضاف';

  @override
  String get usageAccessStatusGranted => 'ممنوح';

  @override
  String get usageAccessStatusNotGranted => 'غير ممنوح';

  @override
  String get usageAccessTitle =>
      'السماح بالوصول إلى بيانات الاستخدام (اختياري)';

  @override
  String get usageAccessExplanation =>
      'يستخدم Enprive الوصول إلى بيانات الاستخدام فقط عند النقر على Enprive Check لتحديد التطبيق الذي كنت تستخدمه للتو. يساعد ذلك Deni في العثور على التطبيق الصحيح ومعلومات الخصوصية الخاصة به. لا يراقب Enprive شاشتك باستمرار.';

  @override
  String get usageAccessManageLink => 'كيفية الإدارة أو الإلغاء';

  @override
  String get usageAccessManageTitle =>
      'إدارة الوصول إلى بيانات الاستخدام أو إلغاؤه';

  @override
  String get usageAccessManageBody =>
      'الوصول إلى بيانات الاستخدام هو مفتاح خاص في إعدادات Android (وليس نافذة منبثقة تلقائية). يمكنك إيقافه في أي وقت من إعدادات Android -> التطبيقات -> وصول خاص للتطبيقات -> الوصول إلى بيانات الاستخدام -> enprive. يظل Deni قابلاً للاستخدام بدونه عبر اختيار التطبيق يدوياً.';

  @override
  String get openDeniCompanionTitle => 'فتح مرافق Deni';

  @override
  String get openDeniCompanionSubtitle =>
      'افحص أذونات تطبيق حديث أو محدد دون الإعدادات السريعة.';

  @override
  String get btnGotIt => 'حسناً';

  @override
  String get quickSettingsReadyDialogTitle =>
      'Enprive Check جاهز في الإعدادات السريعة';

  @override
  String get quickSettingsReadyDialogBody =>
      'اسحب لأسفل مرتين من أعلى الشاشة وانقر على \"Enprive Check\" في أي وقت تريد أن يشرح فيه Deni أذونات تطبيق.';

  @override
  String get quickSettingsManualDialogTitle => 'إضافة Enprive Check يدوياً';

  @override
  String get quickSettingsManualDialogBody =>
      '1. اسحب لأسفل مرتين من أعلى شاشة Android لفتح الإعدادات السريعة.\n2. انقر على زر التعديل (القلم).\n3. ابحث عن \"Enprive Check\" واسحبه إلى مربعات الإعدادات السريعة النشطة.';

  @override
  String get quickSettingsSnackAdded =>
      'تمت إضافة Enprive Check إلى شريط الإعدادات السريعة.';

  @override
  String get quickSettingsSnackAlreadyAdded =>
      'Enprive Check موجود بالفعل في شريط الإعدادات السريعة.';

  @override
  String get quickSettingsSnackDeclined =>
      'تم رفض الطلب. لن يسأل Enprive مرة أخرى إلا إذا اخترت التعديل في الإعدادات السريعة.';

  @override
  String get quickSettingsSnackManual =>
      'اسحب الإعدادات السريعة لأسفل، وانقر على التعديل، واسحب Enprive Check إلى مربعاتك.';

  @override
  String get quickSettingsSnackUnavailable =>
      'نافذة النظام غير متاحة هنا؛ يمكنك سحب Enprive Check يدوياً من تعديل الإعدادات السريعة.';

  @override
  String get usageAccessOpenFailedSnack =>
      'تعذر فتح إعدادات الوصول إلى بيانات الاستخدام على هذا الجهاز.';

  @override
  String get companionTitle => 'Deni: مرافق Enprive';

  @override
  String get companionSubtitle =>
      'اسأل Deni عن أذونات أحد التطبيقات وما تقوله سياسة الخصوصية الخاصة به.';

  @override
  String get companionTooltipReturnToPrev => 'العودة إلى التطبيق السابق';

  @override
  String get companionTooltipBack => 'رجوع';

  @override
  String get companionLockedBadge => 'محمي بقفل الشاشة';

  @override
  String get companionLockedTitle => 'افتح قفل هاتفك للمتابعة';

  @override
  String get companionLockedBody =>
      'يخفي Enprive أسماء التطبيقات والأذونات المصرّح بها وأدلة المراجعة أثناء قفل الجهاز.';

  @override
  String get companionCheckUnlockBtn => 'التحقق من حالة القفل';

  @override
  String get companionCheckingAppHeadline =>
      'جارٍ التحقق من التطبيق الذي كنت تستخدمه…';

  @override
  String get companionCheckingAppSubtitle =>
      'فحص لمرة واحدة على هذا الهاتف دون مراقبة شاشتك.';

  @override
  String get companionGeneralGuideHeadline => 'دليل أذونات Android العام';

  @override
  String get companionGeneralGuideSubtitle =>
      'لم يتم اختيار تطبيق. يشرح Enprive أذونات Android باستخدام إرشادات محلية فقط.';

  @override
  String companionLookingAtHeadline(String appName) {
    return 'أنت تنظر إلى $appName.';
  }

  @override
  String get companionLookingAtSubtitle =>
      'الأذونات المدرجة أدناه تأتي من التطبيق على هاتفك: يظل Android متحكماً في أي نافذة منبثقة تظهر على الشاشة.';

  @override
  String get companionThisAppFallback => 'هذا التطبيق';

  @override
  String companionSawAppAgo(String appName, int seconds) {
    return 'رصدنا $appName قبل $seconds ثانية. هل هذا صحيح؟';
  }

  @override
  String companionThinkUsingApp(String appName) {
    return 'نعتقد أنك تستخدم $appName. هل هذا صحيح؟';
  }

  @override
  String companionAppIdLine(String packageName) {
    return 'App ID: $packageName';
  }

  @override
  String companionConfirmAppBtn(String appName) {
    return 'تأكيد · $appName';
  }

  @override
  String get companionChooseAnotherAppBtn => 'اختيار تطبيق آخر';

  @override
  String get companionWithoutAppContextBtn => 'دون تحديد تطبيق';

  @override
  String get companionMultipleAppsTitle => 'كانت عدة تطبيقات نشطة للتو';

  @override
  String get companionMultipleAppsPrompt => 'أكّد التطبيق الذي تريد فحصه:';

  @override
  String companionSecondsAgo(int seconds) {
    return 'قبل $seconds ثانية';
  }

  @override
  String get companionSelectAppTitle => 'اختر التطبيق الذي تريد فحصه';

  @override
  String get companionSelectAppBody =>
      'اختر التطبيق يدوياً من التطبيقات المثبتة، أو تابع دون تحديد تطبيق.';

  @override
  String get companionChooseAppManuallyBtn => 'اختيار تطبيق يدوياً';

  @override
  String get companionOpenUsageAccessBtn =>
      'فتح إعدادات الوصول إلى بيانات الاستخدام';

  @override
  String get companionContinueWithoutAppBtn => 'المتابعة دون تحديد تطبيق';

  @override
  String get companionAddTileBtn => 'إضافة مربع Enprive Check';

  @override
  String get companionContinuingWithoutApp => 'المتابعة دون تحديد تطبيق';

  @override
  String get companionSwitchAppBtn => 'تبديل التطبيق';

  @override
  String get companionPermissionsReadLocally =>
      'الأذونات المعروضة أدناه مقروءة مباشرة من هاتفك.';

  @override
  String get companionPickPermissionType => 'اختر نوع إذن لاستكشافه';

  @override
  String get companionPickAppBtn => 'اختيار تطبيق';

  @override
  String get companionCouldNotReadPermsTitle => 'تعذرت قراءة أذونات التطبيق';

  @override
  String get companionCouldNotReadPermsBody =>
      'منع Android فحص أذونات هذا التطبيق.';

  @override
  String get companionUnsurePermBtn => 'لست متأكداً أي إذن';

  @override
  String get companionWhichPermissionPrompt => 'أي إذن تريد فهمه؟';

  @override
  String get companionPermissionsListDisclaimer =>
      'هذه الأذونات يدرجها التطبيق على هاتفك، وليست بالضرورة النافذة المنبثقة الظاهرة على شاشتك الآن.';

  @override
  String get companionNoSensitivePermsMsg =>
      'لا يطلب هذا التطبيق أي أذونات حساسة على هاتفك.';

  @override
  String get companionGuidedMatchTitle =>
      'طابق ما طلبته النافذة المنبثقة على شاشتك';

  @override
  String get companionGuidedMatchSubtitle =>
      'لا يستطيع Enprive قراءة نافذة Android الحالية مباشرة. اختر العبارة الأقرب لما ظهر على الشاشة:';

  @override
  String get companionSection1Title => '1. ماذا يعني هذا الإذن';

  @override
  String get companionSection2Title => '2. ما يطلبه التطبيق على هاتفك';

  @override
  String get companionSection3Title => '3. ما تقوله سياسة الخصوصية الخاصة به';

  @override
  String get companionSection4Title => '4. لماذا قد يرتبط هذا بميزة';

  @override
  String get companionSection4Fallback =>
      'لم يُعثر على تفسير موثّق من المطوّر لهذه الميزة. صِف أدناه الميزة التي كنت تحاول استخدامها إذا أردت أن يتحقق Deni من الصلة.';

  @override
  String get companionSection5Title => '5. ما يظل غير معروف';

  @override
  String get companionSection6Title => '6. أسئلة يمكنك طرحها على Deni';

  @override
  String get companionAddPolicyBtn => 'إضافة سياسة الخصوصية';

  @override
  String get companionCheckUpdatedPolicyBtn => 'فحص سياسة خصوصية محدّثة';

  @override
  String companionVerifyPolicyTitle(String appName) {
    return 'التحقق من السياسة لـ $appName';
  }

  @override
  String get companionFeatureFieldLabel => 'الميزة التي كنت تستخدمها (اختياري)';

  @override
  String get companionFeatureFieldHint =>
      'مثال: مسح رمز QR أو تسجيل تدريب صوتي';

  @override
  String get companionQuestionFieldLabel => 'اسأل Deni سؤالاً';

  @override
  String get companionQuestionFieldHint => 'ماذا يحدث إذا رفضت هذا الإذن؟';

  @override
  String get companionReceiptSavedTitle => 'محفوظ في إيصالات Enprive';

  @override
  String get companionReceiptUnsavedTitle => 'لم تُحفظ المراجعة في Enprive بعد';

  @override
  String get companionReceiptSavedBody =>
      'محفوظ محلياً في أرشيف إيصالات Enprive لديك.';

  @override
  String get companionReceiptUpdatedUnsavedBody =>
      'تُحتفظ مراجعة السياسة المحدّثة في هذه الجلسة فقط. مغادرة المرافق تتجاهل هذه المسودة وتبقي إيصالك المحفوظ دون تغيير.';

  @override
  String get companionReceiptUnsavedBody =>
      'تُحتفظ في هذه الجلسة فقط. مغادرة المرافق ستتجاهلها ما لم تحفظها.';

  @override
  String get companionSaveReceiptBtn => 'حفظ الإيصال في Enprive';

  @override
  String get companionSaveReceiptFailed =>
      'تعذر حفظ الإيصال. محفوظ في هذه الجلسة: حاول مرة أخرى.';

  @override
  String get companionSavedLocalReceiptsSnack =>
      'تم الحفظ في الإيصالات المحلية.';

  @override
  String companionDoneReturnToApp(String appName) {
    return 'تم · العودة إلى $appName';
  }

  @override
  String get companionDoneReturnToPrev => 'تم · العودة إلى التطبيق السابق';

  @override
  String get companionOpenFullAppBtn => 'فتح تطبيق Enprive الكامل';

  @override
  String get companionCloudTimeoutSnack =>
      'استغرق التحليل السحابي وقتاً طويلاً وتوقف قبل الاكتمال.';

  @override
  String get companionAnalysisCancelledSnack => 'تم إلغاء التحليل.';

  @override
  String get companionCloudAnswerTimeoutSnack =>
      'انتهت مهلة الإجابة السحابية بأمان.';

  @override
  String get companionQuestionCancelledSnack => 'تم إلغاء السؤال.';

  @override
  String get companionTileAddedSnack =>
      'تمت إضافة Enprive Check إلى الإعدادات السريعة في Android.';

  @override
  String get companionTileAlreadyAddedSnack =>
      'Enprive Check موجود بالفعل في الإعدادات السريعة.';

  @override
  String get companionTileDeclinedSnack =>
      'تم رفض طلب المربع. يمكنك إضافته في أي وقت من الإعدادات أو تعديل الإعدادات السريعة.';

  @override
  String get companionTileManualSnack =>
      'اسحب الإعدادات السريعة لأسفل مرتين، وانقر على التعديل، واسحب Enprive Check إلى مربعاتك.';

  @override
  String get companionTileUnavailableSnack =>
      'لم يتمكن Android من عرض نافذة الإعدادات السريعة على هذا الجهاز. يمكنك سحب Enprive Check يدوياً من تعديل الإعدادات السريعة.';

  @override
  String get companionUsageOptionalReason =>
      'الوصول إلى بيانات الاستخدام اختياري. يمكنك اختيار تطبيق يدوياً أو السماح بالوصول إلى بيانات الاستخدام للتحديد بنقرة واحدة.';

  @override
  String get companionPermPreciseLocation => 'الموقع الدقيق';

  @override
  String get companionPermBackgroundLocation => 'الموقع في الخلفية';

  @override
  String get companionPermCamera => 'الكاميرا';

  @override
  String get companionPermMicrophone => 'الميكروفون';

  @override
  String get companionPermAdId => 'معرّف الإعلانات من Google';

  @override
  String companionPermDeclaredBy(String permission, String appName) {
    return 'إذن Android ($permission) مصرّح به من قِبل $appName.';
  }

  @override
  String get companionPermStatusAdId => 'مدرج في التطبيق · معرّف الإعلانات';

  @override
  String get companionPermStatusAllowed => 'مدرج في التطبيق · مسموح';

  @override
  String get companionPermStatusNotAllowed => 'مدرج في التطبيق · غير مسموح';

  @override
  String get guidedCatLocation => 'الموقع';

  @override
  String get guidedCatContacts => 'جهات الاتصال';

  @override
  String get guidedCatPhotosMedia => 'الصور والوسائط';

  @override
  String get guidedCatNotifications => 'الإشعارات';

  @override
  String get guidedCatNearbyDevices => 'الأجهزة القريبة';

  @override
  String get guidedCatCalendar => 'التقويم';

  @override
  String get guidedCatPhone => 'الهاتف';

  @override
  String get guidedCatSms => 'الرسائل النصية SMS';

  @override
  String get companionFallbackUsageNotEnabled =>
      'لم يتم تفعيل الوصول إلى بيانات الاستخدام في إعدادات Android.';

  @override
  String get companionFallbackUsageUnavailable =>
      'خدمة Android UsageStatsManager غير متاحة.';

  @override
  String get companionFallbackTransientUi =>
      'ظهرت واجهة نظام Android أو نافذة الأذونات فقط في أحداث الاستخدام الأخيرة؛ اختر التطبيق يدوياً.';

  @override
  String get companionFallbackVisibilityRestricted =>
      'لا يمكن فحص آخر تطبيق نشط بسبب قيود رؤية الحزم في Android. يرجى اختيار تطبيق من القائمة أو لصق سياسته.';

  @override
  String get companionFallbackUnlockRequired =>
      'افتح قفل جهازك قبل عرض سياق التطبيق.';

  @override
  String get consentReasonPolicyTooDetailed =>
      'هذه السياسة مفصّلة جداً للمعالجة بالذكاء الاصطناعي على الجهاز.';

  @override
  String get consentReasonExcerptTooDetailed =>
      'هذا المقتطف مفصّل جداً للمعالجة بالذكاء الاصطناعي على الجهاز.';

  @override
  String get consentReasonOnDeviceUnavailable =>
      'الذكاء الاصطناعي على الجهاز غير متاح على هذا الهاتف الآن.';

  @override
  String get consentReasonOnDeviceCannotAnswer =>
      'لم يتمكن الذكاء الاصطناعي على الجهاز من الإجابة من هذا الجهاز الآن.';

  @override
  String get consentReasonVoiceTooLong =>
      'تتجاوز هذه النتائج الموثّقة حدود الملخص على الجهاز. يمكنك استخدام الملخص دون اتصال الآن أو إرسال النتائج المنقّحة إلى الذكاء الاصطناعي السحابي لمرة واحدة.';

  @override
  String get consentReasonVoiceUnavailable =>
      'الذكاء الاصطناعي على الجهاز غير متاح على هذا الهاتف الآن. جارٍ عرض ملخص Enprive بلغة مبسطة دون اتصال.';

  @override
  String get consentReasonVoiceTimedOut =>
      'انتهت مهلة الملخص على الجهاز. جارٍ عرض ملخص Enprive بلغة مبسطة دون اتصال.';

  @override
  String get unsavedExitTitle => 'هل تريد حفظ مراجعة الخصوصية هذه؟';

  @override
  String get unsavedExitModifiedBody =>
      'تُحذف المراجعات غير المحفوظة عند إغلاق هذه الشاشة، لذا لا يُخزّن شيء على هاتفك دون اختيارك. سيبقى إيصالك المحفوظ الأصلي دون تغيير.';

  @override
  String get unsavedExitDraftBody =>
      'تُحذف المراجعات غير المحفوظة عند إغلاق هذه الشاشة، لذا لا يُخزّن شيء على هاتفك دون اختيارك.';

  @override
  String get unsavedExitDiscardBtn => 'تجاهل دون حفظ';

  @override
  String get unsavedExitContinueBtn => 'متابعة المراجعة';

  @override
  String updatePrivacyPolicyForTitle(String title) {
    return 'تحديث سياسة الخصوصية لـ $title';
  }

  @override
  String get reviewSaveFailedError =>
      'تعذر حفظ الإيصال. ما تزال مسودة المراجعة مفتوحة.';

  @override
  String get reviewRemovedFromReceiptsSnack =>
      'تمت الإزالة من الإيصالات المحفوظة.';

  @override
  String get reviewRemoveFailedSnack => 'تعذرت إزالة الإيصال المحفوظ.';

  @override
  String get reviewModifiedDraftTitle => 'مسودة جديدة من إيصال محفوظ';

  @override
  String get reviewModifiedDraftBody =>
      'احفظ في الإيصالات للاحتفاظ بهذه المراجعة المحدّثة: يبقى إيصالك المحفوظ الأصلي دون تغيير.';

  @override
  String get btnRetrySave => 'إعادة محاولة الحفظ';

  @override
  String get sourceKindUrl => 'رابط ويب عام';

  @override
  String get sourceKindPdf => 'ملف PDF محلي';

  @override
  String get sourceKindDocx => 'ملف Word (DOCX) محلي';

  @override
  String get sourceKindTextFile => 'ملف نصي محلي';

  @override
  String get sourceKindSharedText => 'نص مشترك';

  @override
  String get sourceKindSelectedText => 'نص محدد';

  @override
  String get sourceKindPhonePermissions => 'أذونات الهاتف';

  @override
  String get sourceKindPastedText => 'نص ملصوق';

  @override
  String get extractionStatusExtracted => 'مقروء على هذا الهاتف';

  @override
  String get extractionStatusNone => 'مقدّم على هذا الهاتف';

  @override
  String get extractionStatusUnsupported => 'نوع ملف غير مدعوم';

  @override
  String get extractionStatusTooLarge => 'الملف كبير جداً';

  @override
  String get extractionStatusEmpty => 'لا يوجد نص مقروء';

  @override
  String get extractionStatusReadError => 'تعذرت قراءة الملف';

  @override
  String get extractionStatusPasswordProtected => 'محمي بكلمة مرور';

  @override
  String get extractionStatusPermissionDenied => 'تم رفض الإذن';

  @override
  String get extractionStatusCancelled => 'تم الإلغاء';

  @override
  String advancedDetailsCheckedAt(String timestamp) {
    return 'تم الفحص في: $timestamp';
  }

  @override
  String advancedDetailsCanonicalUrl(String url) {
    return 'الرابط الأساسي: $url';
  }

  @override
  String advancedDetailsRedirectedFrom(String url) {
    return 'أُعيد التوجيه من: $url';
  }

  @override
  String advancedDetailsFileLine(String filename) {
    return 'الملف: $filename';
  }

  @override
  String advancedDetailsStatusSuffix(String status) {
    return 'الحالة: $status';
  }

  @override
  String advancedDetailsSha256Hash(String hash) {
    return 'تجزئة المصدر SHA-256: $hash';
  }

  @override
  String get semanticsPrimaryNavigation => 'التنقل الرئيسي';

  @override
  String semanticsProcessingLocation(String label) {
    return 'مكان المعالجة: $label';
  }

  @override
  String get semanticsDeniMascot => 'Deni، دليلك للخصوصية';

  @override
  String get quoteCollapsibleDefaultHeader => 'مقتطف دقيق من السياسة';

  @override
  String get askMakerCardTitle => 'اسأل مطوّر التطبيق';

  @override
  String get askMakerCardSubtitle =>
      'اكتب رسالة مهذبة تتضمن الاقتباسات الدقيقة التي وجدها Enprive في السياسة.';

  @override
  String get askMakerBtnOpen => 'اكتب رسالة';

  @override
  String get askMakerSingleFindingBtn => 'اسأل مطوّر التطبيق عن هذا الاقتباس';

  @override
  String get askMakerSheetTitle => 'اسأل مطوّر التطبيق';

  @override
  String askMakerQuotesUsedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استناداً إلى $count اقتباس موثّق',
      many: 'استناداً إلى $count اقتباساً موثّقاً',
      few: 'استناداً إلى $count اقتباسات موثّقة',
      two: 'استناداً إلى اقتباسين موثّقين',
      one: 'استناداً إلى اقتباس واحد موثّق',
      zero: 'استناداً إلى 0 اقتباسات موثّقة',
    );
    return '$_temp0';
  }

  @override
  String get askMakerEmailFieldLabel => 'بريد المطوّر الإلكتروني (اختياري)';

  @override
  String get askMakerEmailFoundHint => 'وُجد في نص سياسة الخصوصية';

  @override
  String get askMakerEmailEmptyHint =>
      'أضف عنوان بريد إلكتروني، أو اتركه فارغاً للاختيار داخل تطبيق البريد';

  @override
  String get askMakerSubjectFieldLabel => 'الموضوع';

  @override
  String askMakerDefaultSubject(String appName) {
    return 'أسئلة حول الخصوصية لتطبيق $appName';
  }

  @override
  String get askMakerBodyFieldLabel => 'رسالتك (يمكنك تعديل أي جزء)';

  @override
  String get askMakerResetDraftBtn => 'إعادة المسودة';

  @override
  String get askMakerPolishWithCloudBtn =>
      'تحسين الأسئلة عبر سحابة الذكاء الاصطناعي';

  @override
  String get askMakerPolishingStatus => 'جارٍ تحسين الأسئلة...';

  @override
  String get askMakerConsentTitle => 'تحسين الأسئلة عبر السحابة؟';

  @override
  String get askMakerConsentDisclosure =>
      'لتحسين هذه الأسئلة في السحابة، سيرسل Enprive فقط الاقتباسات الموثّقة المعروضة أعلاه (بعد إخفاء التفاصيل الشخصية) لهذا الطلب الواحد. لن تُرسل تعديلاتك أو عناوين البريد أو تطبيقاتك أو أذونات هاتفك أبداً.';

  @override
  String get askMakerSelfSendNotice =>
      'لا يرسل Enprive أي رسائل نيابة عنك أبداً. أنت تراجعها وترسلها بنفسك.';

  @override
  String get askMakerBtnCopy => 'نسخ';

  @override
  String get askMakerBtnShare => 'مشاركة';

  @override
  String get askMakerBtnEmail => 'افتح في تطبيق البريد';

  @override
  String get askMakerCopiedSnack => 'تم نسخ الرسالة إلى الحافظة.';

  @override
  String get askMakerNoEmailAppSnack =>
      'لم يُعثر على تطبيق بريد إلكتروني على هذا الهاتف. تم نسخ رسالتك إلى الحافظة بدلاً من ذلك.';

  @override
  String get askMakerShareUnavailableSnack =>
      'تعذّر فتح نافذة المشاركة على هذا الهاتف. تم نسخ رسالتك إلى الحافظة بدلاً من ذلك.';

  @override
  String get askMakerCloudFallbackSnack =>
      'تعذّر التحسين السحابي حالياً. سيتم الإبقاء على المسودة المحلية.';

  @override
  String get askMakerReplaceEditsTitle => 'استبدال تعديلاتك؟';

  @override
  String get askMakerReplaceEditsBody =>
      'لقد عدّلت هذه الرسالة. سيؤدي التحسين السحابي إلى تحديث الأسئلة مع الحفاظ على اقتباسات السياسة الدقيقة.';

  @override
  String get askMakerReplaceEditsConfirm => 'تحديث المسودة';

  @override
  String askMakerTemplateGreeting(String appName) {
    return 'مرحباً فريق $appName،';
  }

  @override
  String get askMakerTemplateIntro =>
      'أراجع تطبيقكم لطفل ولديّ بضعة أسئلة حول سياسة الخصوصية الخاصة بكم:';

  @override
  String get askMakerTemplateQuotePrefix => 'تقول سياستكم:';

  @override
  String get askMakerTemplateQuestionPrefix => 'السؤال:';

  @override
  String get askMakerTemplateClosing =>
      'شكراً لمساعدة الآباء والمعلمين على فهم كيفية تعامل تطبيقكم مع بيانات الأطفال.';

  @override
  String get askMakerQuestionSharing =>
      'من هم الشركاء الخارجيون المحددون الذين يتلقون هذه البيانات، وهل يمكنني إيقاف المشاركة الخارجية أو معرّفات الإعلانات لحساب طفل؟';

  @override
  String get askMakerQuestionTracking =>
      'هل يعمل التطبيق للطفل عند إيقاف الوصول إلى الموقع، وكم المدة التي تُحفظ فيها سجلات الموقع؟';

  @override
  String get askMakerQuestionRetention =>
      'هل يمكننا اختيار عدم حفظ تسجيلات الطفل أو عدم استخدامها لتدريب النماذج، وكيف يمكن لولي الأمر أو المعلم طلب الحذف الكامل؟';

  @override
  String get askMakerQuestionDataCollection =>
      'ما الميزات التي تحتاج إلى هذه المعلومات في التطبيق، وهل تُربط بملف الطفل عبر الجلسات؟';

  @override
  String get askMakerQuestionParentalConsent =>
      'ما الميزات التعليمية أو المخصصة للأطفال التي تبقى متاحة عند إيقاف الأذونات الاختيارية؟';

  @override
  String get askMakerPhonePermSectionTitle =>
      'سؤال حول أذونات الهاتف (مرصود على هذا الهاتف، غير مذكور في نص السياسة)';

  @override
  String askMakerPhonePermQuestion(String permissions) {
    return 'على هاتف Android هذا، يطلب التطبيق $permissions، ولم أجد شرحاً لذلك في سياسة الخصوصية. لماذا يطلب التطبيق هذا الإذن، وهل يمكن للطفل استخدام التطبيق دون السماح به؟';
  }

  @override
  String learnVideoTitle(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      many: '$seconds ثانية',
      few: '$seconds ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
      zero: '0 ثانية',
    );
    return 'شاهد هذا الدرس ($_temp0)';
  }

  @override
  String get learnVideoNote => 'يفتح YouTube. لا يتم تحميل أي شيء حتى تضغط.';

  @override
  String get learnVideoButton => 'شاهد على YouTube';

  @override
  String get learnVideoOpenFailed =>
      'تعذّر فتح الفيديو. تأكد من وجود متصفح أو تطبيق YouTube ثم حاول مرة أخرى.';

  @override
  String get watchAppsSettingTitle =>
      'مراقبة التغييرات في التطبيقات التي فحصتها';

  @override
  String get watchAppsSettingSubtitle =>
      'افحص التطبيقات المحفوظة على هذا الهاتف مرة يومياً تقريباً وعند فتح Enprive، ونبّهك عندما يطلب تحديث أذونات جديدة.';

  @override
  String get watchAppsNotifPrimeTitle =>
      'هل تريد تنبيهاً هادئاً إذا تغيّر هذا التطبيق؟';

  @override
  String get watchAppsNotifPrimeBody =>
      'يمكن لتطبيق Enprive فحص تطبيقاتك المحفوظة على هذا الهاتف مرة يومياً تقريباً وإخبارك إذا طلب تحديث إذناً جديداً مثل الموقع أو الكاميرا أو الميكروفون. لا يغادر أي شيء هاتفك.';

  @override
  String get watchAppsNotifPrimeAllowBtn => 'تفعيل التنبيهات';

  @override
  String get watchAppsNotifPrimeSkipBtn => 'الاكتفاء بالتنبيهات داخل التطبيق';

  @override
  String get changeAlertNotifChannelName => 'تغييرات أذونات التطبيقات';

  @override
  String get changeAlertNotifChannelDesc =>
      'تنبيهات عندما يطلب تطبيق محفوظ على هذا الهاتف إذناً حساساً جديداً';

  @override
  String changeAlertNotifTitle(String appName) {
    return 'تغيّرت أذونات $appName';
  }

  @override
  String changeAlertNotifSingleAskedBody(
    String appName,
    String permissionName,
  ) {
    return 'يطلب $appName الآن إذن $permissionName. هل تريد المراجعة؟';
  }

  @override
  String changeAlertNotifSingleAllowedBody(
    String permissionName,
    String appName,
  ) {
    return 'أصبح إذن $permissionName مسموحاً لتطبيق $appName. هل تريد المراجعة؟';
  }

  @override
  String changeAlertNotifMultipleBody(
    String appName,
    int count,
    String permissionName,
  ) {
    return 'يطلب $appName الآن $count أذونات جديدة، منها $permissionName. هل تريد المراجعة؟';
  }

  @override
  String changeAlertBannerTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تغيّر $count تطبيق مفحوص على هذا الهاتف',
      many: 'تغيّر $count تطبيقاً مفحوصاً على هذا الهاتف',
      few: 'تغيّرت $count تطبيقات مفحوصة على هذا الهاتف',
      two: 'تغيّر تطبيقان مفحوصان على هذا الهاتف',
      one: 'تغيّر تطبيق واحد مفحوص على هذا الهاتف',
      zero: 'لم يتغير أي تطبيق مفحوص على هذا الهاتف',
    );
    return '$_temp0';
  }

  @override
  String changeAlertBannerSingleAsked(String appName, String permissionName) {
    return 'يطلب $appName الآن إذن $permissionName.';
  }

  @override
  String changeAlertBannerSingleAllowed(String permissionName, String appName) {
    return 'أصبح إذن $permissionName مسموحاً لتطبيق $appName.';
  }

  @override
  String changeAlertBannerMultiple(
    String appName,
    int count,
    String permissionName,
  ) {
    return 'لدى $appName عدد $count من تغييرات الأذونات، منها $permissionName.';
  }

  @override
  String get changeAlertCardChip => 'تغيّرت الأذونات';

  @override
  String get changeAlertBtnViewChanges => 'ما الذي تغيّر';

  @override
  String whatChangedSheetTitle(String appName) {
    return 'ما الذي تغيّر في $appName';
  }

  @override
  String whatChangedVersionLine(String oldVersion, String newVersion) {
    return 'تم التحديث من $oldVersion إلى $newVersion';
  }

  @override
  String get whatChangedBeforeLabel => 'عندما حفظت هذا الفحص';

  @override
  String get whatChangedNowLabel => 'الآن على هذا الهاتف';

  @override
  String get whatChangedStateNotRequested => 'لم يطلبه التطبيق';

  @override
  String get whatChangedStateRequestedNotAllowed =>
      'يطلبه التطبيق (غير مسموح حالياً)';

  @override
  String get whatChangedStateAllowed => 'مسموح على هذا الهاتف';

  @override
  String get whatChangedWhatItAllowsLabel => 'ما يسمح به هذا الإذن';

  @override
  String whatChangedNewPermissionHeader(String permissionName) {
    return 'إذن جديد: $permissionName';
  }

  @override
  String whatChangedNewlyAllowedHeader(String permissionName) {
    return 'مسموح حديثاً: $permissionName';
  }

  @override
  String whatChangedRemovedNote(String permissions) {
    return 'لم يعد هذا التطبيق يطلب: $permissions';
  }

  @override
  String get whatChangedCalibratedNotice =>
      'يعرض هاتفك ما إذا كان هذا الإذن مطلوباً أو مسموحاً به. ولا يثبت ذلك ما إذا كان التطبيق قد وصل فعلاً إلى البيانات أو أرسلها.';

  @override
  String get whatChangedBtnReviewApp => 'مراجعة هذا التطبيق';

  @override
  String get whatChangedBtnMarkSeen => 'تحديد كمقروء';

  @override
  String whatChangedMarkedSeenSnack(String appName) {
    return 'تم تحديث الحالة المحفوظة لتطبيق $appName.';
  }

  @override
  String get learnChildrensPrivacyFolderTitle => 'حسابات الأطفال';

  @override
  String get learnChildrensPrivacyTitle => 'حسابات الأطفال وحماية الخصوصية';

  @override
  String get learnChildrensPrivacySubtitle =>
      'أربعة أسئلة أساسية تفحصها الأسر والمعلمون في تطبيقات الأطفال';

  @override
  String get learnChildrensPrivacyIntro =>
      'يستحق الأطفال عناية إضافية بالخصوصية أثناء نموهم، وتقع مسؤولية حمايتهم على صانعي التطبيقات والبالغين، لا على الأطفال عند الضغط على «موافق». تختلف قواعد السن من بلد لآخر، لذلك تبحث الأسر والمعلمون عالمياً عن أربع حمايات أساسية في أي تطبيق يستخدمه الأطفال.';

  @override
  String get learnChildrensPrivacyStep1 =>
      'السن وموافقة ولي الأمر: تحقق مما إذا كان التطبيق يطلب إذن ولي الأمر قبل إنشاء حساب لطفل أو مشاركة البيانات خارج التطبيق. تختلف حدود السن حسب البلد (غالباً 13 أو 16 أو 18 عاماً).';

  @override
  String get learnChildrensPrivacyStep2 =>
      'الخصوصية افتراضياً: ابحث عن إعدادات تبدأ خاصة للأطفال، بحيث تكون مشاركة الموقع والملفات العامة وتتبع الإعلانات متوقفة ما لم يختر شخص بالغ غير ذلك.';

  @override
  String get learnChildrensPrivacyStep3 =>
      'بيانات بالحد الأدنى وحذف واضح: ينبغي لتطبيق التعلم أن يطلب فقط ما يحتاجه للعمل، وأن يوضح كيف يمكن لولي الأمر مراجعة بيانات الطفل أو حذفها.';

  @override
  String get learnChildrensPrivacyStep4 =>
      'فصل حسابات الأطفال عن البالغين: عندما يستخدم طفل هاتف ولي الأمر أو حسابه، قد تعامله التطبيقات كشخص بالغ. استخدم حسابات الأطفال أو الملفات الخاضعة للإشراف عند توفرها.';

  @override
  String get learnChildrensPrivacyStep5 =>
      'دليل تثقيفي فقط: يعرض Enprive ما تقوله سياسة الخصوصية والأذونات الموجودة على هذا الهاتف. هذا ليس استشارة قانونية ولا يثبت التزام التطبيق بقوانين أي بلد.';

  @override
  String get learnChildrensPrivacyQuizQuestion =>
      'ما أفضل ما تتحقق منه أولاً عند إعداد تطبيق تعليمي لطفل؟';

  @override
  String get learnChildrensPrivacyQuizChoiceA =>
      'ما إذا كان للتطبيق أيقونة كرتونية ملونة';

  @override
  String get learnChildrensPrivacyQuizChoiceB =>
      'ما إذا كانت موافقة ولي الأمر والإعدادات الخاصة الافتراضية وطريقة حذف البيانات موضحة بوضوح';

  @override
  String get learnChildrensPrivacyQuizChoiceC =>
      'ما إذا كان التطبيق مجانياً في متجر التطبيقات';

  @override
  String get learnChildrensPrivacyQuizFeedbackRight =>
      'صحيح: التحقق من موافقة ولي الأمر والإعدادات الخاصة الافتراضية وخطوات الحذف يوضح كيف يقول التطبيق إنه يتعامل مع بيانات الأطفال.';

  @override
  String get learnChildrensPrivacyQuizFeedbackWrong =>
      'ليس تماماً: الأيقونات والتنزيل المجاني لا يوضحان كيف تُعامل بيانات الطفل. تحقق بدلاً من ذلك من موافقة ولي الأمر والإعدادات الخاصة وخطوات الحذف.';

  @override
  String get learnChildrensPrivacyDiagramPillar1Title =>
      'السن وموافقة ولي الأمر';

  @override
  String get learnChildrensPrivacyDiagramPillar1Detail =>
      'تختلف قواعد السن حسب البلد (غالباً 13 إلى 18). ابحث عن خطوات واضحة لموافقة الوالدين.';

  @override
  String get learnChildrensPrivacyDiagramPillar2Title => 'خاص افتراضياً';

  @override
  String get learnChildrensPrivacyDiagramPillar2Detail =>
      'ينبغي أن تبدأ مشاركة الموقع والملفات العامة وتتبع الإعلانات متوقفة.';

  @override
  String get learnChildrensPrivacyDiagramPillar3Title => 'أقل قدر من البيانات';

  @override
  String get learnChildrensPrivacyDiagramPillar3Detail =>
      'اطلب فقط ما يحتاجه النشاط التعليمي فعلاً.';

  @override
  String get learnChildrensPrivacyDiagramPillar4Title => 'المراجعة والحذف';

  @override
  String get learnChildrensPrivacyDiagramPillar4Detail =>
      'ينبغي أن تتوفر للوالدين طريقة واضحة لمراجعة البيانات أو إيقافها أو محوها.';

  @override
  String get learnChildrensPrivacyDiagramDisclaimer =>
      'أسئلة تطرحها الأسر حول العالم: تختلف القواعد من بلد لآخر، وهذا ليس استشارة قانونية.';

  @override
  String get learnChildrensPrivacyDiagramSemantic =>
      'مخطط من أربعة أركان لأسئلة الخصوصية في تطبيقات الأطفال. 1: السن وموافقة ولي الأمر، تختلف قواعد السن حسب البلد وابحث عن خطوات واضحة لموافقة الوالدين. 2: خاص افتراضياً، ينبغي أن تبدأ مشاركة الموقع والملفات العامة وتتبع الإعلانات متوقفة. 3: أقل قدر من البيانات، اطلب فقط ما يحتاجه النشاط التعليمي فعلاً. 4: المراجعة والحذف، ينبغي أن تتوفر للوالدين طريقة واضحة لمراجعة البيانات أو إيقافها أو محوها. بالأسفل يرفع Deni يده بجانب ملاحظة: أسئلة تطرحها الأسر حول العالم: تختلف القواعد من بلد لآخر، وهذا ليس استشارة قانونية.';

  @override
  String get learnSensorsLocationFolderTitle => 'الموقع والميكروفون والكاميرا';

  @override
  String get learnSensorsLocationTitle => 'الموقع والكاميرا والميكروفون';

  @override
  String get learnSensorsLocationSubtitle =>
      'كيف تعمل مستشعرات الهاتف الحساسة وكيف تحدّ من الوصول إليها';

  @override
  String get learnSensorsLocationIntro =>
      'يمكن لموقع هاتفك والميكروفون والكاميرا أن تكشف مكان الطفل وشكله وما يُقال في المنزل أو الصف. قد تحتاج تطبيقات التعلم أحياناً إلى أحدها لميزة حقيقية، مثل مسح الواجب أو القراءة بصوت عالٍ، لذا من المفيد مراجعة كل إذن بعناية.';

  @override
  String get learnSensorsLocationStep1 =>
      'الموقع (تقريبي مقابل دقيق): يتيح لك Android اختيار «تقريبي» (المنطقة العامة) بدلاً من «دقيق» (المبنى بالضبط)، و«أثناء استخدام التطبيق فقط» بدلاً من «طوال الوقت».';

  @override
  String get learnSensorsLocationStep2 =>
      'الميكروفون: قد تحتاج تطبيقات القراءة أو اللغات إلى الميكروفون أثناء التحدث، بينما لا يحتاجه اختبار صامت عادةً. انتبه للنقطة الخضراء في أعلى شاشة Android عند نشاط الميكروفون.';

  @override
  String get learnSensorsLocationStep3 =>
      'الكاميرا والصور: قد يساعد إذن الكاميرا في مسح ورقة عمل، لكن راجع سياسة الخصوصية لمعرفة هل تبقى الصور على هاتفك أم تُرفع. قد تحمل الصور أيضاً تفاصيل موقع مخفية.';

  @override
  String get learnSensorsLocationStep4 =>
      'راجع الاستخدام الأخير في أي وقت: افتح إعدادات Android ثم لوحة بيانات الخصوصية لترى التطبيقات التي استخدمت الموقع أو الكاميرا أو الميكروفون مؤخراً، وأوقف ما لا تحتاجه.';

  @override
  String get learnSensorsLocationStep5 =>
      'الإذن لا يثبت الإرسال: رؤية إذن مفعّل في Enprive توضح ما يمكن للتطبيق الوصول إليه على هذا الهاتف، ولا تثبت أن التطبيق سجّل صوتاً أو التقط صوراً أو أرسل موقعك.';

  @override
  String get learnSensorsLocationQuizQuestion =>
      'يطلب تطبيق مكتبة محلية أو طقس إذن الموقع. أي خيار يمنح عادةً أكبر قدر من الخصوصية مع استمرار عمله؟';

  @override
  String get learnSensorsLocationQuizChoiceA =>
      'السماح طوال الوقت مع الموقع الدقيق';

  @override
  String get learnSensorsLocationQuizChoiceB =>
      'تشغيل الكاميرا والميكروفون أيضاً احتياطاً';

  @override
  String get learnSensorsLocationQuizChoiceC =>
      'الموقع التقريبي، ومسموح به أثناء استخدام التطبيق فقط';

  @override
  String get learnSensorsLocationQuizFeedbackRight =>
      'صحيح: الموقع التقريبي أثناء استخدام التطبيق يشارك منطقة عامة فقط ويتوقف عند إغلاق التطبيق.';

  @override
  String get learnSensorsLocationQuizFeedbackWrong =>
      'ليس تماماً: معظم التطبيقات اليومية لا تحتاج شارعك الدقيق أو التتبع في الخلفية. ابدأ بالموقع التقريبي أثناء استخدام التطبيق فقط.';

  @override
  String get learnSensorsLocationDiagramLocTitle => 'الموقع';

  @override
  String get learnSensorsLocationDiagramLocSafer =>
      'فضّل الموقع التقريبي أثناء الاستخدام فقط';

  @override
  String get learnSensorsLocationDiagramLocWatch =>
      'اسأل لماذا إذا طلب «طوال الوقت»';

  @override
  String get learnSensorsLocationDiagramMicTitle => 'الميكروفون';

  @override
  String get learnSensorsLocationDiagramMicSafer =>
      'اسمح به فقط لمهام الصوت والتحدث';

  @override
  String get learnSensorsLocationDiagramMicWatch =>
      'انتبه للنقطة الخضراء النشطة في Android';

  @override
  String get learnSensorsLocationDiagramCamTitle => 'الكاميرا';

  @override
  String get learnSensorsLocationDiagramCamSafer =>
      'اسمح بها فقط لمهام المسح أو التصوير';

  @override
  String get learnSensorsLocationDiagramCamWatch =>
      'تحقق هل تبقى الصور على الهاتف أم تُرفع';

  @override
  String get learnSensorsLocationDiagramHonestyNote =>
      'الإذن المفعّل يوضح ما يمكن للتطبيق الوصول إليه، وليس دليلاً على أنه سجّل أو أرسل بيانات.';

  @override
  String get learnSensorsLocationDiagramSemantic =>
      'دليل لثلاثة مستشعرات: الموقع والميكروفون والكاميرا. الموقع: فضّل الموقع التقريبي أثناء الاستخدام فقط، واسأل لماذا إذا طلب طوال الوقت. الميكروفون: اسمح به فقط لمهام الصوت والتحدث، وانتبه للنقطة الخضراء النشطة في Android. الكاميرا: اسمح بها فقط لمهام المسح أو التصوير، وتحقق هل تبقى الصور على الهاتف أم تُرفع. بالأسفل يشير Deni بجانب ملاحظة: الإذن المفعّل يوضح ما يمكن للتطبيق الوصول إليه، وليس دليلاً على أنه سجّل أو أرسل بيانات.';

  @override
  String get learnAskMakerFolderTitle => 'اسأل صانع التطبيق';

  @override
  String get learnAskMakerTitle => 'توجيه سؤال إلى صانع التطبيق';

  @override
  String get learnAskMakerSubtitle =>
      'كيف تحوّل عبارة من السياسة أو إذناً إلى سؤال واضح';

  @override
  String get learnAskMakerIntro =>
      'عندما تكون سياسة الخصوصية غامضة أو يطلب تطبيق إذناً مفاجئاً، لا تحتاج إلى التخمين. كتابة سؤال قصير ومهذب يستند إلى العبارات الدقيقة التي راجعتها هي من أفضل الطرق للحصول على إجابات واضحة قبل أن يستخدم الطفل التطبيق.';

  @override
  String get learnAskMakerStep1 =>
      'ابدأ بدليل حقيقي: انسخ الجملة الدقيقة من سياسة الخصوصية أو اذكر اسم الإذن الذي رأيته على هذا الهاتف ليعرف صانع التطبيق ما تسأل عنه.';

  @override
  String get learnAskMakerStep2 =>
      'اطرح أسئلة محددة: اسأل من يتلقى البيانات، ومدة الاحتفاظ بها، وكيفية حذف حساب الطفل، أو هل تعمل ميزات التعلم عند إيقاف إذن اختياري.';

  @override
  String get learnAskMakerStep3 =>
      'لا تدرج تفاصيل خاصة: لا تكتب أبداً الاسم الكامل للطفل أو مدرسته أو تاريخ ميلاده أو عنوان منزله أو صوره عند مراسلة صانع التطبيق.';

  @override
  String get learnAskMakerStep4 =>
      'أنت تراجع الرسالة وترسلها بنفسك: يساعدك Enprive في صياغة رسالة مهذبة من نص السياسة الذي فحصته، لكنه لا يرسل رسائل نيابةً عنك أبداً. احتفظ بأي رد بجانب إيصالك.';

  @override
  String get learnAskMakerStep5 =>
      'افحص مجدداً إذا تغيرت السياسة: إذا ظل الرد غير واضح أو حدّث التطبيق سياسته لاحقاً، راجع النص الجديد، وشدّد أذونات الهاتف، أو أوقف استخدام التطبيق واطلب الحذف.';

  @override
  String get learnAskMakerQuizQuestion =>
      'عند مراسلة صانع تطبيق للاستفسار عن بند خصوصية غامض، ماذا ينبغي أن تدرج في رسالتك؟';

  @override
  String get learnAskMakerQuizChoiceA =>
      'الاسم الكامل للطفل ومدرسته وتاريخ ميلاده للبحث عن الحساب';

  @override
  String get learnAskMakerQuizChoiceB =>
      'العبارة الدقيقة من السياسة أو الإذن مع سؤال قصير ومحدد دون تفاصيل الطفل الخاصة';

  @override
  String get learnAskMakerQuizChoiceC =>
      'قائمة بجميع التطبيقات الأخرى المثبتة على هاتفك';

  @override
  String get learnAskMakerQuizFeedbackRight =>
      'صحيح: اقتباس السطر الدقيق وطرح سؤال محدد يمنحانك إجابات أوضح مع الحفاظ على خصوصية بيانات الطفل.';

  @override
  String get learnAskMakerQuizFeedbackWrong =>
      'ليس تماماً: لا تشارك أبداً التفاصيل الخاصة للطفل أو التطبيقات المثبتة الأخرى. اقتبس السطر الدقيق من السياسة أو الإذن واطرح سؤالاً واضحاً.';

  @override
  String get learnAskMakerDiagramStep1Title => 'ابدأ بدليل';

  @override
  String get learnAskMakerDiagramStep1Detail =>
      'أشِر إلى الاقتباس الدقيق من السياسة أو إذن الهاتف الذي رأيته.';

  @override
  String get learnAskMakerDiagramStep2Title => 'اطرح سؤالاً واضحاً';

  @override
  String get learnAskMakerDiagramStep2Detail =>
      'اسأل من يحصل على البيانات ومدة بقائها وكيفية حذفها.';

  @override
  String get learnAskMakerDiagramStep3Title => 'راجع وأرسل بنفسك';

  @override
  String get learnAskMakerDiagramStep3Detail =>
      'يساعدك Enprive في المسودة ولا يرسلها عنك أبداً. احتفظ بالرد.';

  @override
  String get learnAskMakerDiagramLeaveOutTitle =>
      'اترك تفاصيل الطفل الخاصة خارج الرسالة';

  @override
  String get learnAskMakerDiagramLeaveOutDetail =>
      'لا تدرج الاسم الكامل للطفل أو المدرسة أو تاريخ الميلاد أو الصور في رسالتك.';

  @override
  String get learnAskMakerDiagramHonestyNote =>
      'رد الشركة هو تصريحها، وليس دليلاً على ما يرسله التطبيق.';

  @override
  String get learnAskMakerDiagramSemantic =>
      'دليل من ثلاث خطوات لسؤال صانع التطبيق. الخطوة 1: ابدأ بدليل، أشِر إلى الاقتباس الدقيق من السياسة أو إذن الهاتف الذي رأيته. الخطوة 2: اطرح سؤالاً واضحاً، اسأل من يحصل على البيانات ومدة بقائها وكيفية حذفها. الخطوة 3: راجع وأرسل بنفسك، يساعدك Enprive في المسودة ولا يرسلها عنك أبداً، واحتفظ بالرد. مربع تذكير متقطع يقول: اترك تفاصيل الطفل الخاصة خارج الرسالة، لا تدرج الاسم الكامل للطفل أو المدرسة أو تاريخ الميلاد أو الصور في رسالتك. بالأسفل يحمل Deni إيصالاً بجانب ملاحظة: رد الشركة هو تصريحها، وليس دليلاً على ما يرسله التطبيق.';

  @override
  String get onDeviceAiStatusLabel => 'الذكاء الاصطناعي على الهاتف';

  @override
  String get onDeviceAiStatusChecking => 'جارٍ الفحص...';

  @override
  String get onDeviceAiStatusReady => 'جاهز على هذا الهاتف';

  @override
  String get onDeviceAiStatusDownloadable =>
      'جاهز للتنزيل عبر Wi-Fi، نستخدم الفاحص دون إنترنت حالياً';

  @override
  String get onDeviceAiStatusDownloading => 'جارٍ تنزيل النموذج على الهاتف...';

  @override
  String onDeviceAiStatusDownloadingPercent(int percent) {
    return 'جارٍ تنزيل النموذج على الهاتف، $percent%';
  }

  @override
  String get onDeviceAiStatusUnsupported =>
      'غير مدعوم على هذا الهاتف، نستخدم الفاحص دون إنترنت';

  @override
  String get onDeviceAiStatusError =>
      'تعذّر الفحص الآن، نستخدم الفاحص دون إنترنت';

  @override
  String get onDeviceAiStatusExplanation =>
      'يفحص Enprive سياسات الخصوصية على هاتفك أولاً دائماً، ولا يستخدم السحابة أبداً إلا إذا وافقت.';

  @override
  String onDeviceAiStatusSemantics(String status) {
    return 'الذكاء الاصطناعي على الهاتف: $status';
  }

  @override
  String get learnResourceTypeVideo => 'فيديو';

  @override
  String get learnResourceTypeArticle => 'مقال';

  @override
  String learnVideoDurationShort(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      many: '$seconds ثانية',
      few: '$seconds ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
      zero: '0 ث',
    );
    return '$_temp0';
  }

  @override
  String learnArticleReadTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'قراءة في $minutes دقيقة',
      many: 'قراءة في $minutes دقيقة',
      few: 'قراءة في $minutes دقائق',
      two: 'قراءة في دقيقتين',
      one: 'قراءة في دقيقة واحدة',
      zero: 'قراءة في 0 دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get learnSectionWatchAndRead => 'شاهد واقرأ';

  @override
  String get learnSectionWatchAndReadSubtitle =>
      'مقاطع فيديو قصيرة ومقالات بلغة واضحة يمكنك فتحها عندما تريد التعمق أكثر.';

  @override
  String get learnArticleNote => 'يفتح Medium. لا يتم تحميل أي شيء حتى تضغط.';

  @override
  String get learnArticleButton => 'اقرأ المقال';

  @override
  String get learnArticleOpenFailed =>
      'تعذّر فتح المقال. تأكد من وجود متصفح أو تطبيق Medium ثم حاول مرة أخرى.';

  @override
  String get learnArticlePolicyTitle =>
      'ما هي سياسة الخصوصية وما لا تستطيع إثباته';

  @override
  String get learnArticlePolicySummary =>
      'لماذا تعدّ الوعود المكتوبة نقطة بداية مفيدة وليست دليلاً على ما يفعله التطبيق.';

  @override
  String get learnArticlePermissionsTitle =>
      'شرح أذونات Android للآباء والمعلمين';

  @override
  String get learnArticlePermissionsSummary =>
      'كيف تعمل أقفال أذونات الهاتف ومتى يتناسب طلب الوصول مع وظيفة التطبيق.';

  @override
  String get learnArticleThirdPartiesTitle =>
      'من يحصل أيضاً على البيانات: الإعلانات والتحليلات والشركات الخارجية';

  @override
  String get learnArticleThirdPartiesSummary =>
      'كيف تتصل الخدمات المساعدة وأدوات التحليل وشبكات الإعلانات بالتطبيقات اليومية.';

  @override
  String get learnArticleEvidenceTitle => 'كيف تقرأ أدلة Enprive';

  @override
  String get learnArticleEvidenceSummary =>
      'كيف يفصل Enprive بين الاقتباسات وأذونات الهاتف والشرح وما لا يزال مجهولاً.';

  @override
  String get learnSectionBehindTheApp => 'قصة التطبيق';

  @override
  String get learnArticleBehindTitle => 'لماذا أنشأت Enprive';

  @override
  String get learnArticleBehindSummary =>
      'القصة وراء نهج Enprive الهادئ الذي يعمل دون إنترنت أولاً للأسر والفصول الدراسية.';
}
