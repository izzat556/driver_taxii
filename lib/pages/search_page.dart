// ignore_for_file: use_super_parameters, unnecessary_brace_in_string_interps, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../auth_bloc/login_page/auth_state.dart';
import '../search_bloc/search_bloc.dart';
import '../search_bloc/search_event.dart';
import '../search_bloc/search_state.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: TextFormField(
            decoration: const InputDecoration(
              hintText: 'Search...',
              border: InputBorder.none,
            ),
            onChanged: (value) {
              print("value: ${value}");
              BlocProvider.of<SearchBloc>(context)
                  .add(LoadEmailsEvent(text: value));
            },
          ),
        ),
        body: Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[

              const Divider(),
              
              const SizedBox(height: 16.0),
              BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state is EmailsLoadedState) {
                    return ListView.builder(
                      shrinkWrap: true, // Add this line
                      itemCount: state.emails.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          child: ListTile(
                            title: Text("${state.emails[index]}"),
                            // Add your item details here based on your requirements
                          ),
                          onTap: () {
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //         builder: (context) => ChatPage(
                            //               reciverEmail: state.emails[index], 
                                         
                            //             )));
                          },
                        );
                      },
                    );
                  } else if (state is ErrorState) {
                    return (const Center(
                      child: Text("no data"),
                    ));
                  } else {
                    return const Center(
                      child: Text("No data"),
                    );
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
