
import 'package:amefufuka/screens/main_screen.dart';
import 'package:amefufuka/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget{
  final String ? email;
  final String ?password;
  const LoginScreen({super.key,this.email,this.password});

  
  
  @override
  _LoginScreenState createState()=>_LoginScreenState();

}
class _LoginScreenState extends State<LoginScreen>{
  final _formKey= GlobalKey<FormState>();
  final AuthService _authService=AuthService();

  final TextEditingController _emailController=TextEditingController();
  final TextEditingController _passwordController=TextEditingController();

  @override
  void initState(){
    super.initState();
    //Prefill from registration screen if provided 
    _emailController.text=widget.email??'';
    _passwordController.text=widget.password??'';
  }

  void _showMessage(String message){
    ScaffoldMessenger.of (context).showSnackBar(
      SnackBar(content: Text (message)),
    );
  }
  Future <void> _handleSignin() async{
    String email =_emailController.text.trim();
    String password=_passwordController.text.trim();
    if (email.isEmpty || password.isEmpty ){
      _showMessage('Please fill in all field');
      return;
    }
    final result =await _authService.signIn(email, password);
    if (result['user'] != null){
      _showMessage('Account connected : ${result['user'].email}');
      Navigator.push(context, MaterialPageRoute(builder:(context)=> MainScreen()));

    }else {
      _showMessage( result['error']??'Sign in failed , try again .');
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title:Text('Login')),
      body:Padding(
        padding :const EdgeInsets.all(20.0),
        child:Form(
          key:_formKey,
          child:Column(
            children: [
              //Email Field
              TextFormField(
                controller: _emailController,
                decoration :InputDecoration(labelText:'Email'),
                validator:(value) =>
                  value!.isEmpty ?'Enter your email':null,
              ),
              //Password Field
              TextFormField(
                controller: _passwordController,
                decoration:InputDecoration(labelText:'Password'),
                obscureText: true,
                validator: (value)=>
                  value!.isEmpty?'Enter your password':null,
              ),
              SizedBox(height: 20,),
              //Submit Button
              ElevatedButton(
                onPressed: (){
                  if (_formKey.currentState!.validate()){
                   _handleSignin();
                  }
                }, 
                child: Text('Login')),
              TextButton(
                onPressed:(){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context)=> const RegisterScreen()),
                    );
                },
                child:Text("You don't have an account ? Register ")
              )
            ],
          )
        )
      ),
    );
  }
}
