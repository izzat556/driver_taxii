// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc_widgets/widget_bloc.dart';
import '../bloc_widgets/widget_event.dart';
import '../bloc_widgets/widget_state.dart' as custom;

import '../service/chat_service.dart';

class AppBarWidget extends StatelessWidget {
  final String docId;
  final dynamic status;
  final String receiverEmail;

  AppBarWidget({
    Key? key,
    required this.docId,
    required this.receiverEmail,
    required this.status,
  }) : super(key: key);

  final ChatService chatService = ChatService();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WidgetBloc, custom.WidgetState>(
      builder: (context, state) {
        if (state is custom.MessageChoseState) {
          return AppBar(
            backgroundColor: Colors.red,
            leading: IconButton(
              onPressed: () {
                BlocProvider.of<WidgetBloc>(context).add(WidgetInitialEvent());
              },
              icon: const Icon(Icons.clear),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.edit),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.copy),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.turn_right),
              ),
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Delete chat'),
                        content: const Text(
                          "Are you sure you want to delete this chat?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              chatService.deleteMessageFromBothUsers(
                                  receiverEmail, docId);
                              Navigator.of(context).pop();
                              BlocProvider.of<WidgetBloc>(context).add(WidgetInitialEvent());
                            },
                            child: const Text(
                              'Delete for me and receiverEmail',
                              style: TextStyle(color: Colors.red, fontSize: 20),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              chatService.deleteMessageFromCurrentUser(
                                  receiverEmail, docId);
                              Navigator.of(context).pop();
                              BlocProvider.of<WidgetBloc>(context).add(WidgetInitialEvent());
                            },
                            child: const Text(
                              'Delete for me',
                              style: TextStyle(color: Colors.red, fontSize: 20),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Text(
                              'Cancel',
                              style: TextStyle(color: Colors.blue, fontSize: 20),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                icon: const Icon(Icons.delete),
              ),
            ],
          );
        }
        if (state is custom.WidgetInitialState) {
          return AppBar(
            backgroundColor: Colors.blue,
            title: ListTile(
              title: Text(
                receiverEmail.length > 16
                    ? receiverEmail.substring(0, 16)
                    : receiverEmail,
              ),
              subtitle: Text("$status"),
            ),
            actions: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.call),
                  ),
                  PopupMenuButton<String>(
                    onSelected: (String result) {
                      print('Selected: $result');
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                      PopupMenuItem<String>(
                        value: 'option1',
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.video_call),
                              onPressed: () {},
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            const Text('Video call')
                          ],
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'option 2',
                        child: Row(
                          children: [
                            Icon(Icons.search),
                            SizedBox(
                              width: 10,
                            ),
                            Text('Search')
                          ],
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'option 3',
                        child: Row(
                          children: [
                            Icon(Icons.clear_rounded),
                            SizedBox(
                              width: 10,
                            ),
                            Text('Clear history')
                          ],
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'option 4',
                        child: Row(
                          children: [
                            Icon(Icons.delete),
                            SizedBox(
                              width: 10,
                            ),
                            Text('Delete')
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
