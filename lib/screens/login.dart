import 'package:ecommerce_final/providers/auth_provider.dart';
import 'package:ecommerce_final/screens/home.dart';
import 'package:ecommerce_final/screens/signup.dart';
import 'package:ecommerce_final/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  new({super.key});

  final formkey = GlobalKey<FormState>();

  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.pink, title: Text("log in")),
      body: Form(
        key: formkey,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            spacing: 10,
            children: [
              Icon(Icons.account_circle),

              CustomTextField(
                Controller: email,
                icon: Icons.email,
                label: "Email",
              ),
              CustomTextField(
                Controller: password,
                icon: Icons.lock,
                label: "Password",
              ),

              OutlinedButton(
                onPressed: () async {
                  if (!formkey.currentState!.validate())
                    return;
                  else {
                    final success = await provider.login(
                      password: password.text,
                      email: email.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${provider.auth?.message}")),
                    );
                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    }
                  }
                },
                child: Text("log in", style: TextStyle(color: Colors.pink)),
              ),
              MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Signup()),
                  );
                },
                child: Text("Don't have an account ? sign up"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
