class EquationSolver {
  Map<String, dynamic> gaussianElimination(List<List<double>> matrix) {
    int n = matrix.length;
    List<String> steps = [];

    // الخطوة 1: تحويل المصفوفة لمثلث علوي
    for (int i = 0; i < n; i++) {
      // Pivot check
      if (matrix[i][i] == 0) {
        bool swapped = false;
        for (int k = i + 1; k < n; k++) {
          if (matrix[k][i] != 0) {
            var temp = matrix[i];
            matrix[i] = matrix[k];
            matrix[k] = temp;
            swapped = true;
            steps.add("🔁 Swap Row ${i + 1} with Row ${k + 1}");
            break;
          }
        }
        if (!swapped) {
          return {"status": "no_solution", "steps": steps};
        }
      }

      // جعل العنصر الرئيسي = 1
      double pivot = matrix[i][i];
      for (int j = i; j < n + 1; j++) {
        matrix[i][j] /= pivot;
      }
      steps.add("Divide Row ${i + 1} by pivot $pivot: ${matrix[i]}");

      // تصفير العناصر تحت المحور
      for (int k = i + 1; k < n; k++) {
        double factor = matrix[k][i];
        for (int j = i; j < n + 1; j++) {
          matrix[k][j] -= factor * matrix[i][j];
        }
        steps.add("R${k + 1} = R${k + 1} - ($factor)*R${i + 1}: ${matrix[k]}");
      }
    }

    // الخطوة 2: الحل العكسي (Back Substitution)
    List<double> solution = List.filled(n, 0);
    for (int i = n - 1; i >= 0; i--) {
      solution[i] = matrix[i][n];
      for (int j = i + 1; j < n; j++) {
        solution[i] -= matrix[i][j] * solution[j];
      }
      // تقريب القيم
      solution[i] = double.parse(solution[i].toStringAsFixed(3));
    }
    steps.add("✅ Final Solution: $solution");

    return {
      "status": "unique",
      "solution": solution,
      "steps": steps,
    };
  }
}
