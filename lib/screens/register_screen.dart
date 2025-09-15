import 'package:amefufuka/screens/login_screen.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';


class RegisterScreen extends StatefulWidget{
  const RegisterScreen({super.key});
  @override
  _RegisterScreenState createState()=>_RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen>{
  final _formkey=GlobalKey<FormState>();

  final AuthService _authService =AuthService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController =TextEditingController();
  final TextEditingController _confirmPasswordController =TextEditingController();
  
  void _showMessage(String message){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text (message)),
    );
  }
  Future<void> _handleSignup() async{
    String email=_emailController.text.trim();
    String password =_passwordController.text.trim();
    String confirmPassword =_confirmPasswordController.text.trim();
    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty){
      _showMessage('Please fill in all field.');
      return;
    }
    if (!email.contains('@')){
      _showMessage('Invalid email');
      return ;
    }
    if (password.length<6){
      _showMessage('Password too short , at least 6 caracters ');
      return;
    }
    if (password != confirmPassword){
      _showMessage('Password do not match');
      return;
    }
    final result=await _authService.signUp(email, password);
    if (!mounted) return;
    if (result['user'] != null){
      _showMessage('Account created : ${result['user'].email}');
      // Redirect & pass email/ password
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:(_)=>LoginScreen(
            email:email,
            password:password,
          )
          )
        ); 

    }else {
      _showMessage( result ['error'] ?? 'Sign up faild , try again .');
    }
  }


  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title: Text("Sign Up"),),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child :Form(
          key: _formkey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText:('Email')),
                validator: (value) => 
                value!.isEmpty?'Enter your email':null,
              ),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(labelText:('Password')),
                obscureText: true,
                validator: (value)=>
                value!.isEmpty?'Enter password':null,
              ),
              TextFormField(
                controller: _confirmPasswordController,
                decoration: InputDecoration(labelText:('Reenter Password')),
                obscureText: true,
                validator: (value)=>
                value!.isEmpty?'Please reenter the passord':null,
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: () async{
                  if (_formkey.currentState!.validate()){
                    _handleSignup();
                  }
                },
                child: Text('Sign Up')
              ),
              TextButton(
                onPressed:(){
                  Navigator.pop(context);
                } ,
                child: Text("Already have an account ? Connect ")
                )
            ],
          )
          )
        ),
    );
  }

}