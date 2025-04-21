import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../../../utils/AppColour.dart';
import '../../../utils/AppWidgets.dart';
import 'ImmamProfileCreationController.dart';

class ImmamProfileCreationScreen extends GetView<ImmamProfileController> {
  final ImmamProfileController controller = Get.put(ImmamProfileController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    // controller.reloadData();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(centerTitle: true,
        title: Text('Profile Creation', style: AppTextstyle.whitemid),
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: h * 0.02),
                _buildProfileHeader(h, w),
                SizedBox(height: h * 0.02),
                _buildFormFields(h, w),
                SizedBox(height: h * 0.05),
                _buildSubmitButton(h, w),
                SizedBox(height: h/3,)
              ],
            ),
          ),
          Obx(() {
            return controller.isLoading.value
                ? Center(
              child: CircularProgressIndicator(
                color: kPrimaryColor,
                strokeWidth: 5,
              ),
            )
                : SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  // Profile header widget
  Widget _buildProfileHeader(double h, double w) {
    return Row(
      children: [
        GestureDetector(
          onTap: controller.pickImage,
          child: Column(
            children: [
              Obx(() {
                return CircleAvatar(
                  radius: 30,
                  backgroundImage: controller.profileImageUrl.value.isNotEmpty
                      ? NetworkImage(controller.profileImageUrl.value)
                      : AssetImage('assets/images/imammDummy.png') as ImageProvider,
                );
              }),
              SizedBox(height: 5), // Spacing
              Obx(() {
                return Text(
                  controller.profileImageUrl.value.isNotEmpty ? "Edit" : "Add Image",
                  style: TextStyle(
                    fontSize: 14,
                    color: kPrimaryColor, // You can change color as needed
                    fontWeight: FontWeight.bold,
                  ),
                );
              }),
            ],
          ),
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => Text(
              'Hello ${controller.loggedInImmamName.value}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            )),
            Text('Complete your profile as Imam', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  // Form fields widget
  Widget _buildFormFields(double h, double w) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Gender'),
        SizedBox(height: h * 0.01),
        _buildGenderOptions(w),

        SizedBox(height: h * 0.02),
        _buildTextField('Location', 'Enter your location', controller.locationController),

        SizedBox(height: h * 0.02),
        _buildTextField('Accreditation of Islamic Knowledge', 'Accreditation for Islamic knowledge', controller.accreditationController),

        SizedBox(height: h * 0.02),
        _buildTextField('Languages Spoken', 'Languages spoken', controller.languagesSpokenController),

        SizedBox(height: h * 0.02),
        _buildTextField('Specialty Service', 'Specialty Service', controller.specialtyServiceController),

        SizedBox(height: h * 0.02),
        _buildTextField('Years as an Imam', 'Years as an Imam', controller.yearsAsImamController, keyboardType: TextInputType.number),

        SizedBox(height: h * 0.02),
        _buildSectionTitle('Services Offered'),
        _buildServicesOffered(),
        SizedBox(height: h * 0.02),
        _buildSectionTitle('Aggrements'),
        Obx(() {
          return Row(
            children: [
              Checkbox(
                value: controller.isSunniAgreementChecked.value,
                onChanged: (value) {
                  controller.isSunniAgreementChecked.value = value!;
                },
                activeColor: kPrimaryColor,
              ),
              Expanded(
                child: Text(
                  "I understand this is a Sunni Muslim based app and I confirm I am Sunni.",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          );
        }),

      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: TextStyle(fontWeight: FontWeight.bold));
  }

  Widget _buildGenderOptions(double w) {
    return Obx(() {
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
    });
  }

  Widget _buildTextField(String label, String hintText, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        CustomTextFormField(
          hintText: hintText,
          controller: controller,
          keyboardType: keyboardType,
        ),
      ],
    );
  }

  Widget _buildServicesOffered() {
    return Obx(() {
      return Row(
        children: [
          Checkbox(
            value: controller.isPremaritalChecked.value,
            onChanged: (value) => controller.isPremaritalChecked.value = value!,
          ),
          Text('Premarital Consultations'),
          Checkbox(
            value: controller.isWaliChecked.value,
            onChanged: (value) => controller.isWaliChecked.value = value!,
          ),
          Text('Wali'),
        ],
      );
    });
  }

  Widget _buildSubmitButton(double h, double w) {
    return InkWell(
      onTap: controller.handleSubmit,
      child: Container(
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(15),
        ),
        height: h / 18,
        width: w / 1.1,
        child: Center(
          child: Text("Submit", style: AppTextstyle.whitemid),
        ),
      ),
    );
  }
}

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
              'assets/icons/${label.toLowerCase()}icon.svg',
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
