import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:module_b_104/Screen/Model/UserModel.dart';
import 'package:module_b_104/Utils/Utils.dart';

class LoginController {
  static Future<LoginResponse?> lopgin(String email, String password) async {
    final httpClient = HttpClient(); // Dart 내장 HTTP 클라이언트
    try {
      final url = Uri.parse('${BaseUrl}/auth/login'); // 문자열을 UEL 객체로 변환
      final request = await httpClient.postUrl(url); // post요청 + await -> 비동기 대기(요청 끝날 때까지)
      // 서버와 연결 될때 까지 기다리기

      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      // 헤더에 json으로 보낼 거 명시

      // Encode: 데이터를 다른 형식으로 변환
      // Decdoe: 인코딩된 데이터를 (json 등) =>  다시 변환 utf8.decoder


      // jsonEncode: json 문자열 변화 => 키값으로 예 = "email": email
      // utf8.encode(...) => UTF-8 문자열을 바이트로 변환
      // request.add => post body에 추가
      request.add(utf8.encode(jsonEncode({
        "email": email,
        "password": password,
      })));

      final response = await request.close(); // 요청 전송, 서버 응답 대기(await) 응답할때 까지 대시
      final responseBody = await response.transform(utf8.decoder).join(); // 변환 할때까지 기다리기

      // 응답 json을 utf-8데이터로 변환 될 때까지 스트림에서 계속 받아 붙여 큰 json문자열로

      // transform(): 스트림의 데이터를 하나하나 처리해서 변환
      // .join(): 스트림은 조각조각(chunk)으로 들어오기 때문에
      // => 모든 조각을 이어붙여 하나의 문자열로 만드는 것
      // Decoder: 어떤 형식으로 인코딩된 데이터를 원래 형태로 바꿔주는 것

      log(responseBody);


      if (response.statusCode == 200) { // 성공시
        // jsonDecode => json 문자열 {"name": "tom"};을 Dart 객체(String 등)으로 변환
        // dynamic: 타입을 나중에 결정 => 들어간 값이 실제 타입을 결정
        // data에서 token을 뽑아내기 위해 dynamic을 씀

        final Map<String, dynamic> json = jsonDecode(responseBody);
        return LoginResponse.fromJson(json); // 내가 만든 생성자 함수

        // fromJson: Map => Dart User클래스 내용으로 변환
        // 'success': true => User(final bool success) <= 클래스에 대입

      } else {
        log('HTTP: ${response.statusCode}');
      }
    } catch (e) {
      log('로그인 실패: $e');
      return null;
    } finally {
      httpClient.close();
    }
  }
  
  static Future<UserModel?> usersme(String? token) async {
    final httpClient = HttpClient();
    try {
      final url = Uri.parse('${BaseUrl}/users/me'); // 문자열 주소를 HTTP주소로 변환
      final request = await httpClient.getUrl(url); // GET 요청 끝날 때까지 기다리기

      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json'); // Content_Type
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer ${token}'); // Authorization

      final response = await request.close(); // 요청 보낼 때까지 기다리기
      // close(): HTTP 요청을 완료하고 서버로 전송하는 함수
      // await로 요청이 보내질 때까지 기다리고
      final responseBody = await response.transform(utf8.decoder).join();
      // transform(): 스트림의 데이터를 변환하는 함수
      // 변환 끝날 때까지 기다리기
      // URF-8 Byte를 문자열로 변환
      print(responseBody);

      if (response.statusCode == 200) {
        //{
        //   "id": 1,
        //   "name": "John",
        //   "email": "john@example.com"
        // }
        // jsonDecode: 문자열(JSON 형식) → Dart 객체로 변환
        final Map<String, dynamic> json = jsonDecode(responseBody);
        return UserModel.fromJson(json['data']);
        // 내가 만든 커스텀 생성자에 데이터 넣기
      } else {
        print('HTTP: ${response.statusCode}');
      }
    } catch (e) {
      print('로그인 실패 $e');
      return null;
    } finally {
      httpClient.close();
    }
  }
}