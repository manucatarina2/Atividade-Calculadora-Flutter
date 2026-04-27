import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora SENAI',
      theme: ThemeData(
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const CalculadoraRosaBebe(),
    );
  }
}

class CalculadoraRosaBebe extends StatefulWidget {
  const CalculadoraRosaBebe({super.key});

  @override
  State<CalculadoraRosaBebe> createState() => _CalculadoraRosaBebeState();
}

class _CalculadoraRosaBebeState extends State<CalculadoraRosaBebe> {
  String _display = '0';
  double _primeiroNumero = 0;
  String _operacao = '';
  bool _novaEntrada = true;

  void _adicionarNumero(String numero) {
    setState(() {
      if (_novaEntrada) {
        _display = numero;
        _novaEntrada = false;
      } else {
        if (_display == '0') {
          _display = numero;
        } else {
          _display = _display + numero;
        }
      }
    });
  }

  void _escolherOperacao(String operacao) {
    setState(() {
      _primeiroNumero = double.parse(_display);
      _operacao = operacao;
      _novaEntrada = true;
    });
  }

  void _calcular() {
    setState(() {
      double segundoNumero = double.parse(_display);
      double resultado = 0;

      switch (_operacao) {
        case '+':
          resultado = _primeiroNumero + segundoNumero;
          break;
        case '-':
          resultado = _primeiroNumero - segundoNumero;
          break;
        case '×':
          resultado = _primeiroNumero * segundoNumero;
          break;
        case '÷':
          if (segundoNumero != 0) {
            resultado = _primeiroNumero / segundoNumero;
          } else {
            _display = 'Erro';
            _novaEntrada = true;
            return;
          }
          break;
      }

      if (resultado == resultado.toInt()) {
        _display = resultado.toInt().toString();
      } else {
        _display = resultado.toString();
      }
      
      _novaEntrada = true;
      _operacao = '';
    });
  }

  void _limpar() {
    setState(() {
      _display = '0';
      _primeiroNumero = 0;
      _operacao = '';
      _novaEntrada = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5), 
      body: Center(
        child: Container(
          width: 320, 
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFFFE4E1), 
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, 
            children: [
              const Text(
                'Calculadora SENAI',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFF48FB1),
                ),
              ),
              
              const SizedBox(height: 20),
              
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      _display,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFF06292),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              Row(
                children: [
                  _botao('7', () => _adicionarNumero('7')),
                  const SizedBox(width: 8),
                  _botao('8', () => _adicionarNumero('8')),
                  const SizedBox(width: 8),
                  _botao('9', () => _adicionarNumero('9')),
                  const SizedBox(width: 8),
                  _botao('÷', () => _escolherOperacao('÷'), cor: const Color(0xFFF48FB1)),
                ],
              ),
              
              const SizedBox(height: 8),
              
              Row(
                children: [
                  _botao('4', () => _adicionarNumero('4')),
                  const SizedBox(width: 8),
                  _botao('5', () => _adicionarNumero('5')),
                  const SizedBox(width: 8),
                  _botao('6', () => _adicionarNumero('6')),
                  const SizedBox(width: 8),
                  _botao('×', () => _escolherOperacao('×'), cor: const Color(0xFFF48FB1)),
                ],
              ),
              
              const SizedBox(height: 8),
              
              Row(
                children: [
                  _botao('1', () => _adicionarNumero('1')),
                  const SizedBox(width: 8),
                  _botao('2', () => _adicionarNumero('2')),
                  const SizedBox(width: 8),
                  _botao('3', () => _adicionarNumero('3')),
                  const SizedBox(width: 8),
                  _botao('-', () => _escolherOperacao('-'), cor: const Color(0xFFF48FB1)),
                ],
              ),
              
              const SizedBox(height: 8),
              
              Row(
                children: [
                  _botao('0', () => _adicionarNumero('0')),
                  const SizedBox(width: 8),
                  _botao('C', _limpar, cor: const Color(0xFFFF8A9F)),
                  const SizedBox(width: 8),
                  _botao('=', _calcular, cor: const Color(0xFFF06292)),
                  const SizedBox(width: 8),
                  _botao('+', () => _escolherOperacao('+'), cor: const Color(0xFFF48FB1)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _botao(String texto, VoidCallback onPressed, {Color cor = const Color(0xFFFCE4EC)}) {
    return Expanded(
      child: SizedBox(
        height: 55,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: cor,
            foregroundColor: texto == 'C' || texto == '=' ? Colors.white : const Color(0xFFF06292),
            textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
          child: Text(texto),
        ),
      ),
    );
  }
}