import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Column TextFieldWidget(TextEditingController? controller,String text,bool obscure) {

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Label for the email field
      Align(
        alignment: AlignmentGeometry.centerLeft,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              decoration: TextDecoration.none,
              color: Colors.black87,
            ),
          ),
        ),
      ),
      Stack(
        children: [
          SvgPicture.asset('assets/icons/Text.svg'),
          Material(
            type: MaterialType.transparency,
            child: TextField(
              obscureText: obscure,
              controller: controller,
              decoration: InputDecoration(
                border: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.symmetric(horizontal: 15),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
