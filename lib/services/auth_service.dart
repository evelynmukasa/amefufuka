import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth =FirebaseAuth.instance;
  //create an account 
  Future<Map<String,dynamic>> signUp(String email,String password)async{
    try{
      UserCredential userCredential=await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password,
        );
        return {'user':userCredential.user, 'error':null};
    }on FirebaseAuthException catch (e){
      String message ;
      if (e.code == 'weak-password'){
        message ='Password too weak (at leat 6 cacaters )';
      }else if (e.code =='email-already-in-use'){
        message ='Email already in use.';
      }else{
        message='Server Error :${e.message}';
      }
      return {'user':null , 'error':message};
    }catch (e){
      return {'user':null , 'error': 'Unexpected error :$e'};
    }
    
  }
  //connect to an existing account
  Future<Map <String, dynamic>>signIn(String email,String password)async{
    try{
      UserCredential userCredential =await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password,
      );
      return {'user': userCredential.user , 'error':null};
    }on FirebaseAuthException catch (e){
      String message;
      if (e.code == 'user-not-found'){
        message= 'No user found for this email.';
      }else if (e.code == 'wrong-password'){
        message ='Incorrect username or password.';
      }else{
        message='Server Error : ${e.message}';
      }
      return {'user':null , 'error':message };
    }catch(e){
      print('Unexpexted error $e');
      return {'user ': null,'error':'Unexpected Error'};
    }
  }
  //Logout
  Future<void>signOut()async{
    await _auth.signOut();
  }
  Stream<User?> get userChanges{
    return _auth.authStateChanges();
  }
}



