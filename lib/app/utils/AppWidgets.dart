import 'dart:async';

import 'package:country_list_pick/country_list_pick.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:table_calendar/table_calendar.dart'; // Import the appColour file

// final h = MediaQuery.of(context).size.height;
class CustomTextField extends StatefulWidget {
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator; // Validation function
  final String? Function(String?)? onchanged; // Validation function
  final int? maxlength; // Maximum words allowed (optional)

  const CustomTextField({
    Key? key,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    required this.controller,
    this.validator,
    this.onchanged,
    this.maxlength,

  }) : super(key: key);

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _isObscured; // To manage the visibility of the password

  @override
  void initState() {
    super.initState();
    _isObscured =
        widget.obscureText; // Initialize with the provided obscureText value
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(maxLength: widget.maxlength,

      controller: widget.controller,
      obscureText: _isObscured,
      decoration: InputDecoration(
        counterText: "",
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
          borderSide:
              BorderSide(color: kPrimaryColor, width: 2), // Use primary color
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: kPrimaryColor, width: 2), // Focused state
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: kPrimaryColor, width: 2), // Enabled state
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red, width: 2), // Error state
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: Colors.red, width: 2), // Focused error state
        ),
      ),
      validator: widget.validator, // Apply the validation function
      onChanged: widget.onchanged,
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
        Text(widget.label, style: AppTextstyle.blacksmall),
        GestureDetector(
          onTap: () {
            // Toggle dropdown expansion when tapped
            setState(() {
              _showDropdown = !_showDropdown;
            });
          },
          child: Container(
            // height: 50, // Fixed height for the text field area
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                    color: Colors.orange, width: 1), // Only bottom border
              ),
            ),
            child: Row(
              children: [
                // Wrap selected items in a scrollable view
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: widget.selectedValues.isEmpty
                        ? Text(
                      'Select ${widget.label}',
                      style: TextStyle(color: Colors.grey),
                    )
                        : Wrap(
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: widget.selectedValues.map((value) {
                        return Container(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(value, style: AppTextstyle.blacksmall),
                              SizedBox(width: 5),
                              GestureDetector(
                                onTap: () {
                                  // Handle deletion of the value
                                  setState(() {
                                    widget.selectedValues.remove(value);
                                  });
                                },
                                child: Container(
                                  padding: EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: kbuttionColour),
                                  ),
                                  child: Icon(
                                    Icons.clear,
                                    size: 12,
                                    color: kbuttionColour,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                // Dropdown icon
                Icon(
                  _showDropdown
                      ? Icons.arrow_drop_up
                      : Icons.arrow_drop_down,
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
            color: Colors.white,
            border: Border(
              bottom: BorderSide(
                  color: Colors.orange, width: 1), // Only bottom border
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: widget.items.map((item) {
              return ListTile(
                leading: Transform.scale(
                  scale: 1.2, // Adjust checkbox size if needed
                  child: Checkbox(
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
                    checkColor: Colors.white,
                    activeColor: Colors.orange,
                    side: BorderSide(
                      color: kbuttionColour,
                      width: 1,
                    ),
                  ),
                ),
                title: Text(
                  item,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(color: Colors.black),
                ),
                contentPadding: EdgeInsets.zero,
              );
            }).toList(),
          ),
        )
            : Container(), // Hide dropdown list if not expanded
      ],
    );
  }
}


// Country Picker Modal Trigger
class CustomCountryPickerDropdown extends StatelessWidget {
  final String? hintText;
  final TextStyle? hintStyle;

  final String? selectedCountry;
  final Function(String)? onCountrySelected;

  const CustomCountryPickerDropdown({
    Key? key,
    this.hintText,
    this.hintStyle,
    this.selectedCountry,
    this.onCountrySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Show country picker modal when tapping on the dropdown
        showCountryPickerModal(context, (selectedCountry) {
          if (onCountrySelected != null) {
            onCountrySelected!(selectedCountry);
          }
        });
      },
      child: AbsorbPointer(
        child: SizedBox(
          height: 40,
          child: TextFormField(
            decoration: InputDecoration(
              hintStyle: AppTextstyle.blacksmall,
              hintText: selectedCountry != null && selectedCountry!.isNotEmpty
                  ? selectedCountry
                  : hintText ?? "Select Country",
              suffixIcon: const Icon(Icons.arrow_drop_down), // Dropdown icon
              contentPadding:
              const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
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
            readOnly: true,
          ),
        ),
      ),
    );
  }

  // Method to show the country picker modal
  void showCountryPickerModal(
      BuildContext context, Function(String) onCountrySelected) {
    showCountryPicker(
      context: context,
      showPhoneCode: false, // optional. Shows phone code before country name.
      countryListTheme: CountryListThemeData(
        flagSize: 25,
        backgroundColor: Colors.white,
        textStyle: const TextStyle(fontSize: 16, color: Colors.blueGrey),
        bottomSheetHeight: 500, // Optional. Country list modal height
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
        inputDecoration: InputDecoration(
          labelText: 'Search',
          labelStyle: AppTextstyle.blacksmall,
          hintText: 'Start typing to search',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color(0xFF8C98A8).withOpacity(0.2),
            ),
          ),
        ),
      ),
      onSelect: (Country country) {
        onCountrySelected(country.name);
      },
    );
  }
}

class CountryPickerWidget extends StatelessWidget {
  final String title;
  final String initialSelection;
  final Function(String) onCountrySelected;

  const CountryPickerWidget({
    Key? key,
    required this.title,
    required this.initialSelection,
    required this.onCountrySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        CountryListPick(
          // appBar: AppBar(
          //   backgroundColor: Colors.blue,
          //   title: Text('Select $title'),
          // ),
          theme: CountryTheme(
            isShowFlag: true,
            isShowTitle: true,
            isShowCode: false,
            isDownIcon: true,
            showEnglishName: true,
          ),
          initialSelection: initialSelection,
          onChanged: (CountryCode? code) {
            if (code != null) {
              onCountrySelected(code.name!);
            }
          },
          useUiOverlay: true,
          useSafeArea: false,
        ),
        SizedBox(height: 10),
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
  final Color? borderColor;
  final IconData? icon;
  final bool disabled; // New property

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
    this.disabled = false, // Default to false
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: disabled ? null : () => onPress(),
      child: Container(
        width: width ?? MediaQuery.of(context).size.width * 75 / 100,
        height: height ?? MediaQuery.of(context).size.height * 5.5 / 100,
        decoration: BoxDecoration(
          color: disabled
              ? Colors.grey // Greyed out color for disabled state
              : color ?? kPrimaryColor,
          border: Border.all(color: borderColor ?? kPrimaryColor),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        alignment: Alignment.center,
        child: AppTextRoboto(
          text: text,
          style: style ??
              TextStyle(
                color: disabled ? Colors.black54 : Colors.white, // Adjust text color
              ),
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
    this.iconColor = Colors.white, // Default icon color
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
        onPressed: onBackPressed ??
            () {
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
  final IconData? PrefixIcon;
  final String? labelText;
  final String hintText;
  final TextStyle? labelStyle;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final bool? enabled;
  final bool? readOnly;
  final VoidCallback? onTap;
  final VoidCallback? IconButtonCallback;
  final TextInputType? keyboardType;
  final String? value; // Optional initial value for the field
  final Function(String)? onChanged;

  const CustomTextFormField(
      {Key? key,
        this.labelStyle,
        required this.hintText,
        this.controller,
        this.validator,
        this.PrefixIcon,
        this.SufixIcon,
        this.enabled,
        this.readOnly,
        this.onTap,
        this.IconButtonCallback,
        this.isPassword = false,
        this.labelText,
        this.keyboardType,
        this.value,
        this.onChanged, // Include in the constructor
        String? errorText}) // Include value in the constructor
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Set initial value if provided
    if (value != null && controller != null) {
      controller!.text = value!;
    }

    return SizedBox(
      height: 40,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.text,
        onTap: onTap, // Execute the onTap callback directly
        readOnly: readOnly ?? false,
        obscureText: isPassword, // Hide the text if it's a password field
        onChanged: onChanged,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          suffixIcon: SufixIcon != null
              ? IconButton(
            icon: Icon(SufixIcon),
            onPressed: IconButtonCallback, // Triggered on icon press
          )
              : null,          prefixIcon: PrefixIcon != null ? Icon(PrefixIcon) : null,
          labelText: labelText,
          labelStyle: AppTextstyle.blacksmall ?? labelStyle,
          hintText: hintText,
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(
              color: Colors.orange,
              width: 1, // Bottom border color when not focused
            ),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(
              color: Colors.orange,
              width: 1, // Bottom border color when focused
            ),
          ),
          border: const UnderlineInputBorder(
            borderSide: BorderSide(
              color: Colors.orange, width: 1, // Default bottom border color
            ),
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
        child: Row(
          mainAxisSize: MainAxisSize.min,
          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Custom Radio Button
            Icon(
              size: MediaQuery.of(context).size.height * 2 / 100,
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: Colors.orange,
            ),
            SizedBox(width: 4.0),
            Text(
              label,
              style: AppTextstyle.blacksmallnormal,
            ),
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
  final bool enabled; // Add an 'enabled' property to control interactivity
  const CustomDropdownFormField({
    Key? key,
    required this.hintText,
    this.labelStyle,
    this.labelText,
    this.value,
    required this.items,
    this.onChanged,
    this.enabled = true, // Default to true (enabled by default)
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40, // Adjust the height as needed
      child: DropdownButtonFormField<String>(
        value: value, // Initial selected value
        isDense: true, // Makes the dropdown more compact
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: labelStyle ?? AppTextstyle.blackverysmall,
          hintText: hintText,
          contentPadding: const EdgeInsets.symmetric(
              vertical: 10, horizontal: 12), // Adjust padding
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: kSecondaryColor),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: kSecondaryColor),
          ),
          border: const UnderlineInputBorder(
            borderSide: BorderSide(color: kSecondaryColor),
          ),
          // suffixIcon: const Icon(Icons.arrow_drop_down), // Ensure dropdown icon is consistent
        ),

        items: enabled
            ? items // Show dropdown items only if enabled
            : null, // Disable dropdown if not enabled
        onChanged: enabled ? onChanged : null, // Handle value change only if enabled
        disabledHint: Text(
          hintText,
          style: const TextStyle(color: Colors.grey), // Style for the disabled hint
        ),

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
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
      TextButton(
        onPressed: onViewAll,
        child: Text('View All', style: AppTextstyle.blacksmallunderline),
      ),
    ],
  );
}
Widget sectionHeadingNormal(String title, String subtitle,) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
      // TextButton(
      //   onPressed: onViewAll,
      //   child: Text('View All', style: AppTextstyle.blacksmallunderline),
      // ),
    ],
  );
}

class PlanCard extends StatelessWidget {
  final String planName;
  final String price;
  final String duration;
  final List<String> features;
  final double width;
  final double height;
  final bool isActive;
  final VoidCallback ontap;

  PlanCard({
    required this.planName,
    required this.price,
    required this.duration,
    required this.features,
    required this.width,
    required this.height,
    required this.ontap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height / 8,
      width: width / 3.9,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: isActive
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFDE8E4), // Light pinkish start color
                  Color(0xFFF5C3CC), // Soft pinkish color
                ],
              )
            : null, // No gradient for inactive cards
        color: isActive ? null : Colors.white, // White for inactive cards
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, 4), // Shadow position
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Plan Name
          Container(
            alignment: Alignment.center,
            child: Text(planName, style: AppTextstyle.primaryMid),
          ),
          // Price
          Container(
            padding: EdgeInsets.only(left: width / 5),
            child: Text(price,
                style: AppTextstyle.blacklarge30 // Dark purple for the price
                ),
          ),

          Padding(
            padding: EdgeInsets.only(left: width / 5),
            child: Text(duration, style: AppTextstyle.greybold20),
          ),
          SizedBox(height: height * 0.02),

          // Features
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: features.map((feature) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 6,
                      backgroundColor: kPrimaryColor,
                    ),
                    SizedBox(width: width * 0.02),
                    Text(feature, style: AppTextstyle.blacksmall12),
                  ],
                ),
              );
            }).toList(),
          ),

          Spacer(), // Push the button to the bottom

          // Subscribe Button
          Center(
            child: GestureDetector(
              onTap: ontap,
              child: Container(
                alignment: Alignment.center,
                height: height / 17,
                width: width / 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF9C3068),
                      Color(0xFF9C3068), // Darker purple-pink color
// Darker purple-pink color
                      // Color(0xFFE9A8C4), // Soft pinkish color
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Text(
                  "Subscribe Now",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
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
  final TextEditingController _controller =
      TextEditingController(); // To track the input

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
    return GestureDetector(
      onTap: () {
        // When tapping anywhere on the search bar, request focus for the TextField
        _focusNode.requestFocus();
      },
      child: Obx(() {
        bool shouldShowHint = !_isFocused.value && _controller.text.isEmpty;

        return Container(
          height: MediaQuery.of(context).size.height *
              3.5 /
              100, // Adjust height as necessary
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          padding: const EdgeInsets.symmetric(
              horizontal: 15), // Padding for the container
          child: Row(
            children: [
              // Constant part "Search by"
              if (shouldShowHint) // Show the hint text only when the TextField is not focused and is empty
                const Text(
                  'Search by ',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              // AnimatedSwitcher for dynamic text
              if (shouldShowHint) // Hide the dynamic hint when focused or text is written
                AnimatedSwitcher(
                  duration:
                      const Duration(milliseconds: 500), // Animation duration
                  switchInCurve: Curves.easeInOut, // Smoother transition in
                  switchOutCurve: Curves.easeInOut, // Smoother transition out
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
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
                    key: ValueKey<String>(
                        _currentHint.value), // Key ensures proper switch
                    style: const TextStyle(
                        color: kPrimaryColor,
                        fontSize: 14), // Use appropriate color
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(

                    onChanged: widget.onChanged,
                    focusNode:
                        _focusNode, // Attach the focus node to track focus state
                    controller:
                        _controller, // Attach the text controller to track input
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: null, // Remove the default hint text
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}


class ScheduledCallCard extends StatelessWidget {
  final String initial;
  final String name;
  final String role;
  final String date;
  final String time;
  final List<dynamic> participants;
  final VoidCallback onStartCall;
  final VoidCallback onCancelCall;

  const ScheduledCallCard({
    Key? key,
    required this.initial,
    required this.name,
    required this.role,
    required this.date,
    required this.time,
    required this.participants,
    required this.onStartCall,
    required this.onCancelCall,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding:  EdgeInsets.all(w/40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundColor: kPrimaryColor,
                  radius: h * 0.04,
                  child: Text(
                    initial,
                    style: AppTextstyle.whitemidlarge,
                  ),
                ),
                SizedBox(width: w/30),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        role,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                       SizedBox(height: h/90),
                      Text(
                        '$date, $time',
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black87),
                      ),
                      const SizedBox(height: 5),
                      // Overlapping Participants Avatar List
                      // _buildParticipantsAvatars(participants, context),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton.icon(
                            icon: const Icon(Icons.video_call_sharp,
                                color: kPrimaryColor),
                            label: Text(
                              'Schedule call',
                              style: AppTextstyle.primarysmall,
                            ),
                            onPressed: onStartCall,
                          ),
                          TextButton.icon(
                            icon: const Icon(Icons.cancel, color: Colors.red),
                            label: const Text(
                              'Deny',
                              style: TextStyle(color: Colors.red),
                            ),
                            onPressed: onCancelCall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Function to create overlapping participant avatars
  Widget _buildParticipantsAvatars(List<dynamic> participants, BuildContext context) {
    final displayLimit = 3; // Show up to 3 participants directly
    List<Widget> avatarWidgets = [];

    for (int i = 0; i < participants.length && i < displayLimit; i++) {
      avatarWidgets.add(Positioned(
        left: i * 25, // Adjust the overlap spacing
        child: GestureDetector(
          onTap: () {
            // Show popup near avatar
            _showParticipantPopup(participants[i] as String, context);
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.purple.shade200,
            child: Text(
              participants[i].substring(0, 1), // Display the initial
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ));
    }

    if (participants.length > displayLimit) {
      avatarWidgets.add(Positioned(
        left: displayLimit * 25, // Adjust overlap spacing for the "+N" circle
        child: GestureDetector(
          onTap: () {
            _showMoreParticipantsPopup(
                participants.skip(displayLimit).toList(), context);
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.purple.shade100,
            child: Text(
              '+${participants.length - displayLimit}',
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ),
      ));
    }

    return Container(
        height: 40, // Adjust height to fit your design
        width: (displayLimit * 25) + 40,
        child: Stack(children: avatarWidgets));
  }

  // Function to show a popup with participant name near avatar
  void _showParticipantPopup(String participant, BuildContext context) {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    // Ensure the context is directly associated with a RenderBox
    final RenderBox box = context.findRenderObject() as RenderBox;

    if (box is RenderBox) {
      final Offset position = box.localToGlobal(Offset.zero, ancestor: overlay);

      Get.dialog(
        Positioned(
          top: position.dy - 50, // Adjust popup position as necessary
          left: position.dx + 30,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Text(participant, style: TextStyle(fontSize: 16)),
            ),
          ),
        ),
      );
    } else {
      // Fallback in case the context is not found as expected
      Get.snackbar('Error', 'Could not determine the position for the popup.');
    }
  }

  // Function to show a popup with extra participants
  void _showMoreParticipantsPopup(
      List<dynamic> extraParticipants, BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Additional Participants'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: extraParticipants.map((participant) {
            return ListTile(
              title: Text(participant as String),
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
class ScheduledCallCardMale extends StatelessWidget {
  final String initial;
  final String name;
  final String requestTo;
  final String role;
  final String date;
  final String time;
  final List<dynamic> participants;
  final VoidCallback onStartCall;
  final VoidCallback onCancelCall;

  const ScheduledCallCardMale({
    Key? key,
    required this.initial,
    required this.name,
    required this.requestTo,
    required this.role,
    required this.date,
    required this.time,
    required this.participants,
    required this.onStartCall,
    required this.onCancelCall,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding:  EdgeInsets.all(w/40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundColor: kPrimaryColor,
                  radius: h * 0.04,
                  child: Text(
                    initial,
                    style: AppTextstyle.whitemidlarge,
                  ),
                ),
                SizedBox(width: w/30),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        role,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: h/90),
                      Text(
                        '$date, $time',
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black87),
                      ),
                      SizedBox(height: h/90),

                      Text("Requested To: ",style: AppTextstyle.blacksmall,),
                      SizedBox(height: h/90),

                      Column(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.purple.shade200,
                            child: Text(
                              requestTo.isNotEmpty ? requestTo[0].toUpperCase() : '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          Text(
                            requestTo,
                            style: AppTextstyle.primarysmall10,
                          ),
                        ],
                      ),

                      TextButton.icon(
                        icon: const Icon(Icons.cancel, color: Colors.red),
                        label: const Text(
                          'Cancel Request',
                          style: TextStyle(color: Colors.red),
                        ),
                        onPressed: onCancelCall,
                      ),
                      // const Sized/Box(height: 5),

                      // Overlapping Participants Avatar List
                      // _buildParticipantsAvatars(participants, context),
                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Waiting for Response",style: AppTextstyle.primarysmall,),
                          // TextButton.icon(
                          //   icon: const Icon(Icons.cancel, color: Colors.red),
                          //   label: const Text(
                          //     'Deny',
                          //     style: TextStyle(color: Colors.red),
                          //   ),
                          //   onPressed: onCancelCall,
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Function to create overlapping participant avatars
  Widget _buildParticipantsAvatars(List<dynamic> participants, BuildContext context) {
    final displayLimit = 3; // Show up to 3 participants directly
    List<Widget> avatarWidgets = [];

    for (int i = 0; i < participants.length && i < displayLimit; i++) {
      avatarWidgets.add(Positioned(
        left: i * 25, // Adjust the overlap spacing
        child: GestureDetector(
          onTap: () {
            // Show popup near avatar
            _showParticipantPopup(participants[i] as String, context);
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.purple.shade200,
            child: Text(
              participants[i].substring(0, 1), // Display the initial
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ));
    }

    if (participants.length > displayLimit) {
      avatarWidgets.add(Positioned(
        left: displayLimit * 25, // Adjust overlap spacing for the "+N" circle
        child: GestureDetector(
          onTap: () {
            _showMoreParticipantsPopup(
                participants.skip(displayLimit).toList(), context);
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.purple.shade100,
            child: Text(
              '+${participants.length - displayLimit}',
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ),
      ));
    }

    return Container(
        height: 40, // Adjust height to fit your design
        width: (displayLimit * 25) + 40,
        child: Stack(children: avatarWidgets));
  }

  // Function to show a popup with participant name near avatar
  void _showParticipantPopup(String participant, BuildContext context) {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    // Ensure the context is directly associated with a RenderBox
    final RenderBox box = context.findRenderObject() as RenderBox;

    if (box is RenderBox) {
      final Offset position = box.localToGlobal(Offset.zero, ancestor: overlay);

      Get.dialog(
        Positioned(
          top: position.dy - 50, // Adjust popup position as necessary
          left: position.dx + 30,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Text(participant, style: TextStyle(fontSize: 16)),
            ),
          ),
        ),
      );
    } else {
      // Fallback in case the context is not found as expected
      Get.snackbar('Error', 'Could not determine the position for the popup.');
    }
  }

  // Function to show a popup with extra participants
  void _showMoreParticipantsPopup(
      List<dynamic> extraParticipants, BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Additional Participants'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: extraParticipants.map((participant) {
            return ListTile(
              title: Text(participant as String),
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}


class AvailabilityFemaleScheduleCard extends StatelessWidget {
  final String sessionType;
  final String? TimeZone;
  final String? sessionSubType;
  final String? Heading;
  final List<Map<String, dynamic>> availableDates; // List of dates and times
  final VoidCallback? onEditTap; // Optional callback for "Edit" action
  final VoidCallback? onViewAllTap; // Optional callback for "View All" action

  const AvailabilityFemaleScheduleCard({
    Key? key,
    required this.sessionType,
    this.Heading,
    this.TimeZone,
    this.sessionSubType,
    required this.availableDates,
    this.onEditTap,
    this.onViewAllTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: h / 90),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              // List of Available Dates and Times with a divider after each date
              Column(
                children: availableDates.map((date) {
                  return Column(
                    children: [
                      _buildDateRow(
                        date['date'],
                        date['times'],
                        onEditTap,
                        TimeZone.toString(),
                      ),
                      if (availableDates.indexOf(date) != availableDates.length - 1)
                        Divider(thickness: 1, color: Colors.grey.shade300),
                    ],
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Method to build each date row
  Widget _buildDateRow(String date, List<String> times, VoidCallback? onEditTap,String TimeZone) {
    return Padding(
      padding: const EdgeInsets.only(top: 4.0, bottom: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              // Text(
              //   TimeZone,
              //   style: TextStyle(fontWeight: FontWeight.bold),
              // ),
              GestureDetector(
                onTap: onEditTap,
                child: Text('Edit', style: TextStyle(color: Colors.grey, decoration: TextDecoration.underline)),
              ),
            ],
          ),
          // Text(
          //   'TimeZone: $TimeZone',
          //   style: TextStyle(fontWeight: FontWeight.bold),
          // ),

          SizedBox(height: 5),
          Wrap(
            spacing: 8,
            runSpacing: 0,
            children: times.map((time) {
              return Chip(
                label: Text(time, style: TextStyle(color: Colors.deepOrange,)),
                backgroundColor: Colors.white,
                shape: StadiumBorder(side: BorderSide(color: Colors.orange)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class AvailabilityScheduleCard extends StatelessWidget {
  final String sessionType;
  final String? sessionSubType;
  final String? Heading;
  final List<Map<String, dynamic>> availableDates; // List of dates and times
  final VoidCallback? onEditTap; // Optional callback for "Edit" action
  final VoidCallback? onViewAllTap; // Optional callback for "View All" action

  const AvailabilityScheduleCard({
    Key? key,
    required this.sessionType,
    this.Heading,
    this.sessionSubType,
    required this.availableDates,
    this.onEditTap,
    this.onViewAllTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: h / 90),
        Container(
          height: h / 20,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.purple.shade50,
                Colors.white,
              ],
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                sessionSubType ?? "", // Use the session subtype or empty string
                style: AppTextstyle.black17normal,
              ),
              // Conditionally show "View All" if `onViewAllTap` is provided
              if (onViewAllTap != null)
                GestureDetector(
                  onTap: onViewAllTap,
                  child: Text('View All', style: AppTextstyle.greysmallunderline),
                ),
            ],
          ),
        ),
        SizedBox(height: h / 90),
        if (availableDates.isNotEmpty)
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                // List of Available Dates and Times with a divider after each date
                Column(
                  children: availableDates.map((date) {
                    return Column(
                      children: [
                        _buildDateRow(
                          date['date'],
                          date['times'],
                          onEditTap,
                        ),
                        if (availableDates.indexOf(date) != availableDates.length - 1)
                          Divider(thickness: 1, color: Colors.grey.shade300),
                      ],
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

      ],
    );
  }

  // Method to build each date row
  Widget _buildDateRow(String date, List<String> times, VoidCallback? onEditTap) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              // GestureDetector(
              //   onTap: onEditTap,
              //   child: Text('Edit', style: TextStyle(color: Colors.grey, decoration: TextDecoration.underline)),
              // ),
            ],
          ),
          SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 0,
            children: times.map((time) {
              return Chip(
                label: Text(time, style: TextStyle(color: Colors.deepOrange)),
                backgroundColor: Colors.white,
                shape: StadiumBorder(side: BorderSide(color: Colors.orange)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class WaliScheduleCard extends StatelessWidget {
  final String sessionType;
  final String sessionSubType;
  final List<Map<String, dynamic>> availableDates; // List of dates and times
  final VoidCallback? onEditTap; // Optional callback for "Edit" action
  final VoidCallback? onViewAllTap; // Optional callback for "View All" action

  const WaliScheduleCard({
    Key? key,
    required this.sessionType,
    required this.sessionSubType,
    required this.availableDates,
    this.onEditTap,
    this.onViewAllTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Column(
      children: [ Container(
        height: h / 18,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.orange.shade50,
              Colors.white,
            ],
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              sessionSubType,
              style: AppTextstyle.black17normal,
            ),
            if (onViewAllTap != null)
              GestureDetector(
                onTap: onViewAllTap,
                child: Text('View All', style: AppTextstyle.greysmallunderline),
              ),
          ],
        ),
      ),
        SizedBox(height: h/90),

        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sub Session Type with View All

              SizedBox(height: h/90),

              // List of Available Dates and Times in the same container with a line after each date
              Column(
                children: availableDates.map((date) {
                  return Column(
                    children: [
                      _buildDateRow(
                        date['date'],
                        date['times'],
                        onEditTap,
                      ),
                      // Add a divider after each date row
                      if (availableDates.indexOf(date) != availableDates.length - 1)
                        Divider(thickness: 1, color: Colors.grey.shade300),
                    ],
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Method to build each date row without separation
  Widget _buildDateRow(String date, List<String> times, VoidCallback? onEditTap) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date and Edit Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: onEditTap,
                child: Text('Edit', style: TextStyle(color: Colors.grey, decoration: TextDecoration.underline)),
              ),
            ],
          ),
          SizedBox(height: 10),

          // Times as Chips
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: times.map((time) {
              return Chip(
                label: Text(time, style: TextStyle(color: Colors.deepOrange)),
                backgroundColor: Colors.white,
                shape: StadiumBorder(side: BorderSide(color: Colors.orange)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
// Create a reusable button widget
// Reusable CustomButton widget with exact gradient and shape
// Reusable CustomButton widget with exact gradient and shape
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double height;
  final double width;
  final TextStyle textStyle;

  const CustomButton({
    Key? key,
    required this.text,
    required this.onTap,
    required this.height,
    required this.width,
    required this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Center(
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF712C91), Color(0xFF9B1E59), Color(0xFF562E72)], // Updated to match second image
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(15), // Slightly rounded corners
          ),
          child: Center(
            child: Text(text, style: textStyle),
          ),
        ),
      ),
    );
  }
}


// class TimezoneDropdownExample extends StatelessWidget {
//   // List of timezones and their GMT offsets
//   final List<Map<String, String>> timezones = [
//     {"timezone": "Abidjan / Cote d'Ivoire", "gmt": "GMT+0"},
//     {"timezone": "Abu Dhabi / UAE", "gmt": "GMT+4"},
//     {"timezone": "Accra / Ghana", "gmt": "GMT+0"},
//     {"timezone": "Addis Ababa / Ethiopia", "gmt": "GMT+3"},
//     {"timezone": "Adelaide / Australia", "gmt": "GMT+9:30"},
//     {"timezone": "Aden / Yemen", "gmt": "GMT+3"},
//     {"timezone": "Algiers / Algeria", "gmt": "GMT+1"},
//     {"timezone": "Amsterdam / Netherlands", "gmt": "GMT+2"},
//     {"timezone": "Ankara / Turkey", "gmt": "GMT+3"},
//     {"timezone": "Antananarivo / Madagascar", "gmt": "GMT+3"},
//     {"timezone": "Athens / Greece", "gmt": "GMT+3"},
//     {"timezone": "Baghdad / Iraq", "gmt": "GMT+3"},
//     {"timezone": "Baku / Azerbaijan", "gmt": "GMT+4"},
//     {"timezone": "Bangkok / Thailand", "gmt": "GMT+7"},
//     {"timezone": "Beijing / China", "gmt": "GMT+8"},
//     {"timezone": "Beirut / Lebanon", "gmt": "GMT+3"},
//     {"timezone": "Belgrade / Serbia", "gmt": "GMT+2"},
//     {"timezone": "Berlin / Germany", "gmt": "GMT+2"},
//     {"timezone": "Bogota / Colombia", "gmt": "GMT-5"},
//     {"timezone": "Brasilia / Brazil", "gmt": "GMT-3"},
//     {"timezone": "Bratislava / Slovakia", "gmt": "GMT+2"},
//     {"timezone": "Brisbane / Australia", "gmt": "GMT+10"},
//     {"timezone": "Brussels / Belgium", "gmt": "GMT+2"},
//     {"timezone": "Bucharest / Romania", "gmt": "GMT+3"},
//     {"timezone": "Budapest / Hungary", "gmt": "GMT+2"},
//     {"timezone": "Cairo / Egypt", "gmt": "GMT+2"},
//     {"timezone": "Canberra / Australia", "gmt": "GMT+10"},
//     {"timezone": "Cape Town / South Africa", "gmt": "GMT+2"},
//     {"timezone": "Caracas / Venezuela", "gmt": "GMT-4"},
//     {"timezone": "Casablanca / Morocco", "gmt": "GMT+1"},
//     {"timezone": "Chennai / India", "gmt": "GMT+5:30"},
//     {"timezone": "Chicago / USA", "gmt": "GMT-5"},
//     {"timezone": "Colombo / Sri Lanka", "gmt": "GMT+5:30"},
//     {"timezone": "Copenhagen / Denmark", "gmt": "GMT+2"},
//     {"timezone": "Dhaka / Bangladesh", "gmt": "GMT+6"},
//     {"timezone": "Dubai / UAE", "gmt": "GMT+4"},
//     {"timezone": "Dublin / Ireland", "gmt": "GMT+1"},
//     {"timezone": "Edinburgh / Scotland", "gmt": "GMT+1"},
//     {"timezone": "Frankfurt / Germany", "gmt": "GMT+2"},
//     {"timezone": "Geneva / Switzerland", "gmt": "GMT+2"},
//     {"timezone": "Hanoi / Vietnam", "gmt": "GMT+7"},
//     {"timezone": "Harare / Zimbabwe", "gmt": "GMT+2"},
//     {"timezone": "Helsinki / Finland", "gmt": "GMT+3"},
//     {"timezone": "Hong Kong / China", "gmt": "GMT+8"},
//     {"timezone": "Honolulu / USA", "gmt": "GMT-10"},
//     {"timezone": "Houston / USA", "gmt": "GMT-5"},
//     {"timezone": "Istanbul / Turkey", "gmt": "GMT+3"},
//     {"timezone": "Jakarta / Indonesia", "gmt": "GMT+7"},
//     {"timezone": "Jerusalem / Israel", "gmt": "GMT+3"},
//     {"timezone": "Johannesburg / South Africa", "gmt": "GMT+2"},
//     {"timezone": "Kabul / Afghanistan", "gmt": "GMT+4:30"},
//     {"timezone": "Karachi / Pakistan", "gmt": "GMT+5"},
//     {"timezone": "Kathmandu / Nepal", "gmt": "GMT+5:45"},
//     {"timezone": "Kolkata / India", "gmt": "GMT+5:30"},
//     {"timezone": "Kuala Lumpur / Malaysia", "gmt": "GMT+8"},
//     {"timezone": "Kuwait / Kuwait", "gmt": "GMT+3"},
//     {"timezone": "Lagos / Nigeria", "gmt": "GMT+1"},
//     {"timezone": "Lahore / Pakistan", "gmt": "GMT+5"},
//     {"timezone": "Lima / Peru", "gmt": "GMT-5"},
//     {"timezone": "Lisbon / Portugal", "gmt": "GMT+1"},
//     {"timezone": "London / United Kingdom", "gmt": "GMT+1"},
//     {"timezone": "Los Angeles / USA", "gmt": "GMT-7"},
//     {"timezone": "Madrid / Spain", "gmt": "GMT+2"},
//     {"timezone": "Manila / Philippines", "gmt": "GMT+8"},
//     {"timezone": "Mexico City / Mexico", "gmt": "GMT-5"},
//     {"timezone": "Moscow / Russia", "gmt": "GMT+3"},
//     {"timezone": "Mumbai / India", "gmt": "GMT+5:30"},
//     {"timezone": "Nairobi / Kenya", "gmt": "GMT+3"},
//     {"timezone": "New Delhi / India", "gmt": "GMT+5:30"},
//     {"timezone": "New York / USA", "gmt": "GMT-4"},
//     {"timezone": "Oslo / Norway", "gmt": "GMT+2"},
//     {"timezone": "Paris / France", "gmt": "GMT+2"},
//     {"timezone": "Perth / Australia", "gmt": "GMT+8"},
//     {"timezone": "Prague / Czech Republic", "gmt": "GMT+2"},
//     {"timezone": "Quito / Ecuador", "gmt": "GMT-5"},
//     {"timezone": "Riyadh / Saudi Arabia", "gmt": "GMT+3"},
//     {"timezone": "Rome / Italy", "gmt": "GMT+2"},
//     {"timezone": "San Francisco / USA", "gmt": "GMT-7"},
//     {"timezone": "Santiago / Chile", "gmt": "GMT-4"},
//     {"timezone": "Sao Paulo / Brazil", "gmt": "GMT-3"},
//     {"timezone": "Seoul / South Korea", "gmt": "GMT+9"},
//     {"timezone": "Shanghai / China", "gmt": "GMT+8"},
//     {"timezone": "Singapore / Singapore", "gmt": "GMT+8"},
//     {"timezone": "Stockholm / Sweden", "gmt": "GMT+2"},
//     {"timezone": "Sydney / Australia", "gmt": "GMT+10"},
//     {"timezone": "Taipei / Taiwan", "gmt": "GMT+8"},
//     {"timezone": "Tokyo / Japan", "gmt": "GMT+9"},
//     {"timezone": "Toronto / Canada", "gmt": "GMT-4"},
//     {"timezone": "Vancouver / Canada", "gmt": "GMT-7"},
//     {"timezone": "Vienna / Austria", "gmt": "GMT+2"},
//     {"timezone": "Warsaw / Poland", "gmt": "GMT+2"},
//     {"timezone": "Washington / USA", "gmt": "GMT-4"},
//     {"timezone": "Wellington / New Zealand", "gmt": "GMT+12"},
//     {"timezone": "Zurich / Switzerland", "gmt": "GMT+2"},
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Select Timezone"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(Icons.language),
//                 SizedBox(width: 10),
//                 Text(
//                   "Select your time zone",
//                   style: TextStyle(color: Colors.orange, fontSize: 16),
//                 ),
//               ],
//             ),
//             SizedBox(height: 10),
//             DropdownSearch<Map<String, String>>(
//               popupProps: PopupProps.menu(
//                 showSearchBox: true, // This is how you now show the search box in the popup
//               ),
//               items: timezones,
//               itemAsString: (Map<String, String>? item) =>
//               "${item!['timezone']} (${item['gmt']})",
//               dropdownDecoratorProps: DropDownDecoratorProps(
//                 dropdownSearchDecoration: InputDecoration(
//                   labelText: "Select your time zone",
//                   border: UnderlineInputBorder(
//                     borderSide: BorderSide(color: Colors.orange, width: 1.5),
//                   ),
//                 ),
//               ),
//               onChanged: (value) {
//                 // Handle the selected value (selected timezone)
//                 print("Selected Timezone: ${value!['timezone']} (${value['gmt']})");
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Custom dropdown display
//   Widget _customDropDownExample(
//       BuildContext context, Map<String, String>? item) {
//     if (item == null) {
//       return Text("Select your time zone");
//     } else {
//       return Text("${item['timezone']} (${item['gmt']})");
//     }
//   }
//
//   // Custom list item display in dropdown
//   Widget _customPopupItemBuilder(
//       BuildContext context, Map<String, String> item, bool isSelected) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             item['timezone']!,
//             style: TextStyle(fontSize: 16),
//           ),
//           Text(
//             item['gmt']!,
//             style: TextStyle(color: Colors.grey, fontSize: 14),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(MaterialApp(home: TimezoneDropdownExample()));
// }



class MySnackBar {
  static hideSnackBar() =>
      ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();

  static customToast({required message, Color? color}) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        elevation: 0,
        content: Container(
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: color ?? Colors.black.withOpacity(0.8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              message,
              style: const TextStyle(
                color: kwhiteColor,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ),
        ),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.transparent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  static customToastWithIcon({required message, required IconData icon}) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        elevation: 0,
        content: Container(
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: kPrimaryColor,
                size: 18,
              ),
              const SizedBox(width: 10),
              Text(
                message,
                style: const TextStyle(
                  color: kPrimaryColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.transparent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  static void show(BuildContext context, String content) {
    final snackBar = SnackBar(
      content: Text(content),
      duration: const Duration(seconds: 2), // Adjust the duration as needed
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  static void warning(BuildContext context, String content) {
    final snackBar = SnackBar(
      backgroundColor: kPrimaryColor,
      content: Text(content),
      duration: const Duration(seconds: 2), // Adjust the duration as needed
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  static void error(BuildContext context, String content) {
    final snackBar = SnackBar(
      backgroundColor:  kredcolour,
      content: Text(content),
      duration: const Duration(seconds: 2), // Adjust the duration as needed
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  static void showWarning({required title, message = ''}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      colorText: Colors.white,
      backgroundColor: const Color.fromARGB(255, 255, 166, 0),
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(20),
      // icon: Icon(
      //   Icons.warning,
      //   color: ColorConst.whiteColor,
      // ),
    );
  }

  static void showError({required title, message = ''}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      colorText: Colors.white,
      backgroundColor: kredcolour,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(5),
    );
  }

  static void showSuccess({required title, message = ''}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      colorText: Colors.white,
      backgroundColor:kgreeenColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(12),
      // icon: const Icon(
      //   Icons.warehouse,
      //   color: ColorConst.whiteColor,
      // ),
    );
  }
}



