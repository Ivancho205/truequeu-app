import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Pantalla de inicio de sesión y registro con Firebase Authentication para TruequeU.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _correoController = TextEditingController();
  final _passwordController = TextEditingController();

  final Color _colorPrimario = const Color(0xFF5B2D82);
  bool _esRegistro = false;
  bool _enviando = false;
  bool _ocultarPassword = true;
  String? _mensajeError;

  @override
  void dispose() {
    _correoController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String _traducirError(String code) {
    switch (code) {
      case 'user-not-found':
      case 'invalid-credential':
        return 'Credenciales inválidas. Revisa tu correo y contraseña.';
      case 'wrong-password':
        return 'Contraseña incorrecta.';
      case 'invalid-email':
        return 'El correo no tiene un formato válido.';
      case 'email-already-in-use':
        return 'Ese correo ya está registrado. Cambia a Iniciar Sesión.';
      case 'weak-password':
        return 'La contraseña debe tener al menos 6 caracteres.';
      case 'too-many-requests':
        return 'Demasiados intentos. Espera un momento y reintenta.';
      default:
        return 'Error al autenticar ($code).';
    }
  }

  Future<void> _enviarFormulario() async {
    if (_enviando) return;
    final valido = _formKey.currentState?.validate() ?? false;
    if (!valido) return;

    FocusManager.instance.primaryFocus?.unfocus();

    setState(() {
      _enviando = true;
      _mensajeError = null;
    });

    try {
      final correo = _correoController.text.trim();
      final password = _passwordController.text.trim();

      if (_esRegistro) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: correo,
          password: password,
        );
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: correo,
          password: password,
        );
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      setState(() => _mensajeError = _traducirError(e.code));
    } catch (e) {
      if (!mounted) return;
      setState(() => _mensajeError = 'Ocurrió un error inesperado: $e');
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FC),
      appBar: AppBar(
        title: const Text('TruequeU - Acceso'),
        backgroundColor: _colorPrimario,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: _colorPrimario.withOpacity(0.12),
                        child: Icon(
                          Icons.checkroom,
                          size: 36,
                          color: _colorPrimario,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        _esRegistro ? 'Crear Cuenta en TruequeU' : 'Iniciar Sesión',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: _colorPrimario,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'I.U. Pascual Bravo · Préstamo de Batas',
                        style: TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _correoController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Correo electrónico',
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          final texto = value?.trim() ?? '';
                          if (texto.isEmpty) {
                            return 'Este campo es obligatorio.';
                          }
                          if (!texto.contains('@') || !texto.contains('.')) {
                            return 'Escribe un correo válido.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _ocultarPassword,
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _ocultarPassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () {
                              setState(() {
                                _ocultarPassword = !_ocultarPassword;
                              });
                            },
                          ),
                        ),
                        validator: (value) {
                          final texto = value ?? '';
                          if (texto.isEmpty) {
                            return 'Este campo es obligatorio.';
                          }
                          if (texto.length < 6) {
                            return 'Mínimo 6 caracteres.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      if (_mensajeError != null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.red.shade300),
                          ),
                          child: Text(
                            _mensajeError!,
                            style: TextStyle(
                              color: Colors.red.shade900,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _colorPrimario,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: _enviando ? null : _enviarFormulario,
                          icon: Icon(
                            _esRegistro ? Icons.person_add : Icons.login,
                          ),
                          label: Text(
                            _enviando
                                ? 'Procesando...'
                                : (_esRegistro ? 'Registrarme' : 'Entrar'),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: _enviando
                            ? null
                            : () {
                                setState(() {
                                  _esRegistro = !_esRegistro;
                                  _mensajeError = null;
                                });
                              },
                        child: Text(
                          _esRegistro
                              ? '¿Ya tienes cuenta? Inicia sesión'
                              : '¿No tienes cuenta? Regístrate aquí',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}