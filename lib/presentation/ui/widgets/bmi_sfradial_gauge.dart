import 'package:bmi_calculator/presentation/ui/controller/home_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
class BmiSfRadialGaugeWidget extends StatelessWidget {
  const BmiSfRadialGaugeWidget({
    super.key,

  });


  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageController>(
      builder: (controller) {
        return SfRadialGauge(
          axes:<RadialAxis> [
            RadialAxis(
              minimum: 15,
              maximum: 50,
              ranges:<GaugeRange> [
                GaugeRange(startValue: 15, endValue: 19,color: Colors.blue,),
                GaugeRange(startValue: 19, endValue: 25,color: Colors.green,),
                GaugeRange(startValue: 25, endValue: 30,color: Colors.yellow,),
                GaugeRange(startValue: 30, endValue: 40,color: Colors.redAccent,),
                GaugeRange(startValue: 40, endValue: 50,color: Colors.red,),
              ],
              pointers: <GaugePointer>[
                NeedlePointer(value: controller.result,)


              ],
              annotations: <GaugeAnnotation>[
                GaugeAnnotation(widget: Text(controller.result.toStringAsFixed(2),style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                  angle: 90,positionFactor: 0.5,),
              ],
            ),
          ],
        );
      }
    );
  }
}