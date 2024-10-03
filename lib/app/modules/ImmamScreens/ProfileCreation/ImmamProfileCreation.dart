import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../../../utils/AppColour.dart';
import '../../../utils/AppWidgets.dart';
import '../navBar/ImmamNavBar/NavBaar.dart';
import 'ImmamProfileCreationController.dart';  // Define your custom widgets here

class ImmamProfileCreationScreen extends GetView<ImmamProfileController> {
  final ImmamProfileController controller = Get.put(ImmamProfileController());
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Creation',style: AppTextstyle.whitemid,),
        backgroundColor: kPrimaryColor,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.person,color: Colors.white,)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: h * 0.02),
            // Header Section
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(Appimages.ImmamAvtar), // Placeholder image
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello Imam Ahmed Ali',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Complete your profile as Imam',
                        style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            SizedBox(height: h * 0.02),

            // Gender Section
            Text('Gender', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: h * 0.01),
            Obx(() {
              return Row(
                children: [
                  GenderOption(
                    label: 'Male',
                    selected: controller.selectedGender.value == 'Male',
                    onTap: () => controller.selectGender('Male'),
                  ),
                  SizedBox(width: w * 0.05),
                  GenderOption(
                    label: 'Female',
                    selected: controller.selectedGender.value == 'Female',
                    onTap: () => controller.selectGender('Female'),
                  ),
                ],
              );
            }),
            SizedBox(height: h * 0.02),

            // Location Field
            Text('Location', style: TextStyle(fontWeight: FontWeight.bold)),
            CustomTextFormField(
              hintText: 'Enter your location',
              controller: controller.locationController,
            ),
            SizedBox(height: h * 0.02),

            // Accreditation of Islamic Knowledge
            Text('Accreditation of Islamic Knowledge',
                style: TextStyle(fontWeight: FontWeight.bold)),
            CustomTextFormField(
              hintText: 'Accreditation for Islamic knowledge',
              controller: controller.accreditationController,
            ),
            SizedBox(height: h * 0.02),

            // Languages Spoken
            Text('Languages Spoken', style: TextStyle(fontWeight: FontWeight.bold)),
            CustomTextFormField(
              hintText: 'Languages spoken',
              controller: controller.languagesSpokenController,
            ),
            SizedBox(height: h * 0.02),

            // Specialty Service
            Text('Specialty Service', style: TextStyle(fontWeight: FontWeight.bold)),
            CustomTextFormField(
              hintText: 'Specialty Service',
              controller: controller.specialtyServiceController,
            ),
            SizedBox(height: h * 0.02),

            // Years as an Imam
            Text('Years as an Imam', style: TextStyle(fontWeight: FontWeight.bold)),
            CustomTextFormField(
              hintText: 'Years as an Imam',
              controller: controller.yearsAsImamController,
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: h * 0.02),

            // Services Offered
            Text('Services Offered', style: TextStyle(fontWeight: FontWeight.bold)),
            Obx(() {
              return Row(
                children: [
                  Checkbox(
                    value: controller.isPremaritalChecked.value,
                    onChanged: (value) =>
                    controller.isPremaritalChecked.value = value!,
                  ),
                  Text('Premarital Consultations'),
                  Checkbox(
                    value: controller.isWaliChecked.value,
                    onChanged: (value) => controller.isWaliChecked.value = value!,
                  ),
                  Text('Wali'),
                ],
              );
            }),

            SizedBox(height: h * 0.05),
            // Submit Button
            InkWell(onTap: (){
              Get.to(ImmamNavigationBar());
              // Get.to()
            },
              child: Container(
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  borderRadius: BorderRadius.circular(15)

                ),
                height: h/18,
                width: w/1.1,
                child: Center(
                  child: Text("Submit",style: AppTextstyle.whitemid,),
                ),
              ),
            )
            // Center(
            //   child: ElevatedButton(
            //     onPressed: () => controller.handleSubmit(),
            //     style: ElevatedButton.styleFrom(
            //       padding: EdgeInsets.symmetric(horizontal: 100, vertical: 16),
            //       backgroundColor: kPrimaryColor,
            //     ),
            //     child: Text('Submit',style: AppTextstyle.whitemid,),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

// Custom widget for gender option
class GenderOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  GenderOption({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: selected ? Colors.orange : Colors.white,
          border: Border.all(
            color: selected ? Colors.orange : Colors.grey,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              'assets/icons/${label.toLowerCase()}icon.svg', // Replace with appropriate icon
              height: 16,
              color: selected ? Colors.white : Colors.orange,
            ),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
