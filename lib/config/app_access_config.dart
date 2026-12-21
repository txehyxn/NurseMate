/// NurseMate의 앱 잠금 설정입니다.
///
/// 잠금 비밀번호는 소스에 하드코딩하지 않고 빌드 시 주입합니다.
///
/// ```powershell
/// flutter build web --dart-define=NURSEMATE_ACCESS_CODE=YOUR_ACCESS_CODE
/// ```
///
/// `NURSEMATE_ACCESS_CODE`가 비어 있거나 플레이스홀더이면 앱 잠금을 비활성화하고
/// 잠금 화면 없이 앱을 엽니다.
abstract final class AppAccessConfig {
  static const String accessCode = String.fromEnvironment(
    'NURSEMATE_ACCESS_CODE',
  );

  /// 앱 잠금 사용 여부. 잠금 비밀번호가 주입된 빌드에서만 true입니다.
  static bool get isLockEnabled => isLockEnabledFor(accessCode);

  /// 주어진 잠금 비밀번호로 잠금 기능을 사용할 수 있는지 확인합니다.
  static bool isLockEnabledFor(String code) => isResolvedValue(code);

  /// 입력값이 잠금 비밀번호와 일치하는지 확인합니다.
  /// 잠금 비밀번호가 설정되지 않은 빌드에서는 항상 false입니다.
  static bool matches(String input, {String? code}) {
    final expected = code ?? accessCode;
    return isResolvedValue(expected) && input == expected;
  }

  /// 값이 비어 있거나 확장되지 않은 플레이스홀더인지 확인합니다.
  static bool isResolvedValue(String value) {
    final normalized = value.trim();
    return normalized.isNotEmpty &&
        !normalized.startsWith(r'$') &&
        !normalized.startsWith('%') &&
        !normalized.contains('YOUR_');
  }
}

/// 최초 잠금 해제 여부를 저장하는 SharedPreferences 키입니다.
const String nurseMateUnlockedKey = 'isUnlocked';
