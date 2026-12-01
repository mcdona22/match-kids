import 'package:freezed_annotation/freezed_annotation.dart';

part 'operand_competence_summary.freezed.dart';
part 'operand_competence_summary.g.dart';

@freezed
abstract class OperandCompetenceSummary with _$OperandCompetenceSummary {
  const OperandCompetenceSummary._();

  const factory OperandCompetenceSummary({
    required int operand,
    @Default(0) int attempts,
    @Default(0) int correct,
  }) = _OperandCompetenceSummary;

  factory OperandCompetenceSummary.fromJson(Map<String, dynamic> json) =>
      _$OperandCompetenceSummaryFromJson(json);
}
