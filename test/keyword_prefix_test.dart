import 'package:expressions/expressions.dart';
import 'package:test/test.dart';

void main() {
  test('identifiers may start with a keyword', () {
    for (var name in [
      'trueCount',
      'falsehood',
      'nullable',
      'thisYear',
      r'true$'
    ]) {
      var expression = Expression.parse(name);
      expect(expression, isA<Variable>(), reason: name);
      expect('$expression', name);
    }
  });

  test('keywords are still parsed', () {
    expect((Expression.parse('true') as Literal).value, true);
    expect((Expression.parse('null') as Literal).value, null);
    expect(Expression.parse('this.a'), isA<MemberExpression>());
  });
}
