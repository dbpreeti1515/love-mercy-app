import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../../../utils/AppImages.dart';
import '../../imammProfileDetailScreen/views/imamm_profile_detail_screen_view.dart';
import '../controllers/all_imam_screen_controller.dart';

class AllImamScreenView extends StatefulWidget {
  @override
  State<AllImamScreenView> createState() => _AllImamScreenViewState();
}

class _AllImamScreenViewState extends State<AllImamScreenView> {
  final AllImamScreenController controller = Get.put(AllImamScreenController());
  @override
  void initState() {
    super.initState();
    controller.fetchAllImam(); // Call fetchAllImam in initState
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Text(
          "All Imams",
          style: AppTextstyle.whitemid,
        ),
        automaticallyImplyLeading: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else {
          return ListView.builder(
            itemCount: controller.imamsList.length,
            itemBuilder: (context, index) {
              final imam = controller.imamsList[index];
              final profilePicUrl = imam['profileImageUrl'];

              return GestureDetector(
                onTap: () {
                  Get.to(() => ImammProfileDetailScreenView(imamData: imam));
                },
                child: Card(
                  margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: profilePicUrl != null &&
                              profilePicUrl.isNotEmpty
                          ? NetworkImage(profilePicUrl)
                          : AssetImage(Appimages.ImammProfile) as ImageProvider,
                      backgroundColor: Colors.grey[200],
                    ),
                    title: Text(
                      imam['name'] ?? 'Unknown Name',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Text(imam['email'] ?? 'No Email Provided'),
                        // SizedBox(height: 4),
                        Text('Years as Imam: ${imam['yearsAsImam'] ?? 'N/A'}'),
                        Row(
                          children: [
                            Text('Offers Wali Service: '),
                            Icon(
                              imam['offersWaliService'] == true
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              color: imam['offersWaliService'] == true
                                  ? Colors.green
                                  : Colors.red,
                              size: 18,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
