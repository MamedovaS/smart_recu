import 'package:flutter_test/flutter_test.dart';
import 'package:smart_recu/core/validators.dart';

void main() {
  test('name rejects digits', () {
    expect(Validators.name('Olena'), isNull);
    expect(Validators.name('Olena2'), isNotNull);
    expect(Validators.name('O'), isNotNull);
  });

  test('email needs @ and domain', () {
    expect(Validators.email('a@b.com'), isNull);
    expect(Validators.email('a.b.com'), isNotNull);
  });

  test('password needs letters and digits', () {
    expect(Validators.password('abc123'), isNull);
    expect(Validators.password('abcdef'), isNotNull);
    expect(Validators.password('a1'), isNotNull);
  });

  test('matches compares with the original value', () {
    final String? Function(String?) check = Validators.matches(() => 'x1');
    expect(check('x1'), isNull);
    expect(check('x2'), isNotNull);
  });
}
