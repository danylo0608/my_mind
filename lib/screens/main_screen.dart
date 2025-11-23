import 'package:flutter/material.dart';
import 'package:my_mind/designs/colors.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _myController = TextEditingController();
  final List<String> _myMindList = [];

  void _addMind() {
    if (_myController.text.isNotEmpty) {
      setState(() {
        _myMindList.insert(0, _myController.text);
        _myController.clear();
      });
    }
  }

  void _showAddScreen(Function funct) {
    showModalBottomSheet(
      context: context,
      backgroundColor: colorFonDark,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 1,

          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            child: funct(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _widgetButtonAdd(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      backgroundColor: colorFonDark,
      body: Column(
        children: [
          _widgetAppBar(),
          Expanded(child: _widgetBody()),
        ],
      ),
    );
  }

  Widget _widgetAppBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Journal",
                style: TextStyle(
                  color: colorWhite,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "PRIVATE MIND",
                style: TextStyle(color: colorLightGray, fontSize: 13),
              ),
            ],
          ),
          IconButton(
            onPressed: () {
              _showAddScreen(_widgetSettings);
            },
            icon: Icon(Icons.settings_outlined, color: colorLightGray),
          ),
        ],
      ),
    );
  }

  Widget _widgetBody() {
    return ListView.builder(
      itemCount: _myMindList.length,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.all(15),
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: colorFonListElement,
            borderRadius: BorderRadius.circular(15),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              // при натискані на елмент
              print(_myMindList[index]);
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  overflow: TextOverflow.fade, // для обмеження видимості
                  maxLines: 2,
                  _myMindList[index],
                  style: TextStyle(
                    color: colorWhite,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "data",
                  style: TextStyle(color: colorLightGray, fontSize: 12),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // кнопка додати
  Widget _widgetButtonAdd() {
    return SizedBox(
      height: 40,
      width: 40,
      child: FloatingActionButton(
        onPressed: () {
          _showAddScreen(_widgetAddScreen);
        },
        backgroundColor: colorWhite,
        child: Icon(Icons.add, color: colorFonDark, size: 20),
      ),
    );
  }

  // вікно налащтування
  Widget _widgetSettings() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // профіль
          Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: colorLightGray, width: 4),
            ),
            child: Column(children: [Text("Ім'я"), Text("ПРізвище")]),
          ),

          // тема

          // пароль

          // вийти із акаунта
        ],
      ),
    );
  }

  // Вікно додавання нового запису
  Widget _widgetAddScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Верхня панель
        Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.keyboard_backspace_rounded),
                  color: colorLightGray,
                ),
              ),
            ),

            Expanded(
              child: Center(
                child: Text(
                  "NEW ENTRY",
                  style: TextStyle(color: colorLightGray, fontSize: 15),
                ),
              ),
            ),

            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () {
                    _addMind();
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.check),
                  color: colorLightGray,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // Поле вводу
        Expanded(
          child: TextField(
            controller: _myController,
            maxLines: null,
            style: TextStyle(color: colorWhite),
            cursorColor: colorWhite,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "Додавання нового запису...",
              hintStyle: TextStyle(color: colorLightGray),
            ),
          ),
        ),
      ],
    );
  }
}
