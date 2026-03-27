import 'package:bmi_calculator/presentation/ui/controller/home_page_controller.dart';
import 'package:bmi_calculator/presentation/ui/widgets/bmi_mass_index_widget.dart';
import 'package:bmi_calculator/presentation/ui/widgets/bmi_sfradial_gauge.dart';
import 'package:bmi_calculator/presentation/ui/widgets/information_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _weightTEController = TextEditingController();
  final TextEditingController _feetTEController = TextEditingController();
  final TextEditingController _inchTEtController = TextEditingController();
  final GlobalKey<FormState> _formKey= GlobalKey<FormState>();
  final HomePageController _homePageController = Get.find<HomePageController>();
  //double result=0.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BMI Calculator'),
        backgroundColor: Colors.pink,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                InformationInputWidget(inputController: _weightTEController,hint_Text: 'Weight',),
                SizedBox(height: 10,),
                InformationInputWidget(inputController: _feetTEController,hint_Text: 'height in feet',),
                SizedBox(height: 10,),
                InformationInputWidget(inputController: _inchTEtController,hint_Text: 'rest inch',),
                SizedBox(height: 10,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent,foregroundColor: Colors.white),
                    onPressed:(){

                  if(_formKey.currentState!.validate()){
                    _calculateBmi();

                  }

                } , child: Text('Calculate')),
                SizedBox(height: 10,),
                BmiSfRadialGaugeWidget(),
                GetBuilder<HomePageController>(
                  builder: (controller) {
                    return Column(
                      children: [
                        if(controller.result<19)
                          BodyMassIndexWidget(),
                        if(controller.result>=19 && controller.result<25)
                          BodyMassIndexWidget(),
                        if(controller.result>=25 && controller.result<30)
                          BodyMassIndexWidget(),
                        if(controller.result>=30 && controller.result<40)
                          BodyMassIndexWidget(),
                        if(controller.result>=40)
                          BodyMassIndexWidget()
                      ],
                    );
                  }
                )


              ],
            ),
          ),
        ),
      ),
    );
  }
  void _calculateBmi(){
    double weight = double.tryParse(_weightTEController.text)!;
    double feet = double.tryParse(_feetTEController.text)!;
    double inch = double.tryParse(_inchTEtController.text)!;
    _homePageController.getCalculateBMI(weight: weight, feet: feet, inch: inch);



  }
}






