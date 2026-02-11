import 'dart:async';

import 'package:ac_service/screen/tab/ProfileScreen.dart';
import 'package:ac_service/screen/technician/TechnicianListScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constant/colors.dart';
import '../network/base_class.dart';
import '../utils/MessageHandler.dart';
import '../utils/app_utils.dart';
import 'jobs/JobsScreen.dart';
import 'lead/lead_list_screen.dart';
import 'tab/DashboardScreen.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  BaseState<BottomNavigationScreen> createState() =>
      _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends BaseState<BottomNavigationScreen> {
  int _currentIndex = 0;
  DateTime preBackPressTime = DateTime.now();

  final Handler _handler = Handler();
  StreamSubscription<MessageFromHandler>? _subscription;


  final List<BottomNavigationBarItem> itemsList = [];
  List<Widget> page = [];

  String jobDate = "";
  String jobStatues = "";
  String paymentStatues = "";

  void _onItemTapped(int index) {
    FocusScope.of(context).unfocus();

    if (index == 0) {
      print("Checking Filter to index 1");
      Future.delayed(const Duration(milliseconds: 100), () {
        if(jobDate.isNotEmpty){
          jobDate = "";
          _handler.sendMessage(MessageFromHandler(101));
        }else if(jobStatues.isNotEmpty){
          jobStatues = "";
          _handler.sendMessage(MessageFromHandler(101));
        }else if(paymentStatues.isNotEmpty){
          paymentStatues = "";
          _handler.sendMessage(MessageFromHandler(101));
        }
      });
    }
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();

    _subscription = _handler.stream.listen((message) {
      print("Received message what: ${message.what}");

      if (message.what == 100) {
        jobDate = message.selectedDate;
      } else if (message.what == 200) {
        jobStatues = message.statues;
      }else if(message.what == 300){
        paymentStatues = message.paymentStatues;
      }
    });

    itemsList.add(
      BottomNavigationBarItem(
        icon: Image.asset(
          'assets/images/ic_home.png',
          height: 22,
          width: 22,
        ),
        activeIcon: Image.asset(
          'assets/images/ic_home_selected.png',
          height: 22,
          width: 22,
        ),
        label: 'Dashboard',
      ),
    );
    itemsList.add(
      BottomNavigationBarItem(
        icon: Image.asset(
          'assets/images/ic_job_checklist.png',
          height: 22,
          width: 22,
        ),
        activeIcon: Image.asset(
          'assets/images/ic_job_checklist_selected.png',
          height: 22,
          width: 20,
        ),
        label: 'Jobs',

      ),
    );

    if (getIsAdmin() || getIsMasterAdmin()) {
      itemsList.add(
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/images/ic_lead_unSelected.png',
            height: 22,
            width: 22,
          ),
          activeIcon: Image.asset(
            'assets/images/ic_leadSelected.png',
            height: 22,
            width: 22,
          ),
          label: 'Technician',
        ),
      );
    }

    if(getIsAdmin() || getIsMasterAdmin())
    {
      itemsList.add(
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/images/ic_leads_in_active.png',
            height: 22,
            width: 22,
          ),
          activeIcon: Image.asset(
            'assets/images/ic_leads_active.png',
            height: 22,
            width: 22,
          ),
          label: "Lead",
        ),
      );
    }

    itemsList.add(
      BottomNavigationBarItem(
        icon: Image.asset(
          'assets/images/ic_profile_bottom_unselected.png',
          height: 22,
          width: 22,
        ),
        activeIcon: Image.asset(
          'assets/images/ic_profile_bottom_selected.png',
          height: 22,
          width: 22,
        ),
        label: 'Profile',
      ),
    );

    if (getIsAdmin() || getIsMasterAdmin()) {
      page = [
        const DashboardScreen(),
        const JobsScreen(),
        const TechnicianListScreen(),
        const LeadListScreen(),
        const ProfileScreen(),

      ];
    }
    else
    {
      page = [const DashboardScreen(),const JobsScreen(),const ProfileScreen()];
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        if (_currentIndex != 0) {
          print("Is running if condition");
          setState(() {
            _currentIndex = 0;
          });
          return Future.value(false);
        } else {
          print("Is running else condition");
          final timeGap = DateTime.now().difference(preBackPressTime);
          final cantExit = timeGap >= const Duration(seconds: 2);
          print(cantExit);
          preBackPressTime = DateTime.now();
          if (cantExit) {
            showSnackBar('Press back button again to exit', context);
            return Future.value(false);
          } else {
            SystemNavigator.pop();
            return Future.value(true);
          }
        }
      },
      child: Scaffold(
        backgroundColor: white,
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            IndexedStack(index: _currentIndex, children: page),
            Material(
              elevation: 6,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(8),topRight: Radius.circular(8)),
              child: BottomNavigationBar(
                elevation: 0,
                key: bottomWidgetKey,
                backgroundColor: white,
                type: BottomNavigationBarType.fixed,
                items: itemsList,
                showSelectedLabels: true,
                showUnselectedLabels: true,
                currentIndex: _currentIndex,
                unselectedLabelStyle:  TextStyle(fontSize: 14,color: black,fontWeight: FontWeight.w400,),
                selectedLabelStyle:  TextStyle(fontWeight: FontWeight.w600,color: black,fontSize: 14),
                unselectedItemColor: black,
                selectedItemColor: black,
                onTap: _onItemTapped,
              ),
            )

          ],
        ),
      ),
    );
  }

  @override
  void castStatefulWidget() {
    widget is BottomNavigationScreen;
  }
}
