import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/navbar.dart';

import 'app/utils/AppWidgets.dart';
import 'app/utils/appColour.dart';
import 'matchPreffrence.dart';


class MatchPreferencesScreen extends StatefulWidget {
  @override
  State<MatchPreferencesScreen> createState() => _MatchPreferencesScreenState();
}

class _MatchPreferencesScreenState extends State<MatchPreferencesScreen> {
  final controller = Get.put(MatchPreferencesController());
  String searchQuery = '';  // Declare the search query variable

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        automaticallyImplyLeading: false, // This disables the default back button behavior
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
              padding: EdgeInsets.zero, // Removes internal padding around the icon
              constraints: BoxConstraints(), // Removes additional constraints on the button size
            ),
            Expanded(
              child: DynamicSearchBar(
                hintOptions: ['Last Name', 'First Name', 'Profession', 'ProfileId'],
                onChanged: (value) {
                  // Store the search query in the variable
                  setState(() {
                    searchQuery = value;
                  });
                  print("Search input: $value");
                },
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personalize your search',
              style:AppTextstyle.black17normal,
            ),
            SizedBox(height: height * 0.02),

            // Age Range Slider
            Text('Age', style: AppTextstyle.blacksmall),
            SizedBox(height: height / 90),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Min ${controller.minAgeRange.value.round()} yrs'),
                Text('Max ${controller.maxAgeRange.value.round()} yrs'),
              ],
            )),
            Obx(() => SliderTheme(
              data: SliderTheme.of(context).copyWith(
                thumbShape: RoundSliderThumbShape(enabledThumbRadius: 0.0), // Hide the thumb
                overlayShape: RoundSliderOverlayShape(overlayRadius: 0.0), // Hide the overlay
              ),
              child: RangeSlider(
                values: RangeValues(controller.minAgeRange.value, controller.maxAgeRange.value),
                min: 18,
                max: 60,
                // divisions: ,
                labels: RangeLabels(
                  'Min ${controller.minAgeRange.value.round()} yrs',
                  'Max ${controller.maxAgeRange.value.round()} yrs',
                ),
                onChanged: (values) {
                  controller.updateAgeRange(values.start, values.end);
                },
                activeColor: kbuttionColour,
                inactiveColor: Colors.grey[300],
              ),
            ),

            ),
            SizedBox(height: height * 0.02),

            // Height Range Slider
            Text('Height', style: AppTextstyle.blacksmall),
            SizedBox(height: height / 90),

        Obx(() =>    Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Min ${controller.minHeightRange.value.toStringAsFixed(1)}"'),
                Text('Max ${controller.maxHeightRange.value.toStringAsFixed(1)}"'),
              ],
            ),),
            Obx(
                  () => RangeSlider(
                values: RangeValues(controller.minHeightRange.value, controller.maxHeightRange.value),
                min: 1.0,
                max: 6.5,
                // divisions: 25,
                labels: RangeLabels(
                  'Min ${controller.minHeightRange.value.toStringAsFixed(1)}"',
                  'Max ${controller.maxHeightRange.value.toStringAsFixed(1)}"',
                ),
                onChanged: (values) {
                  controller.updateHeightRange(values.start, values.end);
                },
                activeColor:  kbuttionColour,
                inactiveColor: Colors.grey[300],
              ),
            ),

            SizedBox(height: height * 0.02),

            // Marital Status Dropdown
            CustomMultiSelectDropdown(
              label: 'Marital Status',
              items: ['Single', 'Married', 'Divorced', 'Separated', 'Widow'],
              selectedValues: controller.selectedMaritalStatus, // This is an RxList<String>
            ),

            SizedBox(height: height * 0.02),

            // Country Dropdown
            AppTextRoboto(
              text: "Country of Residence",
              style: AppTextstyle.blacksmall,
            ),
            Obx(() {
              return CustomCountryPickerDropdown(
                hintText: "Select Country",
                selectedCountry: controller.countryOfResidence.value,
                onCountrySelected: (selectedCountry) {
                  controller.countryOfResidence.value = selectedCountry;
                  // controller.printSelected("Country of Residence: $selectedCountry");
                },
              );
            }),
            SizedBox(height: height * 0.02),

            // Education Dropdown
            CustomMultiSelectDropdown(
              label: 'Education',
              items: ['High School', 'Bachelor\'s', 'Master\'s', 'PHD',],
              selectedValues: controller.selectedEducationStatus, // This is an RxList<String>
            ),
            // _buildDropdown(
            //   'Education',
            //   ['High School', 'Bachelor\'s', 'Master\'s', 'PhD'],
            //   controller.education,
            // ),
            SizedBox(height: height * 0.02),

            // Body Type Checkboxes
            Text('Body Type', style:  AppTextstyle.blacksmall),
            Wrap(
              children: [
                _buildCheckbox('Petite', controller.selectedBodyTypes),
                _buildCheckbox('Slim to thin', controller.selectedBodyTypes),
                _buildCheckbox('Thin to medium', controller.selectedBodyTypes),
                _buildCheckbox('Medium to curvy', controller.selectedBodyTypes),
                _buildCheckbox('Curvy plus', controller.selectedBodyTypes),
              ],
            ),
            SizedBox(height: height * 0.03),

            // Search Button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Map<String, dynamic> partnerPreferences = {
                    "minAge": controller.minAgeRange.value,
                    "maxAge": controller.maxAgeRange.value,
                    "minHeight": controller.minHeightRange.value,
                    "maxHeight": controller.maxHeightRange.value,
                    "selectedMaritalStatus": controller.selectedMaritalStatus,
                    "selectedEducationStatus": controller.selectedEducationStatus,
                    "countryOfResidence": controller.countryOfResidence.value,
                    // "occupation": controller.occupation.text,
                    "selectedBodyTypes": controller.selectedBodyTypes,
                    "searchQuery": searchQuery,  // Add the search query to the partner preferences

                    // "selectedEyesColor": controller.selectedEyesColor,
                  };
                  // Navigator.of(context).push(MaterialPageRoute(
                  //   builder: (_) => CustomNavigationBar(initialIndex: 1,),
                  // ));
                  Get.to(CustomNavigationBar(initialIndex: 1,),arguments: partnerPreferences);


                  // Perform search or save action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  padding: EdgeInsets.symmetric(horizontal: width * 0.3, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Search', style: TextStyle(fontSize: 18,color: Colors.white)),
              ),
            ),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  controller.clearPreferences();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: width * 0.2, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Reset', style: TextStyle(fontSize: 18, color: kPrimaryColor)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Multi-Select Dialog
  Widget _buildDropdown(String label, List<String> items, RxString selectedValue) {
    return Obx(
          () => DropdownButtonFormField<String>(
        value: selectedValue.value.isEmpty ? null : selectedValue.value,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderSide: BorderSide(color: Colors.orange)),
        ),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: (String? newValue) {
          selectedValue.value = newValue!;
        },
      ),
    );
  }

  Widget _buildCheckbox(String label, RxList<String> selectedItems) {
    return Obx(
          () => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: selectedItems.contains(label),
            onChanged: (bool? isSelected) {
              if (isSelected == true) {
                selectedItems.add(label);
              } else {
                selectedItems.remove(label);
              }
            },
            activeColor: Colors.orange,
            side: BorderSide(
              color: kbuttionColour
            ),
          ),
          Text(label),
        ],
      ),
    );
  }
}