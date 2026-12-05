class Validators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الخانة دي مطلوبة';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'اكتب بريدك الإلكتروني';
    }
    final isValid = RegExp(r'^\S+@\S+\.\S+$').hasMatch(value.trim());
    if (!isValid) {
      return 'اكتب بريد إلكتروني صحيح';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'اكتب كلمة المرور';
    }
    if (value.length < 6) {
      return 'كلمة المرور لازم تبقى 6 حروف على الأقل';
    }
    return null;
  }
}