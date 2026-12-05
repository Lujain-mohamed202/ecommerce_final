import 'package:ecommerce_final/providers/auth_provider.dart';
import 'package:ecommerce_final/screens/login.dart';
import 'package:ecommerce_final/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  new({super.key});

  final formkey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final phone = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.pink, title: Text("sign up")),
      body: Form(
        key: formkey,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            spacing: 10,
            children: [
              CircleAvatar(
                radius: 100,
                backgroundImage: AssetImage(
                  "assets/images/asthetic_wallpaper.png",
                ),
              ),
              CustomTextField(
                Controller: name,
                icon: Icons.person,
                label: "Name",
              ),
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
              CustomTextField(
                Controller: phone,
                icon: Icons.phone,
                label: "Phone",
              ),

              OutlinedButton(
                onPressed: () async {
                  if (!formkey.currentState!.validate())
                    return;
                  else {
                    final success = await provider.signup(
                      phone: phone.text,
                      password: password.text,
                      email: email.text,
                      name: name.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${provider.auth?.message}")),
                    );
                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    }
                  }
                },
                child: Text("sign up", style: TextStyle(color: Colors.pink)),
              ),
              MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                },
                child: Text("Already have an account ? login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
