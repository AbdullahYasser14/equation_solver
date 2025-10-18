import 'package:flutter/material.dart';

import '../../core/equation_solver/equation_solver.dart';
import '../../core/widgets/custom_text_form.dart';


class ThreeVarBody extends StatefulWidget {
  const ThreeVarBody({super.key});

  @override
  State<ThreeVarBody> createState() => _ThreeVarBodyState();
}

class _ThreeVarBodyState extends State<ThreeVarBody> {
  final a1Controller = TextEditingController();
  final b1Controller = TextEditingController();
  final c1Controller = TextEditingController();
  final d1Controller = TextEditingController();

  final a2Controller = TextEditingController();
  final b2Controller = TextEditingController();
  final c2Controller = TextEditingController();
  final d2Controller = TextEditingController();

  final a3Controller = TextEditingController();
  final b3Controller = TextEditingController();
  final c3Controller = TextEditingController();
  final d3Controller = TextEditingController();

  final EquationSolver equationSolver = EquationSolver();
  String resultText = "";

  @override
  void dispose() {
    a1Controller.dispose();
    b1Controller.dispose();
    c1Controller.dispose();
    d1Controller.dispose();

    a2Controller.dispose();
    b2Controller.dispose();
    c2Controller.dispose();
    d2Controller.dispose();

    a3Controller.dispose();
    b3Controller.dispose();
    c3Controller.dispose();
    d3Controller.dispose();
    super.dispose();
  }

  void clear() {
    a1Controller.clear();
    b1Controller.clear();
    c1Controller.clear();
    d1Controller.clear();

    a2Controller.clear();
    b2Controller.clear();
    c2Controller.clear();
    d2Controller.clear();

    a3Controller.clear();
    b3Controller.clear();
    c3Controller.clear();
    d3Controller.clear();

    setState(() => resultText = "");
  }

  void solveEquations() {
    try {
      // Parse values
      double a1 = double.parse(a1Controller.text);
      double b1 = double.parse(b1Controller.text);
      double c1 = double.parse(c1Controller.text);
      double d1 = double.parse(d1Controller.text);

      double a2 = double.parse(a2Controller.text);
      double b2 = double.parse(b2Controller.text);
      double c2 = double.parse(c2Controller.text);
      double d2 = double.parse(d2Controller.text);

      double a3 = double.parse(a3Controller.text);
      double b3 = double.parse(b3Controller.text);
      double c3 = double.parse(c3Controller.text);
      double d3 = double.parse(d3Controller.text);

      List<List<double>> equations = [
        [a1, b1, c1, d1],
        [a2, b2, c2, d2],
        [a3, b3, c3, d3],
      ];

      var result = equationSolver.gaussianElimination(equations);

      setState(() {
        if (result["status"] == "unique") {
          var sol = result["solution"];
          List<String> steps = List<String>.from(result["steps"]);
          resultText =
          "✅ Solution:\n"
              "x = ${sol[0].toStringAsFixed(3)}, "
              "y = ${sol[1].toStringAsFixed(3)}, "
              "z = ${sol[2].toStringAsFixed(3)}\n\n📘 Steps:\n${steps.join('\n')}";
        } else if (result["status"] == "no_solution") {
          resultText = "❌ No Solution\n\n📘 Steps:\n${result["steps"].join('\n')}";
        } else if (result["status"] == "infinite_solutions") {
          resultText = "♾️ Infinite Solutions\n\n📘 Steps:\n${result["steps"].join('\n')}";
        } else {
          resultText = "⚠️ Unknown case";
        }
      });
    } catch (e) {
      setState(() {
        resultText = "⚠️ Please enter valid numbers.";
      });
    }
  }

  Widget equationRow(
      TextEditingController aController,
      TextEditingController bController,
      TextEditingController cController,
      TextEditingController dController,
      String labelPrefix) {
    return Row(
      children: [
        Expanded(child: CustomTextForm(label: "${labelPrefix}a", controller: aController)),
        SizedBox(width: 8),
        Text("x1 +"),
        Expanded(child: CustomTextForm(label: "${labelPrefix}b", controller: bController)),
        SizedBox(width: 8),
        Text("x2 +"),
        Expanded(child: CustomTextForm(label: "${labelPrefix}c", controller: cController)),
        SizedBox(width: 8),
        Text("x3 ="),
        Expanded(child: CustomTextForm(label: "${labelPrefix}d", controller: dController)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 100),
            Text(
              "3-Variable Linear Equations",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 60),
            equationRow(a1Controller, b1Controller, c1Controller, d1Controller, "1"),
            SizedBox(height: 20),
            equationRow(a2Controller, b2Controller, c2Controller, d2Controller, "2"),
            SizedBox(height: 20),
            equationRow(a3Controller, b3Controller, c3Controller, d3Controller, "3"),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: clear,
              child: Text("Clear", style: TextStyle(fontSize: 20)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: solveEquations,
              child: Text("Solve", style: TextStyle(fontSize: 20)),
            ),
            SizedBox(height: 20),
            Text(
              resultText,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
