import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService{

  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore =FirebaseFirestore.instance;

  ///get current user credentials
  User? getCurrentUser(){
    return auth.currentUser;
  }
  ///function to save user data into "Users" collection in database
  Future<UserCredential> signInWithEmailAndPassword(String email,String password)async{
    try{
      /// this method generates user credentials by email and password
      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      ///method to save user data into "Users" collection in database
      firestore.collection("Users").doc(email).set(
          {
            "uid":userCredential.user!.uid,
            "email":email,
          }
      );
      return userCredential;

    }on FirebaseAuthException catch(e){
      throw Exception(e);
    }
  }
  Future<UserCredential>signUPWithEmailAndPassword(String email,String password)async{
    try{
      UserCredential userCredential =
      await auth.createUserWithEmailAndPassword(
          email: email,
          password: password

      );
      //user info
      firestore.collection("Users").doc(email).set(
          {
            "uid":userCredential.user!.uid,
            "email":email,
          }
      );

      return userCredential;
    }on FirebaseException catch(e){
      throw Exception(e.code);
    }
  }
  //sign out
  Future<void> signOut()async{
    return await auth.signOut();
  }

}