import 'package:flutter/material.dart';

import '../../core/equation_solver/equation_solver.dart';
import '../../core/widgets/custom_text_form.dart';

class TwoVarBody extends StatefulWidget {
  const TwoVarBody({super.key});

  @override
  State<TwoVarBody> createState() => _TwoVarBodyState();
}

class _TwoVarBodyState extends State<TwoVarBody> {
  final a1Controller = TextEditingController();
  final b1Controller = TextEditingController();
  final c1Controller = TextEditingController();
  final a2Controller = TextEditingController();
  final b2Controller = TextEditingController();
  final c2Controller = TextEditingController();

  final EquationSolver equationSolver = EquationSolver();
  String resultText = "";

  @override
  void dispose() {
    a1Controller.dispose();
    b1Controller.dispose();
    c1Controller.dispose();
    a2Controller.dispose();
    b2Controller.dispose();
    c2Controller.dispose();
    super.dispose();
  }

  void clear() {
    a1Controller.clear();
    b1Controller.clear();
    c1Controller.clear();
    a2Controller.clear();
    b2Controller.clear();
    c2Controller.clear();
    setState(() => resultText = "");
  }

  void solveEquations() {
    try {
      double a1 = double.parse(a1Controller.text);
      double b1 = double.parse(b1Controller.text);
      double c1 = double.parse(c1Controller.text);
      double a2 = double.parse(a2Controller.text);
      double b2 = double.parse(b2Controller.text);
      double c2 = double.parse(c2Controller.text);

      List<List<double>> equations = [
        [a1, b1, c1],
        [a2, b2, c2],
      ];

      var result = equationSolver.gaussianElimination(equations);

      setState(() {
        if (result["status"] == "unique") {
          var sol = result["solution"];
          List<String> steps = List<String>.from(result["steps"]);
          resultText =
          "✅ Solution:\n x = ${sol[0]}, y = ${sol[1]}\n\n📘 Steps:\n${steps.join('\n')}";
        } else if (result["status"] == "no_solution") {
          resultText = "❌ No Solution\n\nSteps:\n${result["steps"].join('\n')}";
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
      String labelA,
      String labelB,
      String labelC) {
    return Row(
      children: [
        Expanded(
          child: CustomTextForm(
            label: labelA,
            controller: aController,
          ),
        ),
        SizedBox(width: 8),
        Text("x1 +"),
        Expanded(
          child: CustomTextForm(
            label: labelB,
            controller: bController,
          ),
        ),
        SizedBox(width: 8),
        Text("x2 = "),
        Expanded(
          child: CustomTextForm(
            label: labelC,
            controller: cController,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "2-Variable Linear Equations",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            equationRow(a1Controller, b1Controller, c1Controller, "a1", "b1", "c1"),
            SizedBox(height: 20),
            equationRow(a2Controller, b2Controller, c2Controller, "a2", "b2", "c2"),
            SizedBox(height: 30),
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
            SizedBox(height: 30),
            SelectableText(
              resultText,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
