
import 'package:ddakpulkyungtee/screens/HistoryScreen.dart';
import 'package:ddakpulkyungtee/screens/UserProfileScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../constants/color_constants.dart';
import '../constants/image_constants.dart';
import '../constants/utils.dart';
import 'HomeScreen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({Key? key}) : super(key: key);

  @override
  State<BottomNavScreen> createState() {
    // TODO: implement createState
    return _BottomNavScreen();
  }
}

class _BottomNavScreen extends State<BottomNavScreen> with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late final TabController tabController;
  int currentTabIndex = 0;

  List<Widget> _widgetOptions = [
    HomeScreen(),
    HistoryScreen(),
    UserProfileScreen()
  ];

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    tabController.addListener(() {
      setState(() {
        if (tabController.index != 2) {
          currentTabIndex = tabController.index;
        } else {
          tabController.index = currentTabIndex;
        }
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      appBar: null,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
                color: Colors.white,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                        child: TabBarView(
                          controller: tabController,
                          physics: NeverScrollableScrollPhysics(),
                          children: _widgetOptions,
                        )
                    ),

                    Container(
                      padding: EdgeInsets.only(left: Get.width * 0.02, right: Get.width * 0.02, top: 5),
                      height: 70,
                      decoration: BoxDecoration(
                        color: ConstantColor.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: ConstantColor.black.withOpacity(0.1),
                            spreadRadius: 2,
                            blurRadius: 20,
                            offset: Offset(0, 10), // changes position of shadow
                          ),
                        ],
                      ),
                      child: TabBar(
                        controller: tabController,
                        labelColor: Color(0xff0d141c),
                        unselectedLabelColor: Color(0xff4a789c),
                        indicatorColor: Colors.transparent,
                        dividerHeight: 0,
                        onTap: (index)  async {
                          if(index == 2){
                            Get.to(UserProfileScreen());
                          }
                        },
                        tabs: [
                          Tab(
                            icon: Image.asset(tabController.index == 0
                                ? ImageString.btHomeSelected
                                : ImageString.btHomeUnSelected, height:  Get.width * 0.06),
                            text: "홈",
                            height: Get.width * 0.2,
                          ),
                          Tab(
                            icon: Image.asset(tabController.index == 1
                                ? ImageString.btHistorySelected
                                : ImageString.btHistoryUnSelected, height:  Get.width * 0.06),
                            text: "히스토리",
                            height: Get.width * 0.2,
                          ),
                          Tab(
                            icon: Image.asset(ImageString.btSetting, height:  Get.width * 0.06),
                            text: "세팅",
                            height: Get.width * 0.2,
                          )
                        ],
                      ),
                    )
                  ],
                )
            ),
          ],
        ),
      )
    );
  }
}