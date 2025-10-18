import 'package:flutter/material.dart';

import '../../core/equation_solver/equation_solver.dart';
import '../../core/widgets/custom_text_form.dart';

class FourVarBody extends StatefulWidget {
  const FourVarBody({super.key});

  @override
  State<FourVarBody> createState() => _FourVarBodyState();
}

class _FourVarBodyState extends State<FourVarBody> {
  final a1Controller = TextEditingController();
  final b1Controller = TextEditingController();
  final c1Controller = TextEditingController();
  final d1Controller = TextEditingController();
  final e1Controller = TextEditingController();

  final a2Controller = TextEditingController();
  final b2Controller = TextEditingController();
  final c2Controller = TextEditingController();
  final d2Controller = TextEditingController();
  final e2Controller = TextEditingController();

  final a3Controller = TextEditingController();
  final b3Controller = TextEditingController();
  final c3Controller = TextEditingController();
  final d3Controller = TextEditingController();
  final e3Controller = TextEditingController();

  final a4Controller = TextEditingController();
  final b4Controller = TextEditingController();
  final c4Controller = TextEditingController();
  final d4Controller = TextEditingController();
  final e4Controller = TextEditingController();

  final EquationSolver equationSolver = EquationSolver();
  String resultText = "";

  @override
  void dispose() {
    [
      a1Controller, b1Controller, c1Controller, d1Controller, e1Controller,
      a2Controller, b2Controller, c2Controller, d2Controller, e2Controller,
      a3Controller, b3Controller, c3Controller, d3Controller, e3Controller,
      a4Controller, b4Controller, c4Controller, d4Controller, e4Controller
    ].forEach((c) => c.dispose());
    super.dispose();
  }

  void clear() {
    [
      a1Controller, b1Controller, c1Controller, d1Controller, e1Controller,
      a2Controller, b2Controller, c2Controller, d2Controller, e2Controller,
      a3Controller, b3Controller, c3Controller, d3Controller, e3Controller,
      a4Controller, b4Controller, c4Controller, d4Controller, e4Controller
    ].forEach((c) => c.clear());
    setState(() => resultText = "");
  }

  void solveEquations() {
    try {
      List<List<double>> equations = [
        [
          double.parse(a1Controller.text),
          double.parse(b1Controller.text),
          double.parse(c1Controller.text),
          double.parse(d1Controller.text),
          double.parse(e1Controller.text)
        ],
        [
          double.parse(a2Controller.text),
          double.parse(b2Controller.text),
          double.parse(c2Controller.text),
          double.parse(d2Controller.text),
          double.parse(e2Controller.text)
        ],
        [
          double.parse(a3Controller.text),
          double.parse(b3Controller.text),
          double.parse(c3Controller.text),
          double.parse(d3Controller.text),
          double.parse(e3Controller.text)
        ],
        [
          double.parse(a4Controller.text),
          double.parse(b4Controller.text),
          double.parse(c4Controller.text),
          double.parse(d4Controller.text),
          double.parse(e4Controller.text)
        ],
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
              "z = ${sol[2].toStringAsFixed(3)}, "
              "w = ${sol[3].toStringAsFixed(3)}\n\n📘 Steps:\n${steps.join('\n')}";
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
      TextEditingController a, TextEditingController b, TextEditingController c,
      TextEditingController d, TextEditingController e, String labelPrefix) {
    return Row(
      children: [
        Expanded(child: CustomTextForm(label: "${labelPrefix}a", controller: a)),
        SizedBox(width: 8),
        Text("x1 +"),
        Expanded(child: CustomTextForm(label: "${labelPrefix}b", controller: b)),
        SizedBox(width: 8),
        Text("x2 +"),
        Expanded(child: CustomTextForm(label: "${labelPrefix}c", controller: c)),
        SizedBox(width: 8),
        Text("x3 +"),
        Expanded(child: CustomTextForm(label: "${labelPrefix}d", controller: d)),
        SizedBox(width: 8),
        Text("x4 ="),
        Expanded(child: CustomTextForm(label: "${labelPrefix}e", controller: e)),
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
              "4-Variable Linear Equations",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 60),
            equationRow(a1Controller, b1Controller, c1Controller, d1Controller, e1Controller, "1"),
            SizedBox(height: 20),
            equationRow(a2Controller, b2Controller, c2Controller, d2Controller, e2Controller, "2"),
            SizedBox(height: 20),
            equationRow(a3Controller, b3Controller, c3Controller, d3Controller, e3Controller, "3"),
            SizedBox(height: 20),
            equationRow(a4Controller, b4Controller, c4Controller, d4Controller, e4Controller, "4"),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: clear,
              child: Text("Clear", style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: solveEquations,
              child: Text("Solve", style: TextStyle(fontSize: 20, color: Colors.white)),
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
