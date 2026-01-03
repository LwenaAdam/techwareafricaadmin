import 'package:intl/intl.dart';

/// Date and time formatting utilities
class AppDateUtils {
  AppDateUtils._();

  static final DateFormat _dateFormat = DateFormat('MMM dd, yyyy');
  static final DateFormat _timeFormat = DateFormat('HH:mm');
  static final DateFormat _dateTimeFormat = DateFormat('MMM dd, yyyy HH:mm');
  static final DateFormat _isoFormat = DateFormat('yyyy-MM-dd');

  /// Format date as "Jan 01, 2026"
  static String formatDate(DateTime date) {
    return _dateFormat.format(date);
  }

  /// Format time as "14:30"
  static String formatTime(DateTime date) {
    return _timeFormat.format(date);
  }

  /// Format as "Jan 01, 2026 14:30"
  static String formatDateTime(DateTime date) {
    return _dateTimeFormat.format(date);
  }

  /// Format as "2026-01-01"
  static String formatIso(DateTime date) {
    return _isoFormat.format(date);
  }

  /// Get relative time string (e.g., "2 hours ago")
  static String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return '$days ${days == 1 ? 'day' : 'days'} ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    }
  }
}

/// Number formatting utilities
class NumberUtils {
  NumberUtils._();

  static final NumberFormat _compactFormat = NumberFormat.compact();
  static final NumberFormat _currencyFormat = NumberFormat.currency(
    symbol: 'TZS ',
    decimalDigits: 0,
  );
  static final NumberFormat _percentFormat = NumberFormat.percentPattern()
    ..maximumFractionDigits = 1;

  /// Format number as compact (e.g., "1.2K", "3.4M")
  static String formatCompact(num number) {
    return _compactFormat.format(number);
  }

  /// Format as currency (e.g., "TZS 1,000,000")
  static String formatCurrency(num amount) {
    return _currencyFormat.format(amount);
  }

  /// Format as percentage (e.g., "45.5%")
  static String formatPercent(double value) {
    return _percentFormat.format(value);
  }

  /// Format with thousands separator
  static String formatWithCommas(num number) {
    return NumberFormat('#,##0').format(number);
  }
}

/// String utilities
class StringUtils {
  StringUtils._();

  /// Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  /// Convert to title case
  static String toTitleCase(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map(capitalize).join(' ');
  }

  /// Truncate string with ellipsis
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Get initials from name
  static String getInitials(String name, {int maxLength = 2}) {
    if (name.isEmpty) return '';
    final parts = name.trim().split(' ');
    if (parts.length == 1) {
      return parts[0]
          .substring(0, maxLength.clamp(1, parts[0].length))
          .toUpperCase();
    }
    return parts
        .take(maxLength)
        .map((part) => part.isNotEmpty ? part[0] : '')
        .join()
        .toUpperCase();
  }

  /// Validate email format
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}

/// Validation utilities
class ValidationUtils {
  ValidationUtils._();

  /// Validate required field
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    return null;
  }

  /// Validate email
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!StringUtils.isValidEmail(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validate password
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  /// Validate min length
  static String? minLength(String? value, int min, [String? fieldName]) {
    if (value == null || value.length < min) {
      return '${fieldName ?? 'This field'} must be at least $min characters';
    }
    return null;
  }
}
