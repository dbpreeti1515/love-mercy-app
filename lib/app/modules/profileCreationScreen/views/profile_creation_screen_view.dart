import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:timezone_dropdown/timezone_dropdown.dart';
import '../../../Policies/LicenseAgreement/views/license_agreement_view.dart';
import '../../Termsandconditions/views/termsandconditions_view.dart';
import '../controllers/profile_creation_screen_controller.dart';
import 'avtarSelection.dart';

class ProfileCreationScreenView extends GetView<ProfileCreationScreenController> {
  ProfileCreationScreenView({super.key});
  final TextEditingController dobController = TextEditingController();
  final ProfileCreationScreenController controller = Get.put(ProfileCreationScreenController());
  // Add static hobbies list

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
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Container(
            color: Colors.black.withOpacity(0.5), // Dark background with opacity
            child: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
                strokeWidth: 6,
              ),
            ),
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() {
                      String avatarUrl = controller.userAvtarUrl.value ?? "";
                      return CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey[300], // Background color in case of no image
                        backgroundImage: avatarUrl.isNotEmpty
                            ? NetworkImage(avatarUrl) // Show fetched avatar from Firestore
                            : AssetImage(Appimages.useravtar) as ImageProvider, // Default avatar
                        onBackgroundImageError: (exception, stackTrace) {
                          print("Error loading avatar: $exception");
                        },
                      );
                    }),

                    SizedBox(width: w / 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextRoboto(
                            text: "Your Profile",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          AppTextRoboto(
                            text: "Complete your profile to find the perfect match",
                            style: AppTextstyle.greyysmall,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: h / 40),
                AppTextRoboto(
                  text: "Basic Information",
                  style: AppTextstyle.purplelightmid,
                ),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "This profile is for:",
                  style: AppTextstyle.blacklight,
                ),
                SizedBox(height: h / 90),
                Obx(() {
                  return Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: ["Myself", "My Son", "My Daughter", "My Sister", "My Brother", "My Friend", "My Relative"]
                        .map((label) => ChoiceChipWidget(
                      label: label,
                      isSelected: controller.selectedLabel.value == label,
                      onSelected: () => controller.selectLabel(label),
                    ))
                        .toList(),
                  );
                }),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Name",
                  style: AppTextstyle.blacklight,
                ),
                TextFormField(
                  controller: controller.name,
                  decoration: InputDecoration(
                    hintText: "Name",
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: kSecondaryColor),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: kSecondaryColor),
                    ),
                  ),
                ),
                SizedBox(height: h/90,),

                AppTextRoboto(
                  text: "Gender",
                  style: AppTextstyle.blacklight,
                ),
                SizedBox(height: h / 80),
                Obx(() {
                  return Row(
                    children: ["Male", "Female"]
                        .map((gender) => GestureDetector(
                      onTap: () => controller.selectGender(gender),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: h / 90),
                            height: h / 25,
                            width: w / 3.5,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: controller.selectedGender.value == gender ? Colors.orange : kSecondaryColor,
                              ),
                              borderRadius: BorderRadius.circular(15),
                              color: controller.selectedGender.value == gender ? Colors.orange.shade300 : Colors.white,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  gender == "Male" ? Appimages.maleicon : Appimages.femaleicon,
                                  color: controller.selectedGender.value == gender ? Colors.white : Colors.orange,
                                ),
                                SizedBox(width: w / 50),
                                AppTextRoboto(
                                  text: gender,
                                  style: controller.selectedGender.value == gender
                                      ? AppTextstyle.whitesmallnormal
                                      : AppTextstyle.blacksmallnormal,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10,),

                        ],
                      ),
                    ))
                        .toList(),
                  );
                }),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Date of Birth",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  dobController.text = controller.selectedDate.value;
                  return CustomTextFormField(
                    hintText: "  MM/DD/YYYY",
                    SufixIcon: Icons.calendar_today,
                    readOnly: true,
                    onTap: () => controller.pickDateOfBirth(context),
                    controller: dobController,
                  );
                }),
                const Text(
                  "Age must be 18+",
                  style: TextStyle(color: Colors.orange),
                ),
                const SizedBox(height: 20),
                AppTextRoboto(
                  text: "Personal Details",
                  style: AppTextstyle.purplelightmid,
                ),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Marital Status",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomDropdownFormField(
                    hintText: "Select Marital Status",
                    value: (controller.maritalStatus.value?.isEmpty ?? true) ? null : controller.maritalStatus.value,
                    items: controller.maritalStatusItems,
                    onChanged: (String? newValue) {
                      controller.maritalStatus.value = newValue ?? ''; // Handle null safely
                    },
                  );
                }),

                SizedBox(height: h / 120),
                AppTextRoboto(
                  text: "Ethnicity",
                  style: AppTextstyle.blacklight,
                ),
                TextFormField(
                  controller: controller.ethnicity,
                  decoration: InputDecoration(
                    hintText: "Enter your Ethnicity",
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: kSecondaryColor),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: kSecondaryColor),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.02),

                AppTextRoboto(
                  text: "Children",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomDropdownFormField(
                    hintText: "Number of children",
                    value: (controller.numberOfChildren.value?.isEmpty?? true) ? null : controller.numberOfChildren.value,
                    items: controller.numberOfChildrenItems,
                    onChanged: (String? newValue) {
                      controller.numberOfChildren.value = newValue ?? "";
                    },
                    // enabled: controller.maritalStatus.value != "Single", // Disable if marital status is "Single"
                  );
                }),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Eye Color",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomDropdownFormField(
                    hintText: "Select your eye color",
                    value: (controller.eyeColor.value?.isEmpty?? true) ? null : controller.eyeColor.value,
                    items: controller.eyeColorItems,
                    onChanged: (String? newValue) {
                      controller.eyeColor.value = newValue ??"";
                    },
                  );
                }),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Country of Residence",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomCountryPickerDropdown(
                    hintText: "Select Country",
                    selectedCountry: controller.countryOfResidence.value,
                    onCountrySelected: (selectedCountry) {
                      controller.selectCountryOfResidence(selectedCountry);
                    },
                  );
                }),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Country of Birth",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomCountryPickerDropdown(
                    hintText: "Select Country",
                    selectedCountry: controller.countryOfBirth.value,
                    onCountrySelected: (selectedCountry) {
                      controller.selectCountryOfBirth(selectedCountry);
                    },
                  );
                }),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Citizenship",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomCountryPickerDropdown(
                    hintText: "Select Citizenship",
                    selectedCountry: controller.citizenship.value,
                    onCountrySelected: (selectedCountry) {
                      controller.selectCitizenship(selectedCountry);
                    },
                  );
                }),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Background Information",
                  style: AppTextstyle.purplelightmid,
                ),
                SizedBox(height: h * 0.02),
                AppTextRoboto(
                  text: "Education",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomDropdownFormField(
                    hintText: "Qualification",
                    value: (controller.education.value?.isEmpty?? true) ? null : controller.education.value,
                    items: controller.educationItems,
                    onChanged: (String? newValue) {
                      controller.education.value = newValue??"";
                    },
                  );
                }),
                SizedBox(height: h * 0.02),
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
                SizedBox(height: h * 0.02),
                AppTextRoboto(
                  text: "Religious Observance Level",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomDropdownFormField(
                    hintText: "Select your religious observance level",
                    value: (controller.religiousObservance.value?.isEmpty?? true) ? null : controller.religiousObservance.value,
                    items: controller.religiousObservanceItems,
                    onChanged: (String? newValue) {
                      controller.religiousObservance.value = newValue??"";
                    },
                  );
                }),
              if (controller.selectedGender.value == "Female") ...[
                SizedBox(height: h * 0.02),
                AppTextRoboto(
                  text: "Select your Timezone",
                  style: AppTextstyle.blacklight,
                ),
                // SizedBox(height: h / 90),
                _buildTimezoneDropdown(),
              ],
                SizedBox(height: h / 30),
                AppTextRoboto(
                  text: "Do you pray 5 daily prayers?",
                  style: AppTextstyle.blacklight,
                ),
                SizedBox(height: h / 90),

                Obx(() {
                  return Wrap(
                    spacing: 10,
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
                // Hijab question only for females
                if (controller.selectedGender.value == "Female") ...[
                  SizedBox(height: h / 80),
                  AppTextRoboto(
                    text: "Do you wear hijab?",
                    style: AppTextstyle.blacklight,
                  ),
                  SizedBox(height: h / 90),
                  Wrap(
                    spacing: 10,
                    children: [
                      ChoiceChipWidget(
                        label: "Yes",
                        isSelected: controller.hijabStatus.value == "Yes",
                        onSelected: () => controller.selectHijabStatus("Yes"),
                      ),
                      ChoiceChipWidget(
                        label: "Working on it",
                        isSelected: controller.hijabStatus.value == "Working on it",
                        onSelected: () => controller.selectHijabStatus("Working on it"),
                      ),
                    ],
                  ),
                ],



                SizedBox(height: h / 40),
                AppTextRoboto(
                  text: "Physical Attributes",
                  style: AppTextstyle.purplelightmid,
                ),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Height",
                  style: AppTextstyle.blacklight,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Feet Input
                    Expanded(
                      flex: 2,
                      child: Obx(() {
                        return CustomDropdownFormField(
                          hintText: "Feet",
                          value: controller.selectedFeet.value,
                          items: controller.feetItems,
                          onChanged: (String? newValue) {
                            controller.selectedFeet.value = newValue!;
                          },
                        );
                      }),
                    ),
                    const SizedBox(width: 10), // Space between feet & inches dropdown
                    // Inches Input
                    Expanded(
                      flex: 2,
                      child: Obx(() {
                        return CustomDropdownFormField(
                          hintText: "Inches",
                          value: controller.selectedInches.value,
                          items: controller.inchesItems,
                          onChanged: (String? newValue) {
                            controller.selectedInches.value = newValue!;
                          },
                        );
                      }),
                    ),
                  ],
                ),

                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Body Type",
                  style: AppTextstyle.blacklight,
                ),
                Obx(() {
                  return CustomDropdownFormField(
                    hintText: "Slim",
                    value: (controller.bodyType.value?.isEmpty?? true) ? null : controller.bodyType.value,
                    items: controller.bodyTypeItems,
                    onChanged: (String? newValue) {
                      controller.bodyType.value = newValue??"";
                    },
                  );
                }),
                SizedBox(height: h / 40),
                Row(
                  children: [
                    AppTextRoboto(text: "Smoking Status :", style: AppTextstyle.blacklight),
                    SizedBox(width: w / 20),
                    Obx(() {
                      return Wrap(
                        spacing: 10,
                        children: [
                          ChoiceChipWidget(
                            label: "Yes",
                            isSelected: controller.smokingselected.value == "Yes",
                            onSelected: () => controller.smokingstatus("Yes"),
                          ),
                          ChoiceChipWidget(
                            label: "No",
                            isSelected: controller.smokingselected.value == "No",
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
                    color: Colors.purple,
                    decoration: TextDecoration.underline,
                  ),
                ),
                SizedBox(height: h / 90),
                AppTextRoboto(
                  text: "Hobbies",
                  style: AppTextstyle.blacklight,
                ),
                _buildInviteeField(context,h,),
                SizedBox(height: 20),
                AppTextRoboto(
                  text: "Personal Summary",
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
                  ),
                ),
                SizedBox(height: 20),
                AppTextRoboto(
                  text: "Partner Preferences",
                  style: AppTextstyle.purplelightmid,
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
                  ),
                ),
                Obx(() {
                  return Column(
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: controller.isTermsAccepted.value,
                            onChanged: (value) => controller.isTermsAccepted.value = value!,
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
                                    style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // Navigate to the Privacy Policy page
                                        // Get.toNamed('/privacy-policy');
                                        Get.to(TermsandconditionsView());
                                      },
                                  ),
                                  TextSpan(text: " and "),
                                  TextSpan(
                                    text: "Privacy Policy",
                                    style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // Navigate to the Privacy Policy page
                                        // Get.toNamed('/privacy-policy');
                                        Get.to(LicenseAgreementView());
                                      },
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
                            onChanged: (value) => controller.isWaliAgreementChecked.value = value!,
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
                Center(
                  child: AppButtonlarge(
                    text: "Submit",style: AppTextstyle.whitemid,
                    onPress: () {
                      controller.handleSubmit();
                    },
                  ),
                ),
                SizedBox(height: h / 90),

                // Center(
                //   child: AppButtonlarge(
                //     text: "Verify ID",style: AppTextstyle.whitemid,
                //     onPress: () {
                //       Get.to(Avtarselection(userGender: "female",));
                //
                //       // Get.toNamed("/verify-youridentity-screen");
                //     },
                //   ),
                // ),
                SizedBox(height: h / 40),
              ],
            ),
          ),
        );
      }),
    );
  }
  Widget _buildInviteeField(BuildContext context, double h) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: CustomTextFormField(
                controller: controller.hobbies,
                hintText: "hobbies",

                onChanged: (text) => controller.filterHobbies(text),

              ),
            ),
          ],
        ),
        SizedBox(height: h / 80),
        Obx(
              () => Wrap(
            alignment: WrapAlignment.start,
            spacing: 5.0,
            runSpacing: 5.0,
            children: controller.selectedHobbies
                .map(
                  (hobby) => Container(
                    height: h/20,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Color(0xFFFFB07C)
    ,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (controller.allHobbies[hobby] != null)
                      Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: Image.asset(
                          controller.allHobbies[hobby]!,
                          height: 16,
                          width: 16,
                        ),
                      ),
                    // Icon(controller.allHobbies[hobby], size: 16,color: Colors.white,),
                    SizedBox(width: 5),
                    Text(hobby, style: TextStyle(fontSize: 12,color: Colors.white)),
                    SizedBox(width: 5),

                    Container(
                      width: 16, // Adjust the size of the circle as needed
                      height: 16,
                      decoration: BoxDecoration(
                        // color: Colors.white, // Background color for the circle
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white,width: 1.5), // Border color to match the background
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero, // Remove padding for a smaller button
                        icon: Icon(
                          Icons.close,
                          color: Colors.white, // Icon color to match
                          size: 12, // Adjust icon size to fit within the circle
                        ),
                        onPressed: () => controller.removeHobby(hobby),
                      ),
                    )

                  ],
                ),
              ),
            )
                .toList(),
          ),
        ),
        Obx(
              () => Visibility(
            visible: controller.filteredHobbies.isNotEmpty,
            child: Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: controller.filteredHobbies
                  .map(
                    (hobby) => GestureDetector(
                  onTap: () => controller.addHobby(hobby),
                  child: Chip(
                    avatar: controller.allHobbies[hobby] != null
                        ? Image.asset(
                      controller.allHobbies[hobby]!,
                      height: 16,
                      width: 16,
                    )
                        : null,
                    // avatar: Icon(controller.allHobbies[hobby], size: 16),
                    label: Text(hobby),
                    backgroundColor: Colors.orange[100],
                  ),
                ),
              )
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildTimezoneDropdown() {
    return Row(
      children: [
        Expanded(
          child: TimezoneDropdown(
            hintText: 'Select Timezone',
            // inputLineColor: Colors.orange,
            onTimezoneSelected: (String timeZone) {
              controller.selectedTimeZone.value = timeZone;
            },
          ),
        )
      ],
    );
  }
}

