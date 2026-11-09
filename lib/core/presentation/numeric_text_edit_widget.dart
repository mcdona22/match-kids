import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NumericTextEditWidget extends StatelessWidget {
  const NumericTextEditWidget({
    required this.label,
    required this.controller,
    this.enabled = false,
    this.focusNode,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final bool enabled;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return TextField(
      style: textTheme.headlineSmall,
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      enabled: enabled,
      decoration: InputDecoration(
        isDense: true,
        labelText: label,
        labelStyle: textTheme.titleLarge,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 4.0), // Tighten padding
      ),
    );
  }
}
