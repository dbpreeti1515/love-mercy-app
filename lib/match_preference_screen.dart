import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';

import 'app/utils/AppWidgets.dart';
import 'matchPreffrence.dart';


class MatchPreferencesScreen extends StatelessWidget {
  final controller = Get.put(MatchPreferencesController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),
        title: DynamicSearchBar(
          hintOptions: ['Last Name', 'First Name', 'Country', 'Occupation'],
          onChanged: (value) {
            // Handle search input
            print("Search input: $value");
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personalize your search',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: height * 0.02),

            // Age Range Slider
            Text('Age', style: TextStyle(color: Colors.purple)),
            Obx(
                  () => RangeSlider(
                values: RangeValues(controller.minAgeRange.value, controller.maxAgeRange.value),
                min: 18,
                max: 60,
                divisions: 42,
                labels: RangeLabels(
                  'Min ${controller.minAgeRange.value.round()} yrs',
                  'Max ${controller.maxAgeRange.value.round()} yrs',
                ),
                onChanged: (values) {
                  controller.updateAgeRange(values.start, values.end);
                },
                activeColor: Colors.orange,
                inactiveColor: Colors.grey[300],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Min ${controller.minAgeRange.value.round()} yrs'),
                Text('Max ${controller.maxAgeRange.value.round()} yrs'),
              ],
            ),
            SizedBox(height: height * 0.02),

            // Height Range Slider
            Text('Height', style: TextStyle(color: Colors.purple)),
            Obx(
                  () => RangeSlider(
                values: RangeValues(controller.minHeightRange.value, controller.maxHeightRange.value),
                min: 4.0,
                max: 6.5,
                divisions: 25,
                labels: RangeLabels(
                  'Min ${controller.minHeightRange.value.toStringAsFixed(1)}"',
                  'Max ${controller.maxHeightRange.value.toStringAsFixed(1)}"',
                ),
                onChanged: (values) {
                  controller.updateHeightRange(values.start, values.end);
                },
                activeColor: Colors.orange,
                inactiveColor: Colors.grey[300],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Min ${controller.minHeightRange.value.toStringAsFixed(1)}"'),
                Text('Max ${controller.maxHeightRange.value.toStringAsFixed(1)}"'),
              ],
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
            _buildDropdown(
              'Country of residence',
              ['USA', 'Canada', 'UK', 'Pakistan'],
              controller.country,
            ),
            SizedBox(height: height * 0.02),

            // Education Dropdown
            _buildDropdown(
              'Education',
              ['High School', 'Bachelor\'s', 'Master\'s', 'PhD'],
              controller.education,
            ),
            SizedBox(height: height * 0.02),

            // Body Type Checkboxes
            Text('Body Type', style: TextStyle(color: Colors.purple)),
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
          ),
          Text(label),
        ],
      ),
    );
  }
}