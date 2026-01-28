import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat/hisMessage_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/myMessage_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://inaturalist-open-data.s3.amazonaws.com/photos/19120/large.jpg'),
          ),
        ),
        title: Text('Paco')
      ),
      body: _ChatView(),
    );
  }

}

class _ChatView extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric( horizontal: 10 ),
        child: Column(
          children: [
            Expanded(child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messages.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messages[index];
                  return (message.fromWho == FromWho.his)
                    ? HisMessageBubble(message: message)
                    : MymessageBubble(message: message.text)
                  ;
                }
              ),
            ),
            MessageFieldBox(onValue: (String value) { 
              chatProvider.sendMessage(value);
            })
          ],
        ),
      )
    );
  }

}