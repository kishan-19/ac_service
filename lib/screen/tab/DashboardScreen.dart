import 'dart:async';
import 'dart:convert';

import 'package:ac_service/constant/colors.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../constant/api_end_point.dart';
import '../../model/tab/DashboardScreenResponseModel.dart';
import '../../utils/MessageHandler.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/placeholder_tile.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  BaseState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends BaseState<DashboardScreen> {
   bool _isLoading = false;
   final Handler _handler = Handler();
   StreamSubscription<MessageFromHandler>? _subscription;

  final DateTime _focusedDay = DateTime.now();
  DashboardData dashboardData = DashboardData();

final Map<DateTime, num> jobsByDate = {};

  @override
  void initState() {
    _fetchDashboardData();
    _subscription = _handler.stream.listen((message) {
      if(message.what == 600) {
        print("<><> call Dashboard api = 500");
        _fetchDashboardData();
      }
    },);
    super.initState();
  }

void prepareJobsByDate(List<JobsByDate> jobs) {
  jobsByDate.clear();

  for (var item in jobs) {
    final DateTime date = normalize(parseApiDate(item.date ?? ""));
    final num count = item.jobCount ?? 0;

    jobsByDate[date] = count;
  }
}

DateTime parseApiDate(String date) {
  return DateFormat("dd-MM-yyyy").parse(date);
}

DateTime normalize(DateTime date) {
  return DateTime(date.year, date.month, date.day);
}

