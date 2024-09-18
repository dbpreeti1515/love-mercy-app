import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'matchPreffrence.dart';

class MatchPreferencesScreen extends StatelessWidget {
  MatchPreferencesScreen({Key? key}) : super(key: key);
  final controller = Get.put(MatchPreferencesController());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          'Partner Preferences',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: Colors.white),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.08),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Text(
                'Personalize your search',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: height * 0.02),
              _buildRangeSlider(
                'Age',
                controller.minAgeRange.value,
                controller.maxAgeRange.value,
                    (min, max) {
                  controller.updateAgeRange(min, max);
                },
                'Min ${controller.minAgeRange.value} yrs',
                'Max ${controller.maxAgeRange.value} yrs',
              ),
              SizedBox(height: height * 0.02),
              _buildRangeSlider(
                'Height',
                controller.minHeightRange.value,
                controller.maxHeightRange.value,
                    (min, max) {
                  controller.updateHeightRange(min, max);
                },
                'Min ${controller.minHeightRange.value}',
                'Max ${controller.maxHeightRange.value}',
              ),
              SizedBox(height: height * 0.02),
              _buildDropdown(
                'Marital Status',
                ['Single', 'Married', 'Divorced'],
                controller.maritalStatus.value.isEmpty ? null : controller.maritalStatus.value,
                    (String value) {
                  controller.maritalStatus.value = value;
                },
              ),
              SizedBox(height: height * 0.02),
              _buildDropdown(
                'Have Children',
                ['No', 'Yes'],
                controller.haveChildren.value.isEmpty ? null : controller.haveChildren.value,
                    (String value) {
                  controller.haveChildren.value = value;
                },
              ),
              SizedBox(height: height * 0.02),
              _buildDropdown(
                'Country of residence',
                ['USA', 'Canada', 'UK', 'Other'],
                controller.country.value.isEmpty ? null : controller.country.value,
                    (String value) {
                  controller.country.value = value;
                },
              ),
              SizedBox(height: height * 0.02),
              _buildDropdown(
                'Education',
                ['High School', 'Bachelor\'s', 'Master\'s', 'PhD'],
                controller.education.value.isEmpty ? null : controller.education.value,
                    (String value) {
                  controller.education.value = value;
                },
              ),
              SizedBox(height: height * 0.02),
              _buildTextField(
                'Occupation',
                controller.occupation,
              ),
              SizedBox(height: height * 0.02),
              _buildCheckboxes(
                'Body Type',
                ['Petite', 'Slim to thin', 'Thin to medium', 'Medium to curvy', 'Curvy plus'],
                controller.selectedBodyTypes,
              ),
              SizedBox(height: height * 0.02),
              _buildCheckboxes(
                'Eye Color',
                ['Hazel', 'Brown', 'Green', 'Blue'],
                controller.selectedEyeColors,
              ),
              SizedBox(height: height * 0.03),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      controller.savePreferences();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: EdgeInsets.symmetric(horizontal: width * 0.3, vertical: height * 0.015),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text('Update Preferences'),
                ),
              ),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRangeSlider(String label, double minValue, double maxValue, void Function(double, double) onChanged, String minLabel, String maxLabel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: Colors.purple)),
        SizedBox(height: 10),
        RangeSlider(
          values: RangeValues(minValue, maxValue),
          min: 0,
          max: 100,
          labels: RangeLabels(minLabel, maxLabel),
          activeColor: Colors.orange,
          inactiveColor: Colors.grey[300],
          onChanged: (RangeValues values) {
            onChanged(values.start, values.end);
          },
        ),
      ],
    );
  }

  Widget _buildDropdown(String label, List<String> items, String? selectedValue, Function(String) onSelected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: Colors.purple)),
        SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: selectedValue,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderSide: BorderSide(color: Colors.orange)),
          ),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: (String? newValue) {
            onSelected(newValue!);
          },
        ),
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: Colors.purple)),
        SizedBox(height: 10),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Enter your $label',
            border: OutlineInputBorder(borderSide: BorderSide(color: Colors.orange)),
          ),
        ),
      ],
    );
  }

  Widget _buildCheckboxes(String label, List<String> items, RxList<String> selectedItems) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: Colors.purple)),
        SizedBox(height: 10),
        Wrap(
          children: items.map((String item) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Obx(() {
                  return Checkbox(
                    value: selectedItems.contains(item),
                    onChanged: (bool? isSelected) {
                      if (isSelected == true) {
                        selectedItems.add(item);
                      } else {
                        selectedItems.remove(item);
                      }
                    },
                    activeColor: Colors.orange,
                  );
                }),
                Text(item),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}
