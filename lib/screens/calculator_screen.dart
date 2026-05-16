import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projet/theme/app_colors.dart';
import 'package:projet/widgets/app_widgets.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _expression = '';
  double? _operand1;
  String? _operator;

  void _onDigit(String digit) {
    HapticFeedback.selectionClick();
    setState(() {
      if (_display == '0' && digit != '.') {
        _display = digit;
      } else if (digit == '.' && _display.contains('.')) {
        return;
      } else {
        _display = _display + digit;
      }
    });
  }

  void _onClear() {
    HapticFeedback.mediumImpact();
    setState(() {
      _display = '0';
      _expression = '';
      _operand1 = null;
      _operator = null;
    });
  }

  void _onOperator(String op) {
    HapticFeedback.lightImpact();
    setState(() {
      _operand1 = double.tryParse(_display);
      _operator = op;
      _expression = '$_display $op';
      _display = '0';
    });
  }

  void _onEquals() {
    HapticFeedback.mediumImpact();
    final operand2 = double.tryParse(_display);
    if (_operand1 == null || _operator == null || operand2 == null) return;

    double result;
    switch (_operator) {
      case '+':
        result = _operand1! + operand2;
      case '-':
        result = _operand1! - operand2;
      case '×':
        result = _operand1! * operand2;
      case '÷':
        result = operand2 == 0 ? 0 : _operand1! / operand2;
      default:
        return;
    }

    final formatted = result == result.roundToDouble()
        ? result.toInt().toString()
        : result.toStringAsFixed(6).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');

    setState(() {
      _expression = '$_expression $_display =';
      _display = formatted;
      _operand1 = null;
      _operator = null;
    });
  }

  void _onPercent() {
    final value = double.tryParse(_display);
    if (value == null) return;
    setState(() => _display = (value / 100).toString());
  }

  void _onToggleSign() {
    if (_display.startsWith('-')) {
      setState(() => _display = _display.substring(1));
    } else if (_display != '0') {
      setState(() => _display = '-$_display');
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttons = [
      ['C', '±', '%', '÷'],
      ['7', '8', '9', '×'],
      ['4', '5', '6', '-'],
      ['1', '2', '3', '+'],
      ['0', '.', '='],
    ];

    return FeatureScaffold(
      title: 'Calculatrice',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          children: [
            GlassContainer(
              padding: const EdgeInsets.all(24),
              borderRadius: 28,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (_expression.isNotEmpty)
                    Text(
                      _expression,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        color: AppColors.textMuted,
                      ),
                    ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _display,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Column(
                children: buttons.map((row) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: row.map((label) {
                          final isZero = label == '0';
                          final isOperator = '÷×-+%'.contains(label);
                          final isEquals = label == '=';
                          final isClear = label == 'C';

                          return Expanded(
                            flex: isZero ? 2 : 1,
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: label != row.last ? 10 : 0,
                              ),
                              child: _CalcButton(
                                label: label,
                                isOperator: isOperator,
                                isEquals: isEquals,
                                isClear: isClear,
                                onTap: () {
                                  if (label == 'C') {
                                    _onClear();
                                  } else if (label == '±') {
                                    _onToggleSign();
                                  } else if (label == '%') {
                                    _onPercent();
                                  } else if (label == '=') {
                                    _onEquals();
                                  } else if ('÷×-+'.contains(label)) {
                                    _onOperator(label);
                                  } else {
                                    _onDigit(label);
                                  }
                                },
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CalcButton extends StatefulWidget {
  const _CalcButton({
    required this.label,
    required this.onTap,
    this.isOperator = false,
    this.isEquals = false,
    this.isClear = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isOperator;
  final bool isEquals;
  final bool isClear;

  @override
  State<_CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<_CalcButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final gradient = widget.isEquals
        ? const [Color(0xFFFFD93D), Color(0xFFFF8E53)]
        : widget.isOperator
            ? const [Color(0xFF7C5CFF), Color(0xFF5B8DEF)]
            : null;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.92 : 1,
        duration: const Duration(milliseconds: 80),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: gradient != null
                ? LinearGradient(colors: gradient)
                : LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: widget.isClear ? 0.14 : 0.08),
                      Colors.white.withValues(alpha: 0.03),
                    ],
                  ),
            border: gradient == null
                ? Border.all(color: AppColors.surfaceGlassBorder)
                : null,
          ),
          child: Center(
            child: Text(
              widget.label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: widget.label == '0' ? 24 : 22,
                fontWeight: FontWeight.w700,
                color: gradient != null
                    ? Colors.white
                    : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
