import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:module_b_104/Screen/Controller/ChatController.dart';
import 'package:module_b_104/Screen/Controller/EmpController.dart';
import 'package:module_b_104/Screen/Homemenus/ChatMenu.dart';
import 'package:module_b_104/Screen/Homemenus/HomeMenu.dart';
import 'package:module_b_104/Screen/Homemenus/ProfileMenu.dart';
import 'package:module_b_104/Screen/Login_Screen.dart';
import 'package:module_b_104/Screen/Model/ChatModel.dart';
import 'package:module_b_104/Screen/Model/EmpModel.dart';
import 'package:module_b_104/Screen/Model/UserModel.dart';
import 'package:module_b_104/Screen/Wigets/Wigets.dart';
import 'package:module_b_104/Utils/Utils.dart';

class HomeScreen extends StatefulWidget {
  final UserModel? usrInfo;
  final String? token;

  const HomeScreen({super.key, required this.usrInfo, required this.token});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<int> participants;
  int select_page = 1;

  final navItems = [
    {'label': 'Home', 'icon': 'home'},
    {'label': 'Chat', 'icon': 'chat-dots'},
    {'label': 'Profile', 'icon': 'person'},
  ];

  final List<String> Section_Name = ['사내전체공지', '개발팀'];

  late List<Widget> pages = [
    HomeMenu(token: widget.token.toString()),
    ChatMenu(token: widget.token.toString()),
    ProfileMenu(),
  ];

  final TextEditingController Section_controller = TextEditingController();
  final TextEditingController RoomName_controller = TextEditingController();
  final room_key = GlobalKey<FormState>();

  @override
  void initState() {
    participants = [widget.usrInfo!.id];
    super.initState();
    select_page = 0;
  }

  @override
  void dispose() {
    Section_controller.dispose();
    RoomName_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: bg,
        appBar: topbars(),
        body: Stack(children: [pages[select_page], Home_BottomBar()]),
      ),
    );
  }

  PreferredSizeWidget topbars() {
    switch (select_page) {
      case 0:
        return HomeAppBar();
      case 1:
        return ChatAppBar();
      default:
        return HomeAppBar();
    }
  }

  PreferredSizeWidget HomeAppBar() =>
      AppBar(
        toolbarHeight: 85,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(30)),
              ),
              child: Image.network(
                widget.usrInfo?.profileImage ?? '없음',
                fit: BoxFit.cover,
              ),
            ),
            Text(
              widget.usrInfo?.name ?? '오류',
              style: TextStyle(
                color: Colors.white,
                fontFamily: Lex,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
      );

  PreferredSizeWidget ChatAppBar() =>
      AppBar(
        toolbarHeight: 85,
        title: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            '채팅방 목록',
            maxLines: 1,
            style: TextStyle(
              color: Colors.white,
              fontFamily: Lex,
              fontWeight: FontWeight.w700,
              fontSize: 22,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 25),
            child: GestureDetector(
              onTap: () {
                showMakeRoomDialog(context);
              },
              child: Container(
                width: 30,
                height: 30,
                child: Center(
                  child: Image.asset(
                    'assets/chat-plus-outline.png',
                    fit: BoxFit.cover,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
        backgroundColor: Colors.transparent,
      );

  void showMakeRoomDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      // 배경 클릭 시 닫힘
      barrierLabel: '채팅방 생성하기',
      transitionDuration: Duration(milliseconds: 300),
      pageBuilder: (context, _, _) {
        return Center(
          child: Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: MediaQuery
                  .of(context)
                  .viewInsets
                  .bottom + 20,
            ),
            child: SingleChildScrollView(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Dialog_top(),
                      SizedBox(height: 20),
                      MakeRoomForm(),
                      SizedBox(height: 12),
                      Select_Emp(),
                      SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: MyButton('생성하기', Colors.white, bg,
                                () async {
                              if (room_key.currentState!.validate()) {
                                final response = await ChatController.MakeRoom(
                                    ChatRoomRequest(
                                        token: widget.token,
                                        roomName: RoomName_controller.text,
                                        participants: participants)
                                );

                                print('제출');
                                print(response);

                                if (response != null && response.success) {
                                  Make_room_Dialog(context, response);
                                } else {
                                  Make_room_Dialog(context, response);
                                }
                              }
                            }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget Dialog_top() =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '채팅방 생성하기',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontFamily: Lex,
                fontWeight: FontWeight.w900,
                fontSize: 22,
              ),
            ),

            GestureDetector(
              onTap: () {
                participants = [];
                Navigator.pop(context);
              },
              child: Container(
                width: 30,
                height: 30,
                child: Image.asset('assets/close.png', fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      );

  Widget MakeRoomForm() =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Form(
          key: room_key,
          child: Column(
            children: [
              MyTextFiled(
                65,
                '색션이름을 입력해주세요',
                Section_controller,
                TextInputType.text,
                    (value) {
                  if (value == null || value.isEmpty) {
                    return '색션이름에 공백을 입력하면 안됩니다';
                  }
                  String input_value = value.replaceAll(' ', '');
                  if (!Section_Name.contains(input_value.trim())) {
                    return '존재하지 않는 색션이름입니다';
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),
              MyTextFiled(
                65,
                '채팅방 이름을 입력해주세요',
                RoomName_controller,
                TextInputType.text,
                    (value) {
                  if (value == null || value.isEmpty) {
                    return '채팅방 이름에 공백을 입력하면 안됩니다';
                  } else if (participants.length <= 1) {
                    return '참여자를 1명 이상 선택해주세요.';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      );

  Widget Select_Emp() =>
      Padding(
        padding: const EdgeInsets.only(left: 20.0),
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            height: 45,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: FutureBuilder<List<EmpModel?>>(
                    future: EmpController.GetEmp(widget.token),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }

                      final emp_select_list = snapshot.data!;

                      return ListView.builder(
                        scrollDirection: Axis.horizontal, // 가로 드래그
                        shrinkWrap: true, // 자식 크기만큼 공간차지,
                        itemCount: emp_select_list.length,
                        itemBuilder: (context, index) {
                          final emp = emp_select_list[index];
                          return Emp_Select(emp!, participants);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  // Flutter에서 showGeneralDialog를 사용하면 다이얼로그 자체가 새로운 위젯 트리(context)를 가진다.
  // 그래서 setState ❌
  // StatefulBuilder: 다이얼로그 내부에서만 사용할 수 있는 작은 stateful 영역을 만듬
  // StatefulBuilder의 setState 사용 ⭕

  Widget Emp_Select(EmpModel emp, List<int> participants) =>
      StatefulBuilder(
        builder: (context, Dialog_setState) {
          return GestureDetector(
            onTap: () {
              Dialog_setState(() {
                if (participants.contains(emp.id)) {
                  participants.remove(emp.id);
                  print("List: $participants");
                } else {
                  participants.add(emp.id);
                  print("List: $participants");
                }
              });
            },
            child: AnimatedOpacity(
              duration: Duration(milliseconds: 100),
              opacity: participants.contains(emp.id) ? 1.0 : 0.5,
              child: Padding(
                padding: const EdgeInsets.only(right: 15.0),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.all(
                            Radius.circular(30)),
                        child: Image.network(
                          emp.profileimage,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      emp.name,
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: Lex,
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );

  Widget Home_BottomBar() =>
      Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        child: Container(
          width: double.infinity,
          height: 90,
          decoration: BoxDecoration(color: Colors.white),
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16.0, vertical: 0),
              child: Container(
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(32)),
                  boxShadow: [
                    BoxShadow(
                      color: bg.withOpacity(0.2),
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // ... : List의 개수만큼 반복하면서 index를 만든다.
                      ...List.generate(navItems.length, (index) {
                        final item = navItems[index];
                        final bool isSelected = index == select_page;

                        return InkWell(
                          onTap: () {
                            setState(() {
                              select_page = index;
                            });
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/${item['icon']}-${isSelected
                                    ? 'fill'
                                    : 'outline'}.png',
                                width: 27,
                                height: 27,
                                color: bg,
                              ),
                              Text(
                                item['label'] as String,
                                style: TextStyle(
                                  color: bg,
                                  fontSize: 14,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}
