class CalculatorModel {
  String display = '';
  double? firstNumber;
  String operator = '';
  bool shouldClearDisplay = false;

  String buttonPressed(String label) {
    if (label == 'C') {
      return clear();
    } else if (label == '<-') {
      return backspace();
    } else if (label == '=') {
      return calculate();
    } else if (isOperator(label)) {
      return setOperator(label);
    } else {
      return addNumber(label);
    }
  }

  bool isOperator(String label) {
    return label == '+' ||
        label == '-' ||
        label == '*' ||
        label == '/' ||
        label == '%';
  }

  String clear() {
    display = '';
    firstNumber = null;
    operator = '';
    shouldClearDisplay = false;
    return display;
  }

  String backspace() {
    if (display.isNotEmpty) {
      display = display.substring(0, display.length - 1);
    }
    return display;
  }

  String addNumber(String label) {
    if (shouldClearDisplay) {
      display = '';
      shouldClearDisplay = false;
    }

    if (label == '.') {
      if (display.contains('.')) {
        return display;
      }

      if (display.isEmpty) {
        display = '0';
      }
    }

    display += label;
    return display;
  }

  String setOperator(String selectedOperator) {
    if (display.isEmpty || display == 'Error') {
      return display;
    }

    firstNumber = double.tryParse(display);
    operator = selectedOperator;
    shouldClearDisplay = true;

    return display;
  }

  String calculate() {
    if (firstNumber == null || operator.isEmpty || display.isEmpty) {
      return display;
    }

    double secondNumber = double.tryParse(display) ?? 0;
    double result = 0;

    if (operator == '+') {
      result = firstNumber! + secondNumber;
    } else if (operator == '-') {
      result = firstNumber! - secondNumber;
    } else if (operator == '*') {
      result = firstNumber! * secondNumber;
    } else if (operator == '/') {
      if (secondNumber == 0) {
        display = 'Error';
        firstNumber = null;
        operator = '';
        shouldClearDisplay = true;
        return display;
      }

      result = firstNumber! / secondNumber;
    } else if (operator == '%') {
      result = firstNumber! % secondNumber;
    }

    display = formatResult(result);
    firstNumber = null;
    operator = '';
    shouldClearDisplay = true;

    return display;
  }

  String formatResult(double result) {
    if (result % 1 == 0) {
      return result.toInt().toString();
    }

    return result.toString();
  }
}
