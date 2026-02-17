import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    final localizations = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    if (localizations == null) {
      throw FlutterError('AppLocalizations not found');
    }
    return localizations;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocDelegate();

  bool get isArabic => locale.languageCode == 'ar';

  String t(String key) =>
      _values[locale.languageCode]?[key] ?? _values['en']![key] ?? key;

  String formatDateShort(DateTime date) {
    final month = isArabic
        ? _monthsShortAr[date.month - 1]
        : _monthsShortEn[date.month - 1];
    return '${date.day} $month';
  }

  String formatDateLong(DateTime date) {
    final month = isArabic
        ? _monthsLongAr[date.month - 1]
        : _monthsLongEn[date.month - 1];
    return '${date.day} $month';
  }

  String formatTime(TimeOfDay time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final suffix = time.hour >= 12
        ? (isArabic ? 'م' : 'PM')
        : (isArabic ? 'ص' : 'AM');
    return '$hour:$minute $suffix';
  }

  static const List<String> _monthsShortEn = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> _monthsLongEn = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> _monthsShortAr = [
    'يناير',
    'فبراير',
    'مارس',
    'ابريل',
    'مايو',
    'يونيو',
    'يوليو',
    'اغسطس',
    'سبتمبر',
    'اكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static const List<String> _monthsLongAr = [
    'يناير',
    'فبراير',
    'مارس',
    'ابريل',
    'مايو',
    'يونيو',
    'يوليو',
    'اغسطس',
    'سبتمبر',
    'اكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static const Map<String, Map<String, String>> _values = {
    'en': {
      'appName': 'Evently',
      'route': 'ROUTE',
      'supervisedBy': 'Supervised by Mohamed Nabil',
      'onboardingTitle': 'Personalize Your Experience',
      'onboardingSubtitle':
          'Choose your preferred theme and language to get started.',
      'language': 'Language',
      'theme': 'Theme',
      'english': 'English',
      'arabic': 'Arabic',
      'start': 'Let\'s start',
      'skip': 'Skip',
      'next': 'Next',
      'getStarted': 'Get started',
      'findEventsTitle': 'Find Events That Inspire You',
      'findEventsBody':
          'Dive into a world of events crafted to fit your interests.',
      'planTitle': 'Effortless Event Planning',
      'planBody': 'All-in-one tools to keep every detail organized in seconds.',
      'connectTitle': 'Connect with Friends & Share Moments',
      'connectBody': 'Invite friends, share memories, and celebrate together.',
      'loginTitle': 'Login to your account',
      'emailHint': 'Enter your email',
      'passwordHint': 'Enter your password',
      'forgotPassword': 'Forget Password?',
      'login': 'Login',
      'or': 'Or',
      'loginGoogle': 'Login with Google',
      'noAccount': "Don't have an account?",
      'signup': 'Signup',
      'createAccount': 'Create your account',
      'nameHint': 'Enter your name',
      'confirmPasswordHint': 'Confirm your password',
      'signUp': 'Sign up',
      'alreadyHaveAccount': 'Already have an account?',
      'signUpGoogle': 'Sign up with Google',
      'forgetPasswordTitle': 'Forget Password',
      'resetPassword': 'Reset password',
      'home': 'Home',
      'favorite': 'Favorite',
      'profile': 'Profile',
      'welcomeBack': 'Welcome Back',
      'searchEvents': 'Search for event',
      'all': 'All',
      'sport': 'Sport',
      'birthday': 'Birthday',
      'meeting': 'Meeting',
      'bookClub': 'Book club',
      'art': 'Art',
      'addEvent': 'Add event',
      'editEvent': 'Edit event',
      'eventDetails': 'Event details',
      'title': 'Title',
      'description': 'Description',
      'eventTitleHint': 'Event Title',
      'eventDescriptionHint': 'Event Description...',
      'eventDate': 'Event Date',
      'eventTime': 'Event Time',
      'location': 'Location',
      'locationHint': 'Event location',
      'chooseDate': 'Choose date',
      'chooseTime': 'Choose time',
      'addEventButton': 'Add event',
      'updateEvent': 'Update event',
      'newEvent': 'New Event',
      'darkMode': 'Dark mode',
      'logout': 'Logout',
      'calendar': 'Calendar',
      'settings': 'Settings',
      'filters': 'Filters',
      'favorites': 'Favorites',
      'noEvents': 'No events found',
      'googleCancelled': 'Google sign-in cancelled.',
      'googleFailed': 'Google sign-in failed.',
      'firebaseMissing': 'Firebase is not configured yet.',
      'signingIn': 'Signing in...',
      'welcome': 'Welcome',
    },
    'ar': {
      'appName': 'ايفنتلي',
      'route': 'روت',
      'supervisedBy': 'بإشراف محمد نبيل',
      'onboardingTitle': 'خصص تجربتك',
      'onboardingSubtitle': 'اختر النمط واللغة المفضلة للبدء.',
      'language': 'اللغة',
      'theme': 'النمط',
      'english': 'الانجليزية',
      'arabic': 'العربية',
      'start': 'لنبدأ',
      'skip': 'تخطي',
      'next': 'التالي',
      'getStarted': 'ابدأ',
      'findEventsTitle': 'اعثر على فعاليات تلهمك',
      'findEventsBody': 'اكتشف فعاليات تناسب اهتماماتك.',
      'planTitle': 'تخطيط فعاليات بسهولة',
      'planBody': 'ادوات متكاملة لتنظيم التفاصيل بسرعة.',
      'connectTitle': 'تواصل مع الاصدقاء وشارك اللحظات',
      'connectBody': 'ادع الاصدقاء وشارك الذكريات واحتفل معا.',
      'loginTitle': 'سجل الدخول إلى حسابك',
      'emailHint': 'ادخل البريد الالكتروني',
      'passwordHint': 'ادخل كلمة المرور',
      'forgotPassword': 'نسيت كلمة المرور؟',
      'login': 'تسجيل الدخول',
      'or': 'او',
      'loginGoogle': 'الدخول بواسطة جوجل',
      'noAccount': 'ليس لديك حساب؟',
      'signup': 'انشاء حساب',
      'createAccount': 'انشئ حسابك',
      'nameHint': 'ادخل الاسم',
      'confirmPasswordHint': 'تأكيد كلمة المرور',
      'signUp': 'تسجيل',
      'alreadyHaveAccount': 'لديك حساب بالفعل؟',
      'signUpGoogle': 'التسجيل بواسطة جوجل',
      'forgetPasswordTitle': 'نسيت كلمة المرور',
      'resetPassword': 'اعادة تعيين كلمة المرور',
      'home': 'الرئيسية',
      'favorite': 'المفضلة',
      'profile': 'الملف الشخصي',
      'welcomeBack': 'مرحبا بعودتك',
      'searchEvents': 'ابحث عن فعالية',
      'all': 'الكل',
      'sport': 'رياضة',
      'birthday': 'عيد ميلاد',
      'meeting': 'اجتماع',
      'bookClub': 'نادي الكتاب',
      'art': 'فن',
      'addEvent': 'اضافة فعالية',
      'editEvent': 'تعديل فعالية',
      'eventDetails': 'تفاصيل الفعالية',
      'title': 'العنوان',
      'description': 'الوصف',
      'eventTitleHint': 'عنوان الفعالية',
      'eventDescriptionHint': 'وصف الفعالية...',
      'eventDate': 'تاريخ الفعالية',
      'eventTime': 'وقت الفعالية',
      'location': 'المكان',
      'locationHint': 'مكان الفعالية',
      'chooseDate': 'اختر التاريخ',
      'chooseTime': 'اختر الوقت',
      'addEventButton': 'اضافة فعالية',
      'updateEvent': 'تحديث الفعالية',
      'newEvent': 'فعالية جديدة',
      'darkMode': 'الوضع الداكن',
      'logout': 'تسجيل خروج',
      'calendar': 'التقويم',
      'settings': 'الاعدادات',
      'filters': 'تصفية',
      'favorites': 'المفضلة',
      'noEvents': 'لا توجد فعاليات',
      'googleCancelled': 'تم الغاء تسجيل الدخول.',
      'googleFailed': 'فشل تسجيل الدخول.',
      'firebaseMissing': 'اعدادات فايربيز غير مكتملة.',
      'signingIn': 'جار تسجيل الدخول...',
      'welcome': 'مرحبا',
    },
  };
}

class _AppLocDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocDelegate old) => false;
}
