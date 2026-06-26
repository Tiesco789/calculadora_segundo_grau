import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraSG());
}

class CalculadoraSG extends StatelessWidget {
  const CalculadoraSG({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Equação do Segundo Grau',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyCalculadora(title: 'Equação do Segundo Grau'),
    );
  }
}

class MyCalculadora extends StatefulWidget {
  const MyCalculadora({super.key, required this.title});

  final String title;

  @override
  State<MyCalculadora> createState() => MyCalculadoraEstado();
}

class MyCalculadoraEstado extends State<MyCalculadora> {
  double valorA = 0.0;
  double valorB = 0.0;
  double valorC = 0.0;

  double? x1;
  double? x2;
  String? mensagemErro;

  // Valor A
  void _incrementValorA() => setState(() => valorA++);
  void _decrementValorA() => setState(() => valorA--);

  // Valor B
  void _incrementValorB() => setState(() => valorB++);
  void _decrementValorB() => setState(() => valorB--);

  // Valor C
  void _incrementValorC() => setState(() => valorC++);
  void _decrementValorC() => setState(() => valorC--);

  void _calculaSegundoGrau() {
    setState(() {
      mensagemErro = null;
      x1 = null;
      x2 = null;

      if (valorA == 0) {
        mensagemErro = 'Valor de A não pode ser zero.';
        return;
      }

      double delta = (valorB * valorB) - (4 * valorA * valorC);

      if (delta < 0) {
        mensagemErro = 'Delta = ${delta.toStringAsFixed(2)}\nSem raízes reais.';
      } else if (delta == 0) {
        x1 = -valorB / (2 * valorA);
        x2 = x1;
      } else {
        x1 = (-valorB + sqrt(delta)) / (2 * valorA);
        x2 = (-valorB - sqrt(delta)) / (2 * valorA);
      }
    });
  }

  String _formatVal(double v) =>
      v == v.truncateToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

  String _buildFormula() {
    final a = _formatVal(valorA);
    final b = _formatVal(valorB);
    final c = _formatVal(valorC);
    return '${a}x² + ${b}x + $c';
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7B6EAB);
    const lightPurple = Color(0xFFEDE9F6);
    const bgColor = Color(0xFFF8F7FC);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Equação de Segundo Grau',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2D2D2D),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ValueRow(
                label: 'Valor de A',
                value: valorA,
                onIncrement: _incrementValorA,
                onDecrement: _decrementValorA,
                accentColor: purple,
                bgColor: lightPurple,
              ),
              const SizedBox(height: 20),
              _ValueRow(
                label: 'Valor de B',
                value: valorB,
                onIncrement: _incrementValorB,
                onDecrement: _decrementValorB,
                accentColor: purple,
                bgColor: lightPurple,
              ),
              const SizedBox(height: 20),
              _ValueRow(
                label: 'Valor de C',
                value: valorC,
                onIncrement: _incrementValorC,
                onDecrement: _decrementValorC,
                accentColor: purple,
                bgColor: lightPurple,
              ),

              const SizedBox(height: 32),

              Center(
                child: Text(
                  _buildFormula(),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF2D2D2D),
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              if (mensagemErro != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF0F0),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.redAccent.shade100),
                  ),
                  child: Text(
                    mensagemErro!,
                    style: const TextStyle(color: Colors.redAccent, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ),

              if (mensagemErro == null) ...[
                _ResultRow(
                  label: 'X1',
                  value: x1 != null ? x1!.toStringAsFixed(2) : '0.0',
                ),
                const SizedBox(height: 16),
                _ResultRow(
                  label: 'X2',
                  value: x2 != null ? x2!.toStringAsFixed(2) : '0.0',
                ),
              ],

              const SizedBox(height: 40),

              Center(
                child: SizedBox(
                  width: 140,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _calculaSegundoGrau,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF2D2D2D),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: const Text(
                      'Calcular',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _ValueRow extends StatelessWidget {
  final String label;
  final double value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final Color accentColor;
  final Color bgColor;

  const _ValueRow({
    required this.label,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
    required this.accentColor,
    required this.bgColor,
  });

  String get _display =>
      value == value.truncateToDouble()
          ? value.toInt().toString()
          : value.toStringAsFixed(1);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF2D2D2D),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _display,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
              ),
            ],
          ),
        ),
        _SquareButton(icon: Icons.add, onTap: onIncrement, bgColor: bgColor, iconColor: accentColor),
        const SizedBox(width: 10),
        _SquareButton(icon: Icons.remove, onTap: onDecrement, bgColor: bgColor, iconColor: accentColor),
      ],
    );
  }
}

class _SquareButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color bgColor;
  final Color iconColor;

  const _SquareButton({
    required this.icon,
    required this.onTap,
    required this.bgColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;

  const _ResultRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$label = $value',
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: Color(0xFF2D2D2D),
      ),
    );
  }
}