import 'dart:convert';
import 'dart:io';

import 'package:module_b_104/Screen/Model/ChatModel.dart';
import 'package:module_b_104/Utils/Utils.dart';

class ChatController {
  static Future<List<ChatModel?>> GetChatRooms(String? token) async {
    final client = HttpClient();
    try {
      final url = Uri.parse("${BaseUrl}/chatrooms");
      final request = await client.getUrl(url);

      request.headers.set(HttpHeaders.contentTypeHeader, "application/json");
      request.headers.set(HttpHeaders.authorizationHeader, "Bearer $token");

      final response = await request.close();

      final responseBody = await response.transform(utf8.decoder).join();
      print(responseBody);
      print(response.statusCode);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        Map<String, dynamic> json = jsonDecode(responseBody);

        List<dynamic> rooms = json['data']['chatrooms'];

        return rooms.map((room) => ChatModel.fromJson(room)).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    } finally {
      client.close();
    }
  }

  static Future<ChatRoomResponse?> MakeRoom(ChatRoomRequest room) async {
    final client = HttpClient();
    try {
      final url = Uri.parse("${BaseUrl}/chatrooms");
      final request = await client.postUrl(url);

      request.headers.set(HttpHeaders.contentTypeHeader, "application/json");
      request.headers.set(
        HttpHeaders.authorizationHeader,
        "Bearer ${room.token}",
      );

      request.add(
        utf8.encode(
          jsonEncode({
            "roomName": room.roomName,
            "participants": room.participants,
          }),
        ),
      );

      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();
      print(responseBody);
      print(response.statusCode);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final Map<String, dynamic> json = jsonDecode(responseBody);
        return ChatRoomResponse.fromJson(json);
      }
    } catch (e) {
      print('채팅방 생성 실패: $e');
      return ChatRoomResponse(success: false, message: "채팅방 생성에 실패하였습니다.");
    } finally {
      client.close();
    }
  }
}
