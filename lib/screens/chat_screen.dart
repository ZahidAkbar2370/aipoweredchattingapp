import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class ChatScreen extends StatefulWidget {
  final String userName;

  const ChatScreen({
    super.key,
    required this.userName,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController =
      TextEditingController();

  final List<Map<String, dynamic>> messages = [
    {
      "message": "Hello",
      "isMe": true,
    },
    {
      "message": "Hi, how are you?",
      "isMe": false,
    },
    {
      "message": "I am fine",
      "isMe": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.grey.shade100,

        /// APP BAR
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 1,

          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),

          titleSpacing: 0,

          title: Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage(
                  "assets/user.png",
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  widget.userName,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          actions: [
            PopupMenuButton(
              icon: const Icon(
                Icons.more_vert,
                color: Colors.white,
              ),
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: "clear",
                  child: Text("Clear Chat"),
                ),
                const PopupMenuItem(
                  value: "block",
                  child: Text("Block User"),
                ),
                const PopupMenuItem(
                  value: "report",
                  child: Text("Report"),
                ),
              ],
            ),
          ],
        ),

        /// BODY
        body: Column(
          children: [
            /// CHAT LIST
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 20,
                ),
                itemCount: messages.length,

                itemBuilder: (context, index) {
                  final msg = messages[index];

                  return Align(
                    alignment: msg['isMe']
                        ? Alignment.centerRight
                        : Alignment.centerLeft,

                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth:
                            MediaQuery.of(context).size.width * 0.75,
                      ),

                      margin: const EdgeInsets.only(bottom: 15),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),

                      decoration: BoxDecoration(
                        color: msg['isMe']
                            ? AppColors.primary
                            : Colors.white,

                        borderRadius: BorderRadius.circular(22),
                      ),

                      child: Text(
                        msg['message'],
                        style: TextStyle(
                          fontSize: 18,
                          color: msg['isMe']
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            /// MESSAGE BOX
            Container(
              padding: EdgeInsets.only(
                left: 10,
                right: 10,
                top: 10,
                bottom: MediaQuery.of(context).padding.bottom + 8,
              ),

              color: Colors.white,

              child: Row(
                children: [
                  /// ATTACH BUTTON
                  // IconButton(
                  //   onPressed: () {},
                  //   icon: const Icon(
                  //     Icons.attach_file,
                  //     size: 28,
                  //   ),
                  // ),

                  /// TEXT FIELD
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.primary,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(35),
                      ),

                      child: TextField(
                        controller: messageController,
                        minLines: 1,
                        maxLines: 5,

                        decoration: const InputDecoration(
                          hintText: "Type message...",
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  /// MIC BUTTON
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.primary,

                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.send,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}