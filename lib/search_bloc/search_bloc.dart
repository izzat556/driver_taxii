
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver_taxi/auth_bloc/login_page/auth_state.dart';
import 'package:driver_taxi/search_bloc/search_event.dart';
import 'package:driver_taxi/search_bloc/search_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class SearchBloc extends Bloc<SearchEvent, SearchState>{
  SearchBloc() : super(SearchInitialState()){
    on<LoadEmailsEvent>((event, emit) async {
      final FirebaseAuth auth = FirebaseAuth.instance;

      List<String> userEmails = [];
      if(event.text.isEmpty){
        emit(SearchErrorState());
      }
      else{
        try {
          // Get the documents from the 'Users' collection
          QuerySnapshot querySnapshot = await FirebaseFirestore.instance.collection('Users').get();

          // Access the documents and extract emails
          for (QueryDocumentSnapshot documentSnapshot in querySnapshot.docs) {
            Map<String, dynamic> userData = documentSnapshot.data() as Map<String, dynamic>;
            String email = userData['email'];

            // Add the email to the list
            userEmails.add(email);
          }

          // Now, userEmails list contains all emails
          print("User Emails: $userEmails");
        } catch (error) {
          print("Error fetching user emails: $error");
        }
        List<String> filteredEmails = [];
        for(int i=0; i<userEmails.length; i++){
          if(userEmails[i].contains(event.text) && auth.currentUser?.email != userEmails[i]){
            filteredEmails.add(userEmails[i]);
          }

        }
        userEmails.clear();
        emit(EmailsLoadedState(emails: filteredEmails));
      }

    }
    );
  }
}