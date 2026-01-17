import 'package:flutter/material.dart';
import 'package:module_b_104/Screen/Controller/EmpController.dart';
import 'package:module_b_104/Screen/Model/EmpModel.dart';
import 'package:module_b_104/Utils/Utils.dart';

class HomeMenu extends StatefulWidget {

  final String? token;

  const HomeMenu({super.key, required String this.token});

  @override
  State<HomeMenu> createState() => _HomeMenuState();
}

class _HomeMenuState extends State<HomeMenu> {

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      bottom: 80,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.only(topLeft: Radius.circular(45), topRight: Radius.circular(45)),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 35.0),
              child: EmpList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget EmpList() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        '사원목록',
        style: TextStyle(
          color: Colors.black,
          fontFamily: Lex,
          fontWeight: FontWeight.w900,
          fontSize: 22,
        ),
      ),
      FutureBuilder<List<EmpModel?>>(
        future: EmpController.GetEmp(widget.token),
        // context: 현재 위젯의 위치 정보
        // snapshot: 상태 또는 인덱스
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final emp_list = snapshot.data!;

          return ListView.builder(
            shrinkWrap: true, // 자식 개수 만큼 높이 가짐,
            physics: NeverScrollableScrollPhysics(), // 스크롤 할 수 없다 명시
            itemCount: emp_list.length,
            itemBuilder: (context, index) {
              final emp = emp_list[index]!;
              return Emp_Card(emp, ValueKey(emp.id));
            },
          );
        },
      ),
    ],
  );

  Widget Emp_Card(emp, key) => SizedBox(
    key: key,
    height: 65,
    child: Container(
      width: double.infinity,
      height: 55,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(8)),
            child: Image.network(
              emp.profileimage,
              width: 45,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 10),
          Text(
            emp.name,
            style: TextStyle(
              color: Colors.black,
              fontFamily: Lex,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ],
      ),
    ),
  );
}
