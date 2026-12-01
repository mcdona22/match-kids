import 'package:freezed_annotation/freezed_annotation.dart';

part 'problem.freezed.dart';

@freezed
abstract class Problem with _$Problem {
  const Problem._();

  const factory Problem({
    required int op1,
    required int op2,
    int? answer,
  }) = _Problem;

  bool get correct => answer != null && op1 * op2 == answer;
}
