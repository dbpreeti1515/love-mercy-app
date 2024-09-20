import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart'; // Import the appColour file
// final h = MediaQuery.of(context).size.height;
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
class CustomMultiSelectDropdown extends StatefulWidget {
  final String label;
  final List<String> items;
  final RxList<String> selectedValues;

  CustomMultiSelectDropdown({
    required this.label,
    required this.items,
    required this.selectedValues,
  });

  @override
  _CustomMultiSelectDropdownState createState() =>
      _CustomMultiSelectDropdownState();
}

class _CustomMultiSelectDropdownState extends State<CustomMultiSelectDropdown> {
  bool _showDropdown = false; // Track if dropdown is expanded

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: TextStyle(color: Colors.black)),
        SizedBox(height: 10),
        GestureDetector(
          onTap: () {
            // Toggle dropdown expansion when tapped
            setState(() {
              _showDropdown = !_showDropdown;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.orange, width: 2), // Only bottom border
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Show selected chips or placeholder if none selected
                Expanded(
                  child: widget.selectedValues.isEmpty
                      ? Text('Select ${widget.label}', style: TextStyle(color: Colors.grey))
                      : Wrap(
                    spacing: 8.0,
                    children: widget.selectedValues.map((value) {
                      return Chip(
                        label: Text(value),
                        onDeleted: () {
                          setState(() {
                            widget.selectedValues.remove(value);
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
                // Dropdown icon
                Icon(
                  _showDropdown ? Icons.arrow_drop_up : Icons.arrow_drop_down, // Change icon based on state
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ),
        // Show dropdown list if expanded
        _showDropdown
            ? Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border(
              bottom: BorderSide(color: Colors.orange, width: 2), // Only bottom border
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: widget.items.map((item) {
              return CheckboxListTile(
                tileColor: Colors.orange, // Checkbox background color
                checkColor: Colors.white,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: Colors.orange, // Checkbox background color
                contentPadding: EdgeInsets.zero,// Checkbox on the left
                title: Text(
                  item,
                  overflow: TextOverflow.ellipsis, // Prevents overflow issues
                  maxLines: 1, // Restrict to a single line
                ),
                value: widget.selectedValues.contains(item),
                onChanged: (bool? isSelected) {
                  setState(() {
                    if (isSelected == true) {
                      widget.selectedValues.add(item);
                    } else {
                      widget.selectedValues.remove(item);
                    }
                  });
                },
              );
            }).toList(),
          ),
        )
            : Container(), // Hide dropdown list if not expanded
      ],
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
  final TextInputType? keyboardType;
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
    this.keyboardType
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 35,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType??TextInputType.text,
        onTap: onTap, // Execute the onTap callback directly
        readOnly: readOnly ?? false,
        obscureText: isPassword, // This is for hiding the text if it's a password field
        decoration: InputDecoration(
          // contentPadding: EdgeInsets.symmetric(vertical: 0), // Adjust vertical padding here

          // contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 5),
          suffixIcon: SufixIcon != null ? Icon(SufixIcon) : null,
          labelText: labelText,
          labelStyle: labelStyle,
          hintText: hintText,
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.orange, width: 1), // Bottom border color when not focused
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.orange, width: 1), // Bottom border color when focused
          ),
          border: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.orange, width: 1), // Default bottom border color
          ),
        ),
        validator: validator, // Apply the custom validation logic passed to the widget
      ),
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
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: Colors.orange),
          color: isSelected ? Colors.transparent : Colors.white,
        ),
        child: Row(mainAxisSize: MainAxisSize.min,
          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Custom Radio Button
            Icon(size: MediaQuery.of(context).size.height * 2 / 100,
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: Colors.orange,
            ),
            SizedBox(width: 4.0),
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
    return SizedBox(height: 30, // Adjust the height as needed
      child: DropdownButtonFormField<String>(
        value: value, // Initial selected value
        isDense: true, // Makes the dropdown more compact
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: labelStyle,
          hintText: hintText,
          // contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 5), // Adjust this to control the space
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
      ),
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


class DynamicSearchBar extends StatefulWidget {
  final List<String> hintOptions; // List of hint options
  final Duration interval; // Interval for changing hint text
  final Function(String) onChanged; // Callback when the text is changed

  const DynamicSearchBar({
    Key? key,
    required this.hintOptions,
    required this.onChanged,
    this.interval = const Duration(seconds: 3),
  }) : super(key: key);

  @override
  _DynamicSearchBarState createState() => _DynamicSearchBarState();
}

class _DynamicSearchBarState extends State<DynamicSearchBar> {
  late Timer _timer;
  RxString _currentHint = ''.obs; // Observable for current hint text
  final FocusNode _focusNode = FocusNode(); // To monitor focus on the TextField
  RxBool _isFocused = false.obs; // To track if the TextField is focused
  final TextEditingController _controller = TextEditingController(); // To track the input

  @override
  void initState() {
    super.initState();
    _currentHint.value = widget.hintOptions[0]; // Start with the first hint

    // Timer to update the hint text at the given interval
    _timer = Timer.periodic(widget.interval, (timer) {
      _updateHintText();
    });

    // Listen to focus changes
    _focusNode.addListener(() {
      _isFocused.value = _focusNode.hasFocus;
    });

    // Listen to text input changes
    _controller.addListener(() {
      setState(() {});
    });
  }

  void _updateHintText() {
    // Get the current index of the hint and cycle through the list
    int currentIndex = widget.hintOptions.indexOf(_currentHint.value);
    int nextIndex = (currentIndex + 1) % widget.hintOptions.length;
    _currentHint.value = widget.hintOptions[nextIndex];
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel the timer when the widget is disposed
    _focusNode.dispose(); // Dispose of the focus node
    _controller.dispose(); // Dispose of the text controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool shouldShowHint = !_isFocused.value && _controller.text.isEmpty;

      return Container(
        height: MediaQuery.of(context).size.height * 5/100, // Adjust height as necessary
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 15), // Padding for the container
        child: Row(
          children: [
            // Constant part "Search by"
            if (shouldShowHint) // Show the hint text only when the TextField is not focused and is empty
              const Text(
                'Search by ',
                style: TextStyle(color: Colors.grey,fontSize: 14),
              ),
            // AnimatedSwitcher for dynamic text
            if (shouldShowHint) // Hide the dynamic hint when focused or text is written
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500), // Animation duration
                switchInCurve: Curves.easeInOut, // Smoother transition in
                switchOutCurve: Curves.easeInOut, // Smoother transition out
                transitionBuilder: (Widget child, Animation<double> animation) {
                  // Slide transition for hint text going down and coming up
                  final offsetAnimation = Tween<Offset>(
                    begin: const Offset(0.0, 1.0), // Start from below
                    end: Offset.zero, // End at its original position
                  ).animate(animation);

                  return SlideTransition(
                    position: offsetAnimation,
                    child: FadeTransition(
                      opacity: animation, // Fades out and fades in the text
                      child: child,
                    ),
                  );
                },
                child: Text(
                  '"${_currentHint.value}"', // Dynamic hint text
                  key: ValueKey<String>(_currentHint.value), // Key ensures proper switch
                  style: const TextStyle(color: kPrimaryColor,fontSize: 14),
                ),
              ),
            const SizedBox(width: 8), // Space between hint and input field
            Expanded(
              child: TextField(
                onChanged: widget.onChanged,
                focusNode: _focusNode, // Attach the focus node to track focus state
                controller: _controller, // Attach the text controller to track input
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: null, // Remove the default hint text
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}


