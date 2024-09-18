import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart'; // Import the appColour file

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

class AppTextNunito extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  final TextStyle? style; // New parameter for custom TextStyle

  const AppTextNunito({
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
          GoogleFonts.nunito(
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
  final double? width;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  final TextStyle? style;
  final Color ?borderColor;
  final IconData ?icon;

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
    this.width,
    this.borderColor,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPress();
      },
      child: Container(
        width:width?? MediaQuery.of(context).size.width * 75 / 100,
        height: height?? MediaQuery.of(context).size.height * 5.5 / 100,
        decoration:  BoxDecoration(
          color: color?? kPrimaryColor,
          border: Border.all(color: borderColor??kPrimaryColor),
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
  final IconData? icon;
  final Color backgroundColor;
  final Color iconColor;
  final VoidCallback? onBackPressed;
  final bool centerTitle; // Add this parameter to control title centering

  CustomAppBar({
    this.icon,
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
        icon:  Icon(CupertinoIcons.back),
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
  final IconData? SufixIcon;
  final String? labelText;
  final String hintText;
  final TextStyle? labelStyle;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final bool? enabled;
  final bool? readOnly;
  final VoidCallback? onTap;

  const CustomTextFormField({
    Key? key,
    this.labelStyle,
    required this.hintText,
    this.controller,
    this.validator,
    this.SufixIcon,
    this.enabled,
    this.readOnly,
    this.onTap,
    this.isPassword = false,
    this.labelText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onTap: onTap, // Execute the onTap callback directly
      readOnly: readOnly ?? false,
      obscureText: isPassword, // This is for hiding the text if it's a password field
      decoration: InputDecoration(
        // contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 5),
        suffixIcon: SufixIcon != null ? Icon(SufixIcon) : null,
        labelText: labelText,
        labelStyle: labelStyle,
        hintText: hintText,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange, width: 2), // Bottom border color when not focused
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange, width: 2), // Bottom border color when focused
        ),
        border: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange, width: 2), // Default bottom border color
        ),
      ),
      validator: validator, // Apply the custom validation logic passed to the widget
    );
  }
}

class ChoiceChipWidget extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const ChoiceChipWidget({
    Key? key,
    required this.label,
    required this.isSelected,
    required this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected, // Handle tap
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: Colors.orange),
          color: isSelected ? Colors.transparent : Colors.white,
        ),
        child: Row(mainAxisSize: MainAxisSize.min,
          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Custom Radio Button
            Icon(size: 15,
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: Colors.orange,
            ),
            SizedBox(width: 8.0),
            Text(label,style: AppTextstyle.blacksmallnormal,),
          ],
        ),
      ),
    );
  }
}

class CustomDropdownFormField extends StatelessWidget {
  final String? labelText;
  final TextStyle? labelStyle;
  final String hintText;
  final String? value; // To hold the currently selected value
  final List<DropdownMenuItem<String>> items; // Dropdown items
  final Function(String?)? onChanged; // Callback for selection change

  const CustomDropdownFormField({
    Key? key,
    required this.hintText,
    this.labelStyle,
    this.labelText,
    this.value,
    required this.items,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value, // Initial selected value
      isDense: true, // Makes the dropdown more compact
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: labelStyle,
        hintText: hintText,
        contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 5), // Adjust this to control the space
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: kSecondaryColor),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: kSecondaryColor),
        ),
        border: const UnderlineInputBorder(
          borderSide: BorderSide(color: kSecondaryColor),
        ),
      ),
      items: items,
      onChanged: onChanged, // Handle value change
    );
  }
}


Widget sectionHeading(String title, String subtitle, VoidCallback onViewAll) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
      TextButton(
        onPressed: onViewAll,
        child:  Text(
          'View All',
          style: AppTextstyle. blacksmallunderline
        ),
      ),
    ],
  );
}

