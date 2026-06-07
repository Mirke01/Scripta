import 'package:flutter/material.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/common_functions/showErrorDialog.dart';
import 'package:scripta/sevices/auth/auth_exceptions.dart';
import 'package:scripta/sevices/auth/auth_service.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  // miricV: TextEditingController sluzi za povezivanje UI-a i programske logike neke komponente
  // _email i _password su kontroleri u koje ce biti upisani stringovi za email i lozinku koje korisnik unese
  late final TextEditingController _email;
  late final TextEditingController _password;
  // prati da li je lozinka vidljiva (promene iz `changes/`)
  bool _obscurePassword = true;

  @override
  void initState() {
    _email = TextEditingController();
    _password = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // miricV: Cilj ovog Scaffold-a jeste da vrati izgled registarske stranice, kao i da definise njenu funkcionalnost
    // AppBar   -> Definise naslov i eventualno gornje delove stranice
    // Body     -> Sredisnji deo stranice. U njemu ce biti registar i lgoin dugme:
    // Email    -> Text polje u koje korisnik unosi email
    // Password -> Text polje u koje korisnik unosi svoju lozinku
    // Register -> Kada je pritisnuto, user se registruje na firebase server. Kada korisnik unese
    //             validan mejl i lozinku, prebacuje se na verifyEmail stranicu
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    'Register',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Create an account to get started',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _email,
                    enableSuggestions: false,
                    autocorrect: false,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                      hintText: 'Enter your email here',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _password,
                    obscureText: _obscurePassword,
                    enableSuggestions: false,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      hintText: 'Enter your password here',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () async {
                        final email = _email.text;
                        final password = _password.text;
                        try {
                          await AuthService.firebase().createUser(
                            email: email,
                            password: password,
                          );
                          AuthService.firebase().sendEmailVerification();
                          Navigator.of(context).pushNamed(verifyEmailRoute);
                        } on WeakPasswordAuthException {
                          await showErrorDialog(context, 'Weak Password');
                        } on EmailAlreadyInUseAuthException {
                          await showErrorDialog(
                            context,
                            'Email already in use',
                          );
                        } on InvalidEmailAuthException {
                          await showErrorDialog(
                            context,
                            'This is an invalid email',
                          );
                        } on GenericAuthException {
                          await showErrorDialog(context, 'Failed to Register');
                        }
                      },
                      child: const Text('Register'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).pushNamedAndRemoveUntil(loginRoute, (route) => false);
                    },
                    child: const Text('Already registered? Login here'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
