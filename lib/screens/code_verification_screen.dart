import 'package:flutter/material.dart';

class CodeVerificationScreen extends StatefulWidget {
  final String phoneNumber;

  const CodeVerificationScreen({super.key, required this.phoneNumber});

  @override
  State<CodeVerificationScreen> createState() => _CodeVerificationScreenState();
}

class _CodeVerificationScreenState extends State<CodeVerificationScreen> {
  final List<TextEditingController> _codeControllers =
  List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());
  String _enteredCode = '';

  @override
  void initState() {
    super.initState();
    _setupFocusListeners();
    _sendVerificationCode();
  }

  void _setupFocusListeners() {
    for (int i = 0; i < _focusNodes.length; i++) {
      _focusNodes[i].addListener(() {
        if (!_focusNodes[i].hasFocus && _codeControllers[i].text.isEmpty) {
          if (i > 0) _focusNodes[i-1].requestFocus();
        }
      });
    }
  }

  Future<void> _sendVerificationCode() async {
    print('Отправка кода на номер: ${widget.phoneNumber}');

    try {
      // Заглушка - здесь будет вызов вашего бэкенда
      // await AuthService.sendVerificationCode(widget.phoneNumber);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Код отправлен на ${widget.phoneNumber}')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка отправки кода: $e')),
      );
    }
  }

  void _onCodeChanged(int index, String value) {
    if (value.length == 1 && index < 3) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    _updateEnteredCode();

    if (_enteredCode.length == 4) {
      _verifyCode();
    }
  }

  void _updateEnteredCode() {
    setState(() {
      _enteredCode = _codeControllers.map((c) => c.text).join();
    });
  }

  Future<void> _verifyCode() async {
    print('Проверка кода: $_enteredCode');

    try {
      // Заглушка - здесь будет вызов вашего бэкенда
      // bool isValid = await AuthService.verifyCode(widget.phoneNumber, _enteredCode);
      bool isValid = _enteredCode == '1234'; // Заглушка для тестирования

      if (isValid) {
        Navigator.pushReplacementNamed(
            context,
            '/personal',
            arguments: widget.phoneNumber
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Неверный код')),
        );
        _clearCodeFields();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка проверки: $e')),
      );
    }
  }

  void _clearCodeFields() {
    for (var controller in _codeControllers) {
      controller.clear();
    }
    _focusNodes[0].requestFocus();
    setState(() {
      _enteredCode = '';
    });
  }

  void _exitToPhoneScreen() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/',
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Подтверждение номера'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Введите код из SMS',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            Text(
              'Отправлен на ${widget.phoneNumber}',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) =>
                  SizedBox(
                    width: 60,
                    child: TextField(
                      controller: _codeControllers[index],
                      focusNode: _focusNodes[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      decoration: const InputDecoration(
                        counterText: '',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) => _onCodeChanged(index, value),
                    ),
                  ),
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _enteredCode.length == 4 ? _verifyCode : null,
              child: const Text('Подтвердить'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: _sendVerificationCode,
              child: const Text('Отправить код повторно'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: _exitToPhoneScreen,
              child: const Text(
                'Изменить номер телефона',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (var controller in _codeControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }
}