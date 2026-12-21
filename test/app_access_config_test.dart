import 'package:flutter_test/flutter_test.dart';
import 'package:nursemate/config/app_access_config.dart';

void main() {
  test('비어 있거나 확장되지 않은 플레이스홀더는 잠금 비밀번호로 인정하지 않는다', () {
    expect(AppAccessConfig.isResolvedValue(''), isFalse);
    expect(AppAccessConfig.isResolvedValue('   '), isFalse);
    expect(AppAccessConfig.isResolvedValue(r'$NURSEMATE_ACCESS_CODE'), isFalse);
    expect(AppAccessConfig.isResolvedValue('%NURSEMATE_ACCESS_CODE%'), isFalse);
    expect(AppAccessConfig.isResolvedValue('YOUR_ACCESS_CODE'), isFalse);
  });

  test('주입된 잠금 비밀번호로 입력값 일치를 검사한다', () {
    expect(AppAccessConfig.isResolvedValue('1234abcd'), isTrue);
    expect(AppAccessConfig.matches('1234abcd', code: '1234abcd'), isTrue);
    expect(AppAccessConfig.matches('wrong-code', code: '1234abcd'), isFalse);
    expect(AppAccessConfig.matches('', code: ''), isFalse);
    expect(
      AppAccessConfig.matches('YOUR_ACCESS_CODE', code: 'YOUR_ACCESS_CODE'),
      isFalse,
    );
  });
}
