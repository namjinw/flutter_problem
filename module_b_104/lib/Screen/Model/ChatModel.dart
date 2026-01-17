import 'dart:ffi';

class ChatModel {
  final int id;
  final String roomName;
  final String lastMessage;
  final String lastMessageTime;
  final int unreadCount;
  final List<int> participants;

  ChatModel({
    required this.id,
    required this.roomName,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.unreadCount,
    required this.participants,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'],
      roomName: json['roomName'],
      lastMessage: json['lastMessage'],
      lastMessageTime: json['lastMessageTime'],
      unreadCount: json['unreadCount'],
      participants: List<int>.from(json['participants']),

      // .from(): 기존 데이터를 받아서
      // “새로운 객체(복사본)”를 만들어 주는 생성자다.

      // participants: json['participants'] ❌
      // 안되는 이유 :안에 뭐가 들었는지 모르는데
      // int 리스트라고? 안 된다.
      // Dart는 변환을 해줘야함
    );
  }
}

class ChatRoomRequest {
  final String? token;
  final String roomName;
  final List<int> participants;

  ChatRoomRequest({required this.token ,required this.roomName, required this.participants});
}

class ChatRoomResponse {
  final bool success;
  final String message;

  ChatRoomResponse({required this.success, required this.message});

  factory ChatRoomResponse.fromJson(Map<String, dynamic> json) {
    return ChatRoomResponse(success: json['success'], message: json['message']);
  }
}
