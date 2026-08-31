import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String hintText;
  final Icon prefixicon;
  final IconButton? sufixicon;
  final bool? isPasswordShown;
  final TextInputType keyboardTybe;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const CustomTextFormField({super.key,
   required this.hintText,
   required this.prefixicon, 
   required this.keyboardTybe, 
   required this.controller,
   required this.validator,   
   this.sufixicon, 
   this.isPasswordShown 

   });


  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      controller: controller,
      keyboardType: keyboardTybe,
      obscureText: isPasswordShown ?? false,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixicon,
        suffixIcon: sufixicon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 1, 99, 68),
            width: 3,
          )
        ),
        
       
      ),


    );
  }
}