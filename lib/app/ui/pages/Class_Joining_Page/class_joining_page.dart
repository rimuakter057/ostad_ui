import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ostad_ui/app/controller/support_class_controller.dart';
import 'package:ostad_ui/app/utils/color.dart';
import 'Widget/bottom_container.dart';
import 'Widget/button.dart';
import 'Widget/container_widget.dart';

class ClassJoiningPage extends StatelessWidget {
  const ClassJoiningPage({super.key});

  @override
  Widget build(BuildContext context) {
    var medium = Theme.of(context).textTheme.bodyMedium;
    var small = Theme.of(context).textTheme.bodySmall;
    var height = Get.height;
    var width = Get.width;
    final controller = Get.put(SupportClassController());
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
           leading:Padding(
             padding: const EdgeInsets.symmetric(horizontal: 8.0),
             child: Container(
               height: 20,
               width: 20,
               decoration:  BoxDecoration(
                 shape: BoxShape.circle,
                 image: const DecorationImage(image: AssetImage("assets/images/profile_man_image.png",

                 ),
                 fit: BoxFit.contain
                 ),
                 border: Border.all(width: 1,color: Colors.grey)
               ),
             ),
           ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Afternoon",
              style: small?.copyWith(color: Colors.black45),
            ),
            Text(
              "Rimi Abx",
              style: small?.copyWith(color: Colors.black),
            ),
          ],
        ),
        titleSpacing: 0,
        actions: [
          Container(
            height: height * .04,
            width: width * .2,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.black.withOpacity(.1),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                children: [
                  const Icon(
                    Icons.search,
                    size: 15,
                  ),
                  Text(
                    "search",
                    style: small?.copyWith(
                      color: AppColors.blackColor,
                      fontSize: height * .015,
                    ),
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            width: width * .03,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Container(
                height: height * .04,
                width: width * .12,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.black.withOpacity(.1),
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      bottom: 2,
                      right: 8,
                      child: Icon(
                        Icons.notification_important_outlined,
                      ),
                    ),
                    Positioned(
                      right: 1,
                      child: Container(
                        height: height * .02,
                        width: width * .05,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle, color: AppColors.orangeColor),
                        child: const Text(
                          textAlign: TextAlign.center,
                          "5",
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                )),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "App Development",
                        style: GoogleFonts.roboto(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blackColor,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          height: Get.height * .04,
                          width: Get.width * .13,
                          decoration: BoxDecoration(
                            color: AppColors.orangeShadeColor,
                            border: Border.all(color: AppColors.yellowColor),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Center(
                              child: Icon(
                            Icons.check_box_outlined,
                          )),
                        ),
                      )
                    ],
                  ),
                  Text(
                    "Class Schedule of Module 8",
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontSize:14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Get.height * .02,
                  ),
                  Row(
                    children: [
                      ContainerWidget(small: small),
                      SizedBox(
                        width: Get.width * .05,
                      ),
                      ContainerWidget(
                        small: small,
                        text: "BATCH-8",
                        textColor: AppColors.blackColor,
                        backgroundColor: AppColors.shedOfPrimary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
                width: width,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.indigoShadeColor),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.support,
                            color: Colors.pinkAccent,
                            size: 30,
                          ),
                          SizedBox(
                            width: width * .03,
                          ),
                          Text(
                            "Support Class",
                            style:
                                medium?.copyWith(fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      SizedBox(
                        height: height * .03,
                      ),
                      ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: controller.supportClassList.length,
                          itemBuilder: (context, index) {
                            var getData = controller.supportClassList[index];
                            return Container(
                              margin: EdgeInsets.only(
                                top: height * .01,
                                bottom: height * .01,
                              ),
                              height: height * .22,
                              width: width,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: Colors.black.withOpacity(.1)),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Topic: ${getData.topic}",
                                      style: medium,
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          "Instructor:",
                                          style: medium?.copyWith(
                                              color: AppColors.blackColor
                                                  .withOpacity(.5)),
                                        ),
                                        SizedBox(
                                          width: width * .04,
                                        ),
                                   CircleAvatar(
                                          radius: 20,
                                          backgroundImage: AssetImage(getData.image),
                                        ),
                                        SizedBox(
                                          width: width * .04,
                                        ),
                                        Text(getData.name, style: medium),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.backup_table_outlined,
                                              color: AppColors.orangeColor,
                                              size: 17,
                                            ),
                                            Text(getData.date, style: small),
                                          ],
                                        ),
                                        SizedBox(
                                          width: width * .05,
                                        ),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.alarm,
                                              color: AppColors.orangeColor,
                                            ),
                                            Text(getData.time, style: small),
                                          ],
                                        ),
                                      ],
                                    ),
                                    ButtonWidget(
                                      medium: medium,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                    ],
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
