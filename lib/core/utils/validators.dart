/// Simple form validators. Each returns an error message, or null if valid.
class Validators {
  // Basic shape: name@domain.ending (letters, digits, . _ % + - only)
  static final RegExp _emailRegex = RegExp(
    r'^[a-z0-9._%+\-]+@[a-z0-9\-]+(\.[a-z0-9\-]+)+$',
  );

  // Popular providers must be spelled exactly, e.g. gmail.co is rejected.
  static const Map<String, String> _exactDomains = {
    'gmail': 'gmail.com',
    'yahoo': 'yahoo.com',
    'outlook': 'outlook.com',
    'hotmail': 'hotmail.com',
    'icloud': 'icloud.com',
  };

  // Only these domain endings are accepted (the last part of the domain).
  static const Set<String> _allowedEndings = {
    'com', 'net', 'org', 'edu', 'gov', 'info', 'io', 'np', 'in',
    'co', 'uk', 'us', 'ca', 'au',
  };

  static String? name(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Name is required.';
    if (text.length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  static String? email(String? value) {
    final text = (value ?? '').trim().toLowerCase();
    if (text.isEmpty) return 'Email is required.';
    if (!_emailRegex.hasMatch(text)) return 'Enter a valid email address.';

    final domain = text.split('@').last;
    final parts = domain.split('.');
    final provider = parts.first;
    final ending = parts.last;

    final expected = _exactDomains[provider];
    if (expected != null && domain != expected) {
      return 'Did you mean $expected?';
    }
    if (!_allowedEndings.contains(ending)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Password is required.';
    if (text.length < 6) return 'Password must be at least 6 characters.';
    return null;
  }
}
