import 'package:bmi_calculator/presentation/ui/controller/home_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class BodyMassIndexWidget extends StatelessWidget {
  const BodyMassIndexWidget({
    super.key,

  });



  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageController>(
      builder: (controller) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(controller.condition,style: TextStyle(fontSize:25,color: controller.indexColors,fontWeight: FontWeight.bold),),
            SizedBox(width: 8,),
            Text(controller.result.toStringAsFixed(2),style: TextStyle(fontSize:25,fontWeight: FontWeight.bold))
          ],
        );
      }
    );
  }


}