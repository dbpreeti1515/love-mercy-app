import 'package:country_list_pick/country_list_pick.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../controllers/profile_creation_screen_controller.dart';

class ProfileCreationScreenView
    extends GetView<ProfileCreationScreenController> {
  ProfileCreationScreenView({super.key});
  final TextEditingController nameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final ProfileCreationScreenController controller = Get.put(ProfileCreationScreenController());

  // Example validation function
  String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name cannot be empty';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters long';
    }
    return null;
  }
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: AppTextRoboto(
          text: 'Profile Creation',
          style: AppTextstyle.whitemid,
        ),
        backgroundColor: kPrimaryColor,
        toolbarHeight: h / 12,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () {
            // Get.back();
          },
          icon: const Icon(Icons.person_outline, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header
              Row(
                crossAxisAlignment: CrossAxisAlignment
                    .start, // Ensure proper alignment to the top
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage(
                        Appimages.useravtar), // Replace with your image asset
                  ),
                  SizedBox(
                    width: w / 20,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextRoboto(
                          text: "Your Profile",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4), // Add space between lines
                        AppTextRoboto(
                          text:
                              "Complete your profile to find the perfect match",
                          style: AppTextstyle.greyysmall,
                          maxLines:
                              2, // Set maximum lines to avoid text clipping
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: h / 40),
              // Basic Information Section
              AppTextRoboto(
                text: "Basic Information",
                style: AppTextstyle.purplelightmid,
              ),
              SizedBox(height: h / 90),
              AppTextRoboto(
                text: "Name",
                style: AppTextstyle.blacklight,
              ),
              CustomTextFormField(
                // labelText: "Name",
                // labelStyle: AppTextstyle.blacklight,
                hintText: "Enter your name",
                controller: nameController,
                validator: nameValidator,
              ),
              SizedBox(height: h / 40),

              // Profile for Radio Options
              AppTextRoboto(
                text: "This profile is for:",
                style: AppTextstyle.blacklight,
              ),
              SizedBox(height: h / 90),

              Obx(() {
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ChoiceChipWidget(
                      label: "Myself",
                      isSelected: controller.selectedLabel.value == "Myself",
                      onSelected: () => controller.selectLabel("Myself"),
                    ),
                    ChoiceChipWidget(
                      label: "My Son",
                      isSelected: controller.selectedLabel.value == "My Son",
                      onSelected: () => controller.selectLabel("My Son"),
                    ),
                    ChoiceChipWidget(
                      label: "My Daughter",
                      isSelected:
                          controller.selectedLabel.value == "My Daughter",
                      onSelected: () => controller.selectLabel("My Daughter"),
                    ),
                    ChoiceChipWidget(
                      label: "My Sister",
                      isSelected: controller.selectedLabel.value == "My Sister",
                      onSelected: () => controller.selectLabel("My Sister"),
                    ),
                    ChoiceChipWidget(
                      label: "My Brother",
                      isSelected:
                          controller.selectedLabel.value == "My Brother",
                      onSelected: () => controller.selectLabel("My Brother"),
                    ),
                    ChoiceChipWidget(
                      label: "My Friend",
                      isSelected: controller.selectedLabel.value == "My Friend",
                      onSelected: () => controller.selectLabel("My Friend"),
                    ),
                    ChoiceChipWidget(
                      label: "My Relative",
                      isSelected:
                          controller.selectedLabel.value == "My Relative",
                      onSelected: () => controller.selectLabel("My Relative"),
                    ),
                  ],
                );
              }),
              SizedBox(height: h / 90),

              // Gender Selection
              AppTextRoboto(
                text: "Gender",
                style: AppTextstyle.blacklight,
              ),
              SizedBox(
                height: h / 80,
              ),

              Obx(() {
                return Row(
                  children: [
                    // Male Option
                    GestureDetector(
                      onTap: () {
                        controller.selectGender('Male');
                      },
                      child: Container(
                        padding: EdgeInsets.only(left:h/90,right: h/90,),
                        height: h / 25,
                        width: w / 3.5,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: controller.selectedGender.value == 'Male'
                                ? Colors.orange
                                : kSecondaryColor, // Change color based on selection
                          ),
                          borderRadius: BorderRadius.circular(15),
                          color: controller.selectedGender.value == 'Male'
                              ? Colors.orange.shade300
                              : Colors.white, // Highlight selected option
                        ),
                        child: Row(mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(Appimages.maleicon,
                                color: controller.selectedGender.value == 'Male'
                                    ? Colors.white
                                    : Colors.orange),
                            SizedBox(width: w/50,),
                            AppTextRoboto(
                              text: "Male",
                              style: controller.selectedGender.value == 'Male'
                                  ? AppTextstyle.whitesmallnormal
                                  : AppTextstyle.blacksmallnormal,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: w / 15),

                    // Female Option
                    GestureDetector(
                      onTap: () {
                        controller.selectGender('Female');
                      },
                      child: Container(
                        padding: EdgeInsets.only(left:h/90,right: h/90,),
                        height: h / 25,
                        width: w / 3.5,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: controller.selectedGender.value == 'Female'
                                ? Colors.orange
                                : kSecondaryColor, // Change color based on selection
                          ),
                          borderRadius: BorderRadius.circular(15),
                          color: controller.selectedGender.value == 'Female'
                              ? Colors.orange.shade300
                              : Colors.white, // Highlight selected option
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              Appimages.femaleicon,
                              color: controller.selectedGender.value == 'Female'
                                  ? Colors.white
                                  : Colors.orange,
                            ),
                            SizedBox(width: w/50,),

                            AppTextRoboto(
                              text: "Female",
                              style: controller.selectedGender.value == 'Female'
                                  ? AppTextstyle.whitesmallnormal
                                  : AppTextstyle.blacksmallnormal,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
              SizedBox(height: h / 90),

              // Date of Birth Input
              AppTextRoboto(
                text: "Date of Birth",
                style: AppTextstyle.blacklight,
              ),

              Obx(() {
                // Update the controller text when the selected date changes
                dobController.text = controller.selectedDate.value;

                return CustomTextFormField(
                  hintText: "  MM/DD/YYYY",
                  SufixIcon: Icons.calendar_today, // Add calendar icon
                  readOnly: true, // Disable manual input
                  onTap: () {
                    print("Opening Date Picker");
                    controller.pickDateOfBirth(context); // Open date picker
                  },
                  controller: dobController,
                );
              }),
              SizedBox(height: h / 150),
              const Text(
                "Age must be 18+",
                style: TextStyle(color: Colors.orange),
              ),
              const SizedBox(height: 20),

              // Personal Details Section
              Text(
                "Personal Details",
                style: AppTextstyle.purplelightmid,

              ),
              SizedBox(height: h / 90),

              // Obx(() {
              //   return CustomDropdownFormField(
              //     labelText: "Marital Status",
              //     labelStyle: AppTextstyle.blacklight,
              //     hintText: "Marital Status",
              //     value: controller.selectedMaritalStatus.value,
              //     items: [
              //       DropdownMenuItem(child: Text("Single"), value: "single"),
              //       DropdownMenuItem(child: Text("Married"), value: "married"),
              //       DropdownMenuItem(child: Text("Divorced"), value: "divorced"),
              //       DropdownMenuItem(child: Text("Separated"), value: "separated"),
              //     ],
              //     onChanged: (String? value) {
              //       controller.selectMaritalStatus(value); // Update selected value
              //     },
              //   );
              // }),
              // Marital Status Dropdown
              AppTextRoboto(
                text: "Marital Status",
                style: AppTextstyle.blacklight,
              ),
              Obx(() {
                return CustomDropdownFormField(
                  // labelText: "Marital Status",
                  hintText: "Select Marital Status",
                  value: controller.maritalStatus.value,
                  items: controller.maritalStatusItems,
                  onChanged: (String? newValue) {
                    controller.maritalStatus.value = newValue;
                    controller.printSelected(newValue); // Print selected value
                  },
                );
              }),
              SizedBox(height: h / 120),

              // Number of Children Dropdown
              AppTextRoboto(
                text: "Children",
                style: AppTextstyle.blacklight,
              ),
              Obx(() {
                return CustomDropdownFormField(
                  // labelText: "Children",
                  hintText: "Number of children",
                  value: controller.numberOfChildren.value,
                  items: controller.numberOfChildrenItems,
                  onChanged: (String? newValue) {
                    controller.numberOfChildren.value = newValue;
                    controller.printSelected(newValue); // Print selected value
                  },
                );
              }),
              SizedBox(height: h / 90),

              // Eye Color Dropdown
              AppTextRoboto(
                text: "Eye Color",
                style: AppTextstyle.blacklight,
              ),
              Obx(() {
                return CustomDropdownFormField(
                  // labelText: "Eye Color",
                  hintText: "Select your eye color",
                  value: controller.eyeColor.value,
                  items: controller.eyeColorItems,
                  onChanged: (String? newValue) {
                    controller.eyeColor.value = newValue;
                    controller.printSelected(newValue); // Print selected value
                  },
                );
              }),
              SizedBox(height: h / 90),

              // Citizenship Dropdown
              // For Country of Residence
              // Add a dropdown arrow icon for the country picker
              // Modify the GestureDetector for Country of Residence
              // For Country of Residence
              AppTextRoboto(
                text: "Country of Residence",
                style: AppTextstyle.blacklight,
              ),
              Obx(() {
                return CustomCountryPickerDropdown(
                  hintText: "Select Country",
                  selectedCountry: controller.countryOfResidence.value,
                  onCountrySelected: (selectedCountry) {
                    controller.countryOfResidence.value = selectedCountry;
                    controller.printSelected("Country of Residence: $selectedCountry");
                  },
                );
              }),
              SizedBox(height: h / 90),

// For Country of Birth
              AppTextRoboto(
                text: "Country of Birth",
                style: AppTextstyle.blacklight,
              ),
              Obx(() {
                return CustomCountryPickerDropdown(
                  hintText: "Select Country",
                  selectedCountry: controller.countryOfBirth.value,
                  onCountrySelected: (selectedCountry) {
                    controller.countryOfBirth.value = selectedCountry;
                    controller.printSelected("Country of Birth: $selectedCountry");
                  },
                );
              }),
              SizedBox(height: h / 90),

// For Citizenship
              AppTextRoboto(
                text: "Citizenship",
                style: AppTextstyle.blacklight,
              ),
              Obx(() {
                return CustomCountryPickerDropdown(
                  hintText: "Select Citizenship",
                  selectedCountry: controller.citizenship.value,
                  onCountrySelected: (selectedCountry) {
                    controller.citizenship.value = selectedCountry;
                    controller.printSelected("Citizenship: $selectedCountry");
                  },
                );
              }),
              SizedBox(height: h / 90),


              AppTextRoboto(
                text: "Background Information",
                style: AppTextstyle.purplelightmid,

              ),
              SizedBox(height: h / 90),

              AppTextRoboto(
                text: "Education",
                style: AppTextstyle.blacklight,
              ),
              Obx(() {
                return CustomDropdownFormField(
                  hintText: "Select your highest education qualification",
                  value: controller.education.value,
                  items: controller.educationItems,
                  onChanged: (String? newValue) {
                    controller.education.value = newValue;
                    controller.printSelected(
                      "Education $newValue",
                    ); // Print selected value
                  },
                );
              }),
              SizedBox(height: h / 90),

              // Occupation TextFormField
              AppTextRoboto(
                text: "Occupation",
                style: AppTextstyle.blacklight,
              ),
              TextFormField(
                controller: controller.occupation,
                decoration: InputDecoration(
                  hintText: "Enter your occupation",
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),
                ),
              ),
              SizedBox(height: h / 90),

              // Religious Observance Dropdown
              AppTextRoboto(
                text: "Religious Observance Level",
                style: AppTextstyle.blacklight,
              ),
              Obx(() {
                return CustomDropdownFormField(
                  // labelText: "Religious Observance Level",
                  hintText: "Select your religious observance level",
                  value: controller.religiousObservance.value,
                  items: controller.religiousObservanceItems,
                  onChanged: (String? newValue) {
                    controller.religiousObservance.value = newValue;
                    controller.printSelected(
                      "Religious Observance $newValue",
                    ); // Print selected value
                  },
                );
              }),
              SizedBox(height: h / 40),

              AppTextRoboto(
                text: "Do you pray 5 daily prayers?",
                style: AppTextstyle.blacklight,
              ),
              SizedBox(height: h / 90),

              SizedBox(height: h / 90),



              Obx(() {
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ChoiceChipWidget(
                      label: "Yes",
                      isSelected: controller.ReligiousselectedLabel.value == "Yes",
                      onSelected: () => controller.religiousselectLabel("Yes"),
                    ),
                    ChoiceChipWidget(
                      label: "Working on it",
                      isSelected: controller.ReligiousselectedLabel.value == "Working on it",
                      onSelected: () => controller.religiousselectLabel("Working on it"),
                    ),
                  ],
                );
              }),

              SizedBox(height: h / 30),
              AppTextRoboto(
                text: "Physical Attributes",
                style: AppTextstyle.purplelightmid,

              ),
              SizedBox(height: h / 90),

              // Height Unit Dropdown
              AppTextRoboto(
                text: "Height",
                style: AppTextstyle.blacklight,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Input field for height
                  Expanded(
                    flex: 2, // This controls the width ratio
                    child: CustomTextFormField(hintText: "Enter Height",
                      keyboardType: TextInputType.number,
                      controller: controller.height, // Your height input controller

                    ),
                  ),
                  // SizedBox(width: 16), // Add some spacing between the input and the dropdown
                  // Dropdown for height unit
                  Expanded(
                    flex: 1, // This controls the width ratio
                    child: Obx(() {
                      return CustomDropdownFormField(
                        hintText: "Feet",
                        value: controller.heightUnit.value,
                        items: controller.heightUnitItems,
                        onChanged: (String? newValue) {
                          controller.heightUnit.value = newValue;
                          controller.printSelected(
                            "Height Unit $newValue",
                          );
                        },
                      );
                    }),
                  ),
                ],
              ),
              // Obx(() {
              //   return CustomDropdownFormField(
              //
              //     // labelText: "Height Unit",
              //     hintText: "Feet",
              //     value: controller.heightUnit.value,
              //     items: controller.heightUnitItems,
              //     onChanged: (String? newValue) {
              //       controller.heightUnit.value = newValue;
              //       controller.printSelected(
              //         "Height Unit $newValue",
              //       ); // Print selected value
              //     },
              //   );
              // }),
              SizedBox(height: h / 90),

              // Weight Unit Dropdown
              AppTextRoboto(
                text: "Weight",
                style: AppTextstyle.blacklight,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Input field for height
                  Expanded(
                    flex: 2, // This controls the width ratio
                    child: CustomTextFormField(hintText: "Enter weight",
                      keyboardType: TextInputType.number,
                      controller: controller.weight, // Your weight input controller

                    ),
                  ),
                  // SizedBox(width: 16), // Add some spacing between the input and the dropdown
                  // Dropdown for height unit
                  Expanded(
                    flex: 1, // This controls the width ratio
                    child: Obx(() {
                      return CustomDropdownFormField(
                        hintText: "Kgs",
                        value: controller.weightUnit.value,
                        items: controller.weightUnitItems,
                        onChanged: (String? newValue) {
                          controller.weightUnit.value = newValue;
                          controller.printSelected(
                              "Weight Unit $newValue");
                        },
                      );
                    }),
                  ),
                ],
              ),
              SizedBox(height: h / 90),

              // Body Type Dropdown
              AppTextRoboto(
                text: "Body Type",
                style: AppTextstyle.blacklight,
              ),              Obx(() {
                return CustomDropdownFormField(
                  // labelText: "Body Type",
                  hintText: "Select your body type",
                  value: controller.bodyType.value,
                  items: controller.bodyTypeItems,
                  onChanged: (String? newValue) {
                    controller.bodyType.value = newValue;
                    controller.printSelected(
                      "Body Type $newValue",
                    ); // Print selected value
                  },
                );
              }),

              SizedBox(height: h / 40),
              Row(
                children: [
                  AppTextRoboto(text: "Smoking Status :", style: AppTextstyle.blacklight),
                  SizedBox(width: w/20,),
                  Obx(() {
                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        ChoiceChipWidget(
                          label: "Yes",
                          isSelected: controller.Smokingselected.value == "Yes",
                          onSelected: () => controller.smokingstatus("Yes"),
                        ),
                        ChoiceChipWidget(
                          label: "No",
                          isSelected: controller.Smokingselected.value == "No",
                          onSelected: () => controller.smokingstatus("No"),
                        ),
                      ],
                    );
                  }),


                ],
              ),
              AppTextRoboto(
                text: "Personal Interests",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple, // Add your color
                  decoration: TextDecoration.underline,
                ),
              ),
              SizedBox(height: h / 90),
              AppTextRoboto(
                text: "Hobbies",
                style: AppTextstyle.blacklight,
              ),
              CustomTextFormField(
                // labelText: "Name",
                // labelStyle: AppTextstyle.blacklight,
                hintText: "Enter your hobbies",
                controller:controller.hobbies,
                validator: nameValidator,
              ),

              SizedBox(height: 20),

              // Personal Summary Section
              AppTextRoboto(
                text: "Personnel Summary",
                style: AppTextstyle.blacklight,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: controller.personalSummary,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: "Introduce yourself briefly",

                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: kSecondaryColor),

                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),


                ),
              ),
              // CustomTextFormField(
              //   hintText: "Introduce yourself briefly",
              //   controller: controller.personalSummary,
              //   readOnly: false,
              // ),
              SizedBox(height: 20),

              // Partner Preferences Section
              AppTextRoboto(
                text: "Partner Preferences",
                style: AppTextstyle.purplelightmid,

              ),
              SizedBox(height: 10),
              AppTextRoboto(
                text: "Preferences in a  Partner",
                style: AppTextstyle.blacklight,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: controller.partnerPreferences,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: "Describe your ideal partner",

                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: kSecondaryColor),

                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),


                ),
              ),



              // Terms & Conditions Checkboxes
              Obx(() {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: controller.isTermsAccepted.value,
                          onChanged: (value) {
                            controller.isTermsAccepted.value = value!;
                          },
                          activeColor: Colors.purple,
                        ),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              text: "I agree to the ",
                              style: TextStyle(color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Terms & Conditions",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(text: " and "),
                                TextSpan(
                                  text: "Privacy Policy",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Checkbox(
                          value: controller.isWaliAgreementChecked.value,
                          onChanged: (value) {
                            controller.isWaliAgreementChecked.value = value!;
                          },
                          activeColor: Colors.purple,
                        ),
                        Expanded(
                          child: Text(
                            "If I am a female, I agree to have or will request a Wali during any video call.",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }),

              SizedBox(height: 20),

              // Submit Button
              Center(
                child: AppButtonlarge(text: "Submit", onPress: (){
                  controller.handleSubmit();
                  Get.toNamed("/verify-youridentity-screen");
                }),
              ),
              // Center(
              //   child: ElevatedButton(
              //     onPressed: () => controller.handleSubmit(),
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: Colors.purple, // Background color
              //       padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 60.0),
              //     ),
              //     child: Text("Submit", style: TextStyle(fontSize: 16)),
              //   ),
              // ),


              SizedBox(height: h / 40),

              // Add more form fields and sections as per your design requirements
            ],
          ),
        ),
      ),
    );
  }
}
