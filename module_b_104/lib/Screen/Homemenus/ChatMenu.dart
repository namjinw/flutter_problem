import 'package:flutter/material.dart';
import 'package:module_b_104/Screen/Controller/ChatController.dart';
import 'package:module_b_104/Screen/Model/ChatModel.dart';
import 'package:module_b_104/Utils/Utils.dart';

class ChatMenu extends StatefulWidget {
  final String? token;

  const ChatMenu({super.key, required this.token});

  @override
  State<ChatMenu> createState() => _ChatMenuState();
}

class _ChatMenuState extends State<ChatMenu> {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 80,
      top: 0,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.only(
          topRight: Radius.circular(45),
          topLeft: Radius.circular(45),
        ),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(color: Colors.white),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 20.0,
                vertical: 35.0,
              ),
              child: ChatList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget ChatList() => Column(
    children: [
      Section(),
      SizedBox(height: 10),
      FutureBuilder<List<ChatModel?>>(
        future: ChatController.GetChatRooms(widget.token),
        builder: (context, pages) {
          if (pages.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (pages.hasError) {
            return Text('에러 발생: ${pages.error}');
          }

          if (!pages.hasData || pages.data!.isEmpty) {
            return Text('채팅방이 없습니다.');
          }

          final chat_list = pages.data!;

          return ListView.builder(
            shrinkWrap: true, // 자식 높이만큼 높이 제한
            physics: NeverScrollableScrollPhysics(), // 스크롤 X 명시
            itemCount: chat_list.length,
            itemBuilder: (context, index) {
              final room = chat_list[index]!;
              return Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: 5),
                child: Container(
                  width: double.infinity,
                  height: 65,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(18)),
                    boxShadow: [
                      BoxShadow(
                        color: bg.withOpacity(0.3),
                        offset: Offset(0, 1),
                        blurRadius: 3,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                room.roomName,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: Lex,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              Text(
                                room.lastMessage,
                                maxLines: 1,
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 14,
                                  fontFamily: Lex,
                                  fontWeight: FontWeight.w700,
                                  overflow: TextOverflow.ellipsis
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                room.lastMessageTime,
                                style: TextStyle(
                                  color: Color(0xff323232),
                                  fontSize: 14,
                                  fontFamily: Lex,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ]
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    ],
  );

  Widget Section() => Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(
        '사내 전체 공지',
        style: TextStyle(
          color: bg,
          fontFamily: Lex,
          fontWeight: FontWeight.w900,
          fontSize: 20,
        ),
      ),
      SizedBox(width: 8),
      Text(
        '개발팀',
        style: TextStyle(
          color: Colors.black45,
          fontFamily: Lex,
          fontWeight: FontWeight.w900,
          fontSize: 18,
        ),
      ),
    ],
  );
}