num _getJobsForDay(DateTime day) {
  return jobsByDate[normalize(day)] ?? 0;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: white,
        toolbarHeight: kToolbarHeight,
        elevation: 0,
        titleSpacing: 16,
        centerTitle: false,
        title: getTitle("Dashboard".toUpperCase()),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: _isLoading ? dashboardScreenLoadingPlaceholder() : Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                children: [
                  _commStatusCard("Upcoming","${dashboardData.pendingJobs}",pendingColor,textOnPending,(){
                    _handler.sendMessage(MessageFromHandler(200, statues: "Pending",));
                    final BottomNavigationBar bar = bottomWidgetKey.currentWidget as BottomNavigationBar;
                    bar.onTap!(1);
                  }),
                  Gap(8),
                  _commStatusCard("Ongoing","${dashboardData.inProgressJobs}",inProgressColor,textOnInProgress,(){
                    _handler.sendMessage(MessageFromHandler(200, statues: "In Progress",));
                     final BottomNavigationBar bar = bottomWidgetKey.currentWidget as BottomNavigationBar;
                      bar.onTap!(1);
                  }),
                  Gap(8),
                  _commStatusCard("Completed","${dashboardData.completedJobs}",completedBg,completedFont,(){
                    _handler.sendMessage(MessageFromHandler(200, statues: "Completed",));
                     final BottomNavigationBar bar = bottomWidgetKey.currentWidget as BottomNavigationBar;
                      bar.onTap!(1);
                  }),
                ],
              ),

              const Gap(24),
              Container(
                padding: const EdgeInsets.all(16),
                margin: EdgeInsets.all(2),
                decoration: getCommonCard(border: Border(bottom: BorderSide(color: brandColor,width: 5))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Current Month Total Amount",
                      style: getRegularTextStyle(
                        fontSize: 14,
                      ),
                    ),
                    const Gap(12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: (){
                              _handler.sendMessage(MessageFromHandler(300, paymentStatues: "received_amount",));
                              final BottomNavigationBar bar = bottomWidgetKey.currentWidget as BottomNavigationBar;
                              bar.onTap!(1);
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                valueWidget("Received",fontWeight: FontWeight.bold),
                                Text(
                                  "₹${dashboardData.monthlyCollection}",
                                  style: getSemiBoldTextStyle(
                                      fontSize: 18,
                                      color: brandColor
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Gap(8),
                        Expanded(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: (){
                              _handler.sendMessage(MessageFromHandler(300, paymentStatues: "Pending_amount",));
                              final BottomNavigationBar bar = bottomWidgetKey.currentWidget as BottomNavigationBar;
                              bar.onTap!(1);
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                valueWidget("Pending",fontWeight: FontWeight.bold),
                                Text(
                                  "₹${dashboardData.totalPending}",
                                  style: getSemiBoldTextStyle(
                                      fontSize: 18,
                                      color: brandColor
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Gap(8),
                        Text(
                          DateFormat(
                            "MMM , yyyy",
                          ).format(_focusedDay),
                          style: getRegularTextStyle(
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Gap(24),
              Container(
                decoration: getCommonCard(),
                margin: EdgeInsets.only(top: 2,right: 2,left: 2),
                padding: EdgeInsets.only(bottom: 8),
                child: TableCalendar(
                  firstDay: DateTime.utc(2020),
                  lastDay: DateTime(_focusedDay.year + 2),
                  focusedDay: _focusedDay,

                  onDaySelected: (selectedDay, focusedDay) {
                    _handler.sendMessage(MessageFromHandler(100, selectedDate: getCommFormatedDate(selectedDay),));
                    final BottomNavigationBar bar = bottomWidgetKey.currentWidget as BottomNavigationBar;
                    bar.onTap!(1);
                  },

                  daysOfWeekHeight: 24,
                  headerStyle: HeaderStyle(
                    titleCentered: true,
                    formatButtonVisible: false,
                  ),

                  calendarBuilders: CalendarBuilders(
                    defaultBuilder: (context, day, focusedDay) {
                      final jobCount = _getJobsForDay(day);

                      return Stack(
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              '${day.day}',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                            if (jobCount > 0)
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  height: 18,
                                  width: 18,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    border: Border.all(color: brandColor),
                                    borderRadius: BorderRadiusGeometry.all(Radius.circular(kButtonCornerRadius))
                                  ),
                                  child: Text(
                                    '$jobCount',
                                    style:  getMediumTextStyle(fontSize: 10,color: brandColor)
                                  ),
                                ),
                              ),
                          ],
                      );
                    },
                    todayBuilder: (context, day, _) {
                      final jobCount = _getJobsForDay(day);
                      return Stack(
                          children: [
                            Center(
                              child: Container(
                                width: 28,
                                height: 30,
                                decoration:  BoxDecoration(
                                  color: black,
                                  borderRadius: BorderRadiusGeometry.all(Radius.circular(kButtonCornerRadius))
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${day.day}',
                                  style: const TextStyle(
                                    color: white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                            if (jobCount > 0)
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child:  Container(
                                  height: 18,
                                  width: 18,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      border: Border.all(color: brandColor),
                                      borderRadius: BorderRadiusGeometry.all(Radius.circular(kButtonCornerRadius))
                                  ),
                                  child: Text(
                                    '$jobCount',
                                    style: getMediumTextStyle(fontSize: 10,color: brandColor),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                  ),
                ),
              ),
              const Gap(100),
            ],
          ),
        ),
      ),
    );
  }
  Widget _commStatusCard(String title,String count,Color bgColor,Color fontColor,VoidCallback? onTap){
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.all(2),
          padding: const EdgeInsets.all(6),
          decoration: getCommonCardWithoutShadow(bgColor),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: getSemiBoldTextStyle(color: fontColor, fontSize: 14,),
                textAlign: TextAlign.center,
              ),
              const Gap(6),
              Text(
                count,
                style: getSemiBoldTextStyle(color: fontColor, fontSize: 14,),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  _fetchDashboardData() async {
    if (isOnline) {
      try {
        setState(() {
          _isLoading = true;
        });

        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiUrl + apiDashboard);

        final  Map<String, String> jsonBody = {
          "user_id": sessionManager.getUserId(),
        };


        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = DashboardScreenResponseModel.fromJson(user);

        print("Display status code : $statusCode");

        if (statusCode == 200 && dataResponse.success == 1) {
          dashboardData = dataResponse.dashboardData ?? DashboardData();
          prepareJobsByDate(dashboardData.jobsByDate ?? []);
          setState(() {
            _isLoading = false;
          });
        } else {
          showToast(dataResponse.message, context);
          setState(() {
            _isLoading = false;
          });
        }
      } catch (error) {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
        print("Failed to fetch  dashboard details : $error");
      }
    } else {
      noInterNet(context);
    }
  }
@override
void castStatefulWidget() {
  widget is DashboardScreen;
}
}
