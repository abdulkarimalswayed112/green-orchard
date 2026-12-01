import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// UI translations only: product names and descriptions belong to the catalog.
class AppStrings {
  const AppStrings(this.locale);
  final Locale locale;
  bool get isArabic => locale.languageCode == 'ar';
  static const supportedLocales = [Locale('en'), Locale('ar')];
  static const delegate = _AppStringsDelegate();

  String text(String key, [Map<String, Object> values = const {}]) {
    var result = isArabic ? (_arabic[key] ?? key) : key;
    for (final entry in values.entries) {
      result = result.replaceAll('{${entry.key}}', entry.value.toString());
    }
    return result;
  }

  /// Display-only translation: category IDs and server data remain unchanged.
  String categoryName(String name) => isArabic
      ? (_categoryNames[
              name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ')] ??
          name)
      : name;

  static const _categoryNames = <String, String>{
    'healthy snacks': 'وجبات خفيفة صحية',
    'fresh organic fruits': 'فواكه عضوية طازجة',
    'fruit': 'فواكه',
    'fruits': 'فواكه',
    'fresh fruits': 'فواكه طازجة',
    'organic fruits': 'فواكه عضوية',
    'vegetables': 'خضروات',
    'fresh vegetables': 'خضروات طازجة',
    'organic vegetables': 'خضروات عضوية',
    'juice': 'عصائر',
    'juices': 'عصائر',
    'fresh juices': 'عصائر طازجة',
    'cold-pressed juices': 'عصائر معصورة على البارد',
    'cold pressed juices': 'عصائر معصورة على البارد',
    'smoothies': 'سموذي',
    'fruit boxes': 'صناديق فواكه',
    'fruit baskets': 'سلال فواكه',
    'bundles': 'باقات',
  };

  static const _arabic = <String, String>{
    "Green Orchard Market": "Green Orchard Market",
    "Fresh organics & cold-pressed juices":
        "منتجات عضوية طازجة وعصائر معصورة على البارد",
    "Enter your email": "أدخل بريدك الإلكتروني",
    "Enter a valid email": "أدخل بريدًا إلكترونيًا صحيحًا",
    "Enter your password": "أدخل كلمة المرور",
    "Password should be at least 6 characters":
        "يجب أن تتكون كلمة المرور من ٦ أحرف على الأقل",
    "Login failed": "تعذر تسجيل الدخول",
    "Email": "البريد الإلكتروني",
    "Password": "كلمة المرور",
    "Show password": "إظهار كلمة المرور",
    "Hide password": "إخفاء كلمة المرور",
    "Log in": "تسجيل الدخول",
    "New here?": "ليس لديك حساب؟",
    "Create an account": "إنشاء حساب",
    "Create account": "إنشاء حساب",
    "Registration failed": "تعذر إنشاء الحساب",
    "Full name": "الاسم الكامل",
    "Enter your full name": "أدخل اسمك الكامل",
    "Phone (optional)": "رقم الجوال (اختياري)",
    "Enter a valid phone number": "أدخل رقم جوال صحيحًا",
    "Confirm password": "تأكيد كلمة المرور",
    "Passwords don't match": "كلمتا المرور غير متطابقتين",
    "Home": "الرئيسية",
    "Favorites": "المفضلة",
    "Cart": "السلة",
    "Orders": "الطلبات",
    "Discover": "تصفح المنتجات",
    "Log out": "تسجيل الخروج",
    "Log out?": "تسجيل الخروج؟",
    "Cancel": "إلغاء",
    "Store not found": "لم يتم العثور على المتجر",
    "Fresh today": "منتجات طازجة",
    "Search fruits, juices…": "ابحث عن الفواكه والعصائر…",
    "Clear search": "مسح البحث",
    "Filters": "الفلاتر",
    "All": "الكل",
    "No products found": "لم يتم العثور على منتجات",
    "Try another word or clear the filters.": "جرّب كلمة أخرى أو امسح الفلاتر.",
    "Price": "السعر",
    "Available only": "المتوفر فقط",
    "Hide out-of-stock items": "إخفاء المنتجات غير المتوفرة",
    "Reset": "إعادة الضبط",
    "Show results": "عرض النتائج",
    "Open": "مفتوح",
    "Closed": "مغلق",
    "Contact": "تواصل معنا",
    "No favorites yet": "لا توجد مفضلة بعد",
    "Tap the heart on any product to save it here.":
        "اضغط على القلب لحفظ المنتج هنا.",
    "Submit order?": "إرسال الطلب؟",
    "Submit": "إرسال",
    "Order submitted": "تم إرسال الطلب",
    "Close": "إغلاق",
    "Track order": "متابعة الطلب",
    "Couldn't load your cart": "تعذر تحميل السلة",
    "Your cart is empty": "سلتك فارغة",
    "Add fresh produce from the Home tab.": "أضف المنتجات من الصفحة الرئيسية.",
    "My cart": "سلتي",
    "Clear cart?": "إفراغ السلة؟",
    "All items will be removed.": "ستتم إزالة جميع المنتجات.",
    "Clear": "إفراغ",
    "Clear all": "إفراغ السلة",
    "Out of stock — remove to submit": "غير متوفر — احذفه لإرسال الطلب",
    "Estimated total": "الإجمالي التقديري",
    "No online payment — the seller confirms your request.":
        "لا يوجد دفع إلكتروني — يؤكد البائع طلبك.",
    "Submit order": "إرسال الطلب",
    "Couldn't load orders": "تعذر تحميل الطلبات",
    "No orders yet": "لا توجد طلبات بعد",
    "Orders you submit from your cart will show up here.":
        "ستظهر هنا الطلبات التي ترسلها من السلة.",
    "My orders": "طلباتي",
    "Refresh": "تحديث",
    "Order": "الطلب",
    "Refresh status": "تحديث الحالة",
    "Items": "المنتجات",
    "Total": "الإجمالي",
    "Back": "رجوع",
    "In stock": "متوفر",
    "Out of stock": "غير متوفر",
    "No description yet.": "لا يوجد وصف بعد.",
    "Add to cart": "إضافة إلى السلة",
    "Unavailable": "غير متوفر",
    "Remove from favorites": "إزالة من المفضلة",
    "Add to favorites": "إضافة إلى المفضلة",
    "Decrease quantity": "تقليل الكمية",
    "Increase quantity": "زيادة الكمية",
    "You're offline": "أنت غير متصل بالإنترنت",
    "Couldn't load this": "تعذر التحميل",
    "Try again": "إعادة المحاولة",
    "Pending": "قيد الانتظار",
    "Accepted": "تم القبول",
    "Ready": "جاهز للاستلام",
    "Completed": "مكتمل",
    "Request sent to the seller": "تم إرسال الطلب إلى البائع",
    "Seller is preparing your order": "البائع يجهز طلبك",
    "Ready for pickup": "جاهز للاستلام",
    "Order fulfilled": "تم تنفيذ الطلب",
    "No internet connection. Check your network and try again.":
        "لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مجددًا.",
    "Wrong email or password.": "البريد الإلكتروني أو كلمة المرور غير صحيحة.",
    "This email is already registered.": "هذا البريد الإلكتروني مسجل مسبقًا.",
    "Please confirm your email first.": "يرجى تأكيد بريدك الإلكتروني أولًا.",
    "Your cart is empty. Add items before placing an order.":
        "سلتك فارغة. أضف منتجات قبل إرسال الطلب.",
    "One or more items in your cart is out of stock.":
        "أحد منتجات السلة أو أكثر غير متوفر.",
    "Your session expired. Please log in again.":
        "انتهت جلستك. سجل الدخول مجددًا.",
    "You do not have permission to perform this action.":
        "ليس لديك صلاحية لتنفيذ هذا الإجراء.",
    "Something went wrong. Please try again.": "حدث خطأ. يرجى المحاولة مجددًا.",
    "Account created. Check your email, then log in.":
        "تم إنشاء الحساب. تحقق من بريدك الإلكتروني ثم سجل الدخول.",
    "Newest": "الأحدث",
    "Price: low to high": "السعر: من الأقل إلى الأعلى",
    "Price: high to low": "السعر: من الأعلى إلى الأقل",
    "Name": "الاسم",
    "Sort products": "ترتيب المنتجات",
    "Language": "اللغة",
    "{count} items": "عدد المنتجات: {count}",
    "Contact {name}": "التواصل مع {name}",
    "Order {id}": "الطلب {id}",
    "Order status updated: {status}": "تغيرت حالة الطلب إلى: {status}",
    "Added {count} × {name} to your cart":
        "تمت إضافة {count} × {name} إلى السلة",
    "{count} already in your cart": "الكمية الموجودة في السلة: {count}",
    "{price} each": "{price} للوحدة",
    "Remove {name}": "حذف {name}",
    "From Green Orchard Market · {count} items":
        "من \u2066Green Orchard Market\u2069 · عدد المنتجات: {count}",
    "Your {count} items ({total}) will be sent to the seller. No online payment is needed.":
        "سيتم إرسال طلبك بعدد {count} من المنتجات وبإجمالي {total} إلى البائع. لا يلزم دفع إلكتروني.",
    "Order {id} is now Pending. You'll see it update as the seller accepts and prepares it.":
        "طلبك {id} قيد الانتظار الآن. ستتحدث حالته عند قبول البائع له وتجهيزه.",
    "{date}\n{count} items · {total}":
        "{date}\nعدد المنتجات: {count} · {total}",
    "SAR {min} – {max}{plus}": "{min} – {max}{plus} ر.س.",
  };
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();
  @override
  bool isSupported(Locale locale) => AppStrings.supportedLocales
      .any((l) => l.languageCode == locale.languageCode);
  @override
  Future<AppStrings> load(Locale locale) =>
      SynchronousFuture(AppStrings(locale));
  @override
  bool shouldReload(_AppStringsDelegate old) => false;
}

extension TranslationContext on BuildContext {
  AppStrings get strings => Localizations.of<AppStrings>(this, AppStrings)!;
  String tr(String key, [Map<String, Object> values = const {}]) =>
      strings.text(key, values);
}
