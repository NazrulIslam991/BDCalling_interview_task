import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/app_colors.dart';
import '../../../helpers/responsive.dart';
import '../controllers/alarm_controller.dart';

class HomePage extends StatelessWidget {
  final String selectedLoc;
  const HomePage({super.key, required this.selectedLoc});

  @override
  Widget build(BuildContext context) {
    final AlarmController controller = Get.put(AlarmController());
    final responsive = Responsive.of(context);

    return Scaffold(
      body: SafeArea(
        top: false,
        child: Container(
          decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
          child: Padding(
            padding: EdgeInsets.only(
              top: responsive.height(0.07),
              bottom: responsive.paddingMedium(),
              left: responsive.paddingMedium(),
              right: responsive.paddingMedium(),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _locationHeader(responsive),
                responsive.vSpace(0.015),
                _locationCard(responsive),
                responsive.vSpace(0.02),
                _alarmTitle(responsive),
                responsive.vSpace(0.01),
                _alarmList(controller, responsive),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: _selectAlarmFAB(context, controller, responsive),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  /// location title widget
  Widget _locationHeader(Responsive responsive) {
    return Text(
      "Selected Location",
      style: responsive.textStyle(
        fontSize: responsive.fontXL(),
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  /// location card widget
  Widget _locationCard(Responsive responsive) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: responsive.paddingMedium(),
        vertical: responsive.paddingMedium(),
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(responsive.radiusLarge() * 2),
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_on_outlined,
            color: Colors.white54,
            size: responsive.iconMedium(),
          ),
          responsive.hSpace(0.02),
          Expanded(
            child: Text(
              selectedLoc,
              style: responsive.textStyle(color: Colors.white54),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// alarm title widget
  Widget _alarmTitle(Responsive responsive) {
    return Text(
      "Alarms",
      style: responsive.textStyle(
        fontSize: responsive.fontLarge(),
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  /// alarm list Widget
  Widget _alarmList(AlarmController controller, Responsive responsive) {
    return Expanded(
      child: Obx(
        () => ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: controller.alarms.length,
          itemBuilder: (context, index) =>
              _alarmCard(controller, index, responsive),
        ),
      ),
    );
  }

  /// alarm card widget
  Widget _alarmCard(
    AlarmController controller,
    int index,
    Responsive responsive,
  ) {
    final alarm = controller.alarms[index];
    bool isActive = alarm['status'];

    return Container(
      margin: EdgeInsets.only(bottom: responsive.height(0.015)),
      padding: EdgeInsets.symmetric(horizontal: responsive.paddingLarge()),
      height: responsive.height(0.065),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(responsive.radiusMedium() * 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            alarm['time'],
            style: responsive.textStyle(
              fontSize: responsive.fontLarge(),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Row(
            children: [
              Text(
                alarm['date'],
                style: responsive.textStyle(
                  fontSize: responsive.fontSmall(),
                  color: Colors.white38,
                ),
              ),
              responsive.hSpace(0.02),
              Transform.scale(
                scale: responsive.isTablet ? 1.2 : 0.9,
                child: Switch(
                  value: isActive,
                  onChanged: (val) => controller.toggleAlarm(index, val),
                  activeColor: Colors.white,
                  activeTrackColor: Colors.blue,
                  inactiveThumbColor: Colors.black,
                  inactiveTrackColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// select alarm floating action button
  Widget _selectAlarmFAB(
    BuildContext context,
    AlarmController controller,
    Responsive responsive,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 70.0, right: 5.0),
      child: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Colors.lightBlue,
        onPressed: () async {
          TimeOfDay? picked = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
          );
          if (picked != null) controller.addAlarm(picked);
        },
        child: Icon(
          Icons.add,
          color: Colors.white,
          size: responsive.iconMedium() * 1.2,
        ),
      ),
    );
  }
}
