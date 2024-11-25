import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

import '../../waliCall/needaWali.dart';

class ImammProfileDetailScreenView extends GetView<ImammProfileDetailScreenController> {
  final Map<String, dynamic> imamData;

  ImammProfileDetailScreenView({required this.imamData, super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(imamData['name'] ?? 'Unknown Name',style: AppTextstyle.whitemid,),
        backgroundColor: kPrimaryColor,
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height / 20),

              // Profile Header
              Row(
                children: [
                  CircleAvatar(
                    radius: height * 0.05,
                    backgroundImage: imamData['profileImageUrl'] != null && imamData['profileImageUrl'].isNotEmpty
                        ? NetworkImage(imamData['profileImageUrl'])
                        : AssetImage(Appimages.ImammProfile) as ImageProvider,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        imamData['name'] ?? 'Unknown Name',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        imamData['location'] ?? 'Location not specified',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Details Section
              _buildDetailRow('Years as an Imam', '${imamData['yearsAsImam'] ?? 'N/A'} years'),
              _buildDetailRow('Accreditation', imamData['accreditation'] ?? 'Not specified'),
              _buildDetailRow('Languages Spoken', imamData['languagesSpoken'] ?? 'Not specified'),
              _buildDetailRow('Specialty Service', imamData['specialtyService'] ?? 'Not specified'),

              const SizedBox(height: 20),
              const Divider(color: Colors.orange, thickness: 1),
              const SizedBox(height: 10),

              // Services Offered Title
              const Text(
                'Services Offered:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              // Service Cards based on provided services
              if (imamData['offersWaliService'] == true)
                InkWell(onTap: (){
                  Get.to(() => waliRequest(requestType: 'Wali',imamData: imamData));

                },
                  child: _buildServiceCard(
                    title: 'Need a Wali',
                    description: 'Assistance with Wali services for marriage proposals and discussions.',
                    buttonText: 'Request Now',
                    onPressed: () {
                      Get.to(() => waliRequest(requestType: 'Wali',imamData: imamData));
                    },
                  ),
                ),
              const SizedBox(height: 10),

              if (imamData['offersPremaritalConsultations'] == true)
                InkWell(
                  onTap: () {
                    Get.to(() => waliRequest(requestType: 'Premarital Consultation',imamData: imamData,));
                  },
                  child: _buildServiceCardWithMultipleButtons(
                    width: width,
                    height: height,
                    title: 'Premarital Consultation',
                    description: 'Guidance sessions for couples preparing for marriage.',
                    buttonText: '30 Minutes - \$30',
                    secondButtonText: '50 Minutes - \$50',
                    onFirstButtonPressed: () {
                      Get.to(() => waliRequest(requestType: 'Premarital Consultation',imamData: imamData,));

                      // Handle consultation booking for 30 minutes
                    },
                    onSecondButtonPressed: () {
                      Get.to(() => waliRequest(requestType: 'Premarital Consultation',imamData: imamData,));

                      // Handle consultation booking for 50 minutes
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget for the detail rows
  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$title:',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(fontSize: 14, color: Colors.grey),
              maxLines: null,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }

  // Widget for the single button service card
  Widget _buildServiceCard({
    required String title,
    required String description,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.purple, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(description, style: TextStyle(fontSize: 14, color: Colors.grey)),
            SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: BorderSide(color: Colors.purple),
              ),
              onPressed: onPressed,
              child: Text(buttonText, style: TextStyle(color: Colors.purple)),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for the service card with multiple buttons
  Widget _buildServiceCardWithMultipleButtons({
    required String title,
    required String description,
    required String buttonText,
    required String secondButtonText,
    required VoidCallback onFirstButtonPressed,
    required VoidCallback onSecondButtonPressed,
    required double width,
    required double height,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.purple, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(description, style: TextStyle(fontSize: 14, color: Colors.grey)),
            SizedBox(height: 15),
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: BorderSide(color: Colors.purple),
                  ),
                  onPressed: onFirstButtonPressed,
                  child: Text(buttonText, style: TextStyle(color: Colors.purple)),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: BorderSide(color: Colors.purple),
                  ),
                  onPressed: onSecondButtonPressed,
                  child: Text(secondButtonText, style: TextStyle(color: Colors.purple)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ImammProfileDetailScreenController extends GetxController {}
