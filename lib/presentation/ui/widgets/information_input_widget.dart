import 'package:flutter/material.dart';
class InformationInputWidget extends StatelessWidget {
  const InformationInputWidget({
    super.key,
    required this.inputController,
    required this.hint_Text,
    //required this.formKey,

  });

  final TextEditingController inputController;
  final String hint_Text;
   //final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value){
        if(value?.isEmpty??true){
          return ' Enter number';
        }
        final RegExp digitOnlyRegExp=RegExp(r'^[0-9]+$');
        if(!digitOnlyRegExp.hasMatch(value!)){
          return 'Enter number';
        }
        return null;
      },
      controller: inputController,
      decoration: InputDecoration(hintText: hint_Text),);
  }
}
