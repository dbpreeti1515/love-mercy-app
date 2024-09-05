import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inloveandmercy/app/utils/appColour.dart'; // Import the appColour file

class CustomTextField extends StatefulWidget {
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator; // Validation function

  const CustomTextField({
    Key? key,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    required this.controller,
    this.validator,
  }) : super(key: key);

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _isObscured; // To manage the visibility of the password

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText; // Initialize with the provided obscureText value
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _isObscured,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: Container(
          width: 80, // Adjust the width as needed
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: Colors.black), // Include the icon
              SizedBox(width: 10), // Add space between icon and divider
              // VerticalDivider(
              //   color: Colors.red, // Divider color
              //   thickness: 1, // Divider thickness
              //   width: 10,
              // ),
              Container(
                height: 30,
                width: 2,
                color: kPrimaryColor,
              )
            ],
          ),
        ),
        suffixIcon: widget.obscureText
            ? IconButton(
          icon: Icon(
            _isObscured ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _isObscured = !_isObscured;
            });
          },
        )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: kPrimaryColor, width: 2), // Use primary color
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: kPrimaryColor, width: 2), // Focused state
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: kPrimaryColor, width: 2), // Enabled state
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red, width: 2), // Error state
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red, width: 2), // Focused error state
        ),
      ),
      validator: widget.validator, // Apply the validation function
    );
  }
}



class AppTextRoboto extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  final TextStyle? style; // New parameter for custom TextStyle

  const AppTextRoboto({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
    this.style, // Initialize the new parameter
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style ??
          GoogleFonts.roboto(
            fontSize: fontSize ?? 14,
            fontWeight: fontWeight ?? FontWeight.normal,
            fontStyle: FontStyle.normal,
            color: color ?? Colors.white,
            height: height ?? 1.6,
            decoration: textDecoration ?? TextDecoration.none,
          ),
      textAlign: textAlign,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}


class AppButtonlarge extends StatelessWidget {
  final String text;
  final Function onPress;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  final TextStyle? style;

  const AppButtonlarge({
    Key? key,
    required this.text,
    required this.onPress,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPress();
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 75 / 100,
        height: MediaQuery.of(context).size.height * 5.5 / 100,
        decoration: const BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        alignment: Alignment.center,
        child: AppTextRoboto(
          text: text,
          style: style,
        ),
      ),
    );
  }
}




class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color backgroundColor;
  final Color iconColor;
  final VoidCallback? onBackPressed;
  final bool centerTitle; // Add this parameter to control title centering

  CustomAppBar({
    required this.title,
    this.backgroundColor = Colors.blue, // Default color
    this.iconColor = Colors.white,     // Default icon color
    this.onBackPressed,
    this.centerTitle = true, // Default to centering the title
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      title: Text(
        title,
        style: TextStyle(
          color: iconColor,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: centerTitle, // Use the new centerTitle parameter
      iconTheme: IconThemeData(
        color: iconColor,
      ),
      leading: IconButton(
        icon: Icon(CupertinoIcons.back),
        onPressed: onBackPressed ?? () {
          Navigator.of(context).pop(); // Default back action
        },
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter your password';
  }

  // Check password length (minimum 8 characters)
  if (value.length < 8) {
    return 'Password must be at least 8 characters long';
  }

  // Check if password contains uppercase letter
  if (!RegExp(r'[A-Z]').hasMatch(value)) {
    return 'Password must contain at least one uppercase letter';
  }

  // Check if password contains lowercase letter
  if (!RegExp(r'[a-z]').hasMatch(value)) {
    return 'Password must contain at least one lowercase letter';
  }

  // Check if password contains digit
  if (!RegExp(r'[0-9]').hasMatch(value)) {
    return 'Password must contain at least one number';
  }

  // Check if password contains special character
  if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
    return 'Password must contain at least one special character';
  }

  return null;
}


class CustomTextFormField extends StatelessWidget {
  final String ?labelText;
  final String hintText;
  final TextStyle? labelStyle;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool isPassword;

  const CustomTextFormField({
    Key? key,
    // required this.labelText,
     this.labelStyle,
    required this.hintText,
    required this.controller,
    required this.validator,
    this.isPassword = false,  this.labelText, // By default, it's not a password field
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword, // This is for hiding the text if it's a password field
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: labelStyle,
        hintText: hintText,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange), // Bottom border color when not focused
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.blue), // Bottom border color when focused
        ),
        border: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange), // Default bottom border color
        ),
      ),
      validator: validator, // Apply the custom validation logic passed to the widget
    );
  }
}
