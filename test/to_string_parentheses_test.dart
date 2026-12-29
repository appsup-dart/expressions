import 'package:expressions/expressions.dart';
import 'package:test/test.dart';

void main() {
  test('toString keeps the meaning of the expression', () {
    const evaluator = ExpressionEvaluator();
    var context = <String, dynamic>{'a': 8};
    for (var source in [
      'a-(2-1)',
      'a/(4/2)',
      '-(a+1)',
      '(a>1 ? 2 : 3)+1',
      '(a>1 ? false : true) ? 1 : 2',
      '(-a).abs()',
    ]) {
      var printed = Expression.parse(source).toString();
      expect(printed, source);
      if (source.contains('abs')) continue;
      expect(evaluator.eval(Expression.parse(printed), context),
          evaluator.eval(Expression.parse(source), context),
          reason: source);
    }
  });
}
