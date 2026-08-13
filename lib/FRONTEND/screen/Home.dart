import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imagelable/FRONTEND/screen/widget/togglebutton.dart';
import 'package:imagelable/Theme/AppPallete.dart';
import 'package:get/get.dart';
import '../../BACKEND/Controller/HomeController.dart';
class Home extends StatelessWidget {
   Home({super.key});
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Image Label" ,softWrap: true , style: GoogleFonts.inter(fontWeight: FontWeight.bold , fontSize: width*0.06 , color: AppPallete.textPrimary),) ,
            SizedBox(height: width*0.002,) ,
            Text("Explore what an ML model sees" , style: GoogleFonts.poppins(fontSize: width*0.03 , fontWeight: FontWeight.w600 , color: AppPallete.textSecondary),) ,

          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(width*0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: width*0.04,),
              Obx(
                ()=> SizedBox(height: width,
                width: width,
                  child: Padding(
                    padding:  EdgeInsets.symmetric(horizontal: width*0.01, vertical: width*0.05),
                    child: Card(
                      elevation: width*0.03,
                      color: AppPallete.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(width*0.065) ,
                      ),
                      shadowColor: AppPallete.textHint.withOpacity(0.2),
                      child:               homeController.imageFile.value != null ?
                      Stack(
                        children:[ ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(width*0.065),
                          child: Image.file(homeController.imageFile.value! ,     fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,),
                        ),
                          Positioned(
                              top: 0,
                              right: 0,
                              child: Togglebutton(onPressed: (){
                            homeController.imageFile.value = null;
                          },
                              iconSize: width*0.025,
                              textSize: width*0.02,
                              height: width*0.065,
                              wid: width*0.3,
                              backColor: AppPallete.textHint.withOpacity(0.3),
                              iconData: Icons.delete_outline_sharp,
                              title: "Remove",
                              iconColor: AppPallete.white,
                              textColor: AppPallete.white))
                    ]
                      ):
                      Column(crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [


                          Padding(
                            padding:  EdgeInsets.only(top: width*0.2 , bottom: width*0.03),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppPallete.primarySoft  ,
                                borderRadius: BorderRadiusGeometry.circular(width*0.06) ,
                                boxShadow: [BoxShadow(
                                  color: AppPallete.white.withOpacity(0.2) ,
                                  blurRadius: width*0.02 ,
                                  offset: Offset(0.2, 0.2)
                                ) ,
                                ] ,
                              ),
                              child: Padding(
                                padding:  EdgeInsets.all(width*0.06),
                                child: Icon(Icons.image_search_outlined , size: width*0.08, color: AppPallete.primary,),
                              ),
                            ),
                          )   ,

                          SizedBox(height: width*0.06,),
                          Text("Choose an image to analyze" , softWrap: true, overflow: TextOverflow.ellipsis  , maxLines: 2,style: GoogleFonts.sora(color: AppPallete.textPrimary.withOpacity(0.95) , fontWeight: FontWeight.w600 , fontSize: width*0.035),) ,
                          SizedBox(height: width*0.04,) ,
                          Text("The ML model will identify objects in your image" ,  softWrap: true, overflow: TextOverflow.ellipsis  , maxLines: 2 ,style: GoogleFonts.sora(color: AppPallete.textSecondary , fontSize: width*0.03 , fontWeight: FontWeight.w500 ),) ,
                          SizedBox(height: width*0.2,)



                        ],
                      ),
                    ),
                  ),
                ),
              ) ,
              Row(
               mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(
                  ()=> Togglebutton(
                        onPressed: ()async{
                          homeController.buttonPressed.value = 1;
                          await homeController.getImageByCamera(ImageSource.camera);
                        },
                        iconSize: width*0.045,
                        textSize: width*0.035,
                        height: width*0.15,
                        wid: width*0.42,
                        backColor:  homeController.buttonPressed.value ==1 ? AppPallete.transparent : AppPallete.white,
                        gradient: homeController.buttonPressed.value ==1 ? AppPallete.primaryGradient : null,
                        iconData: Icons.camera_enhance_outlined,
                        title: "Take Photo",
                        iconColor:  homeController.buttonPressed.value ==1 ? AppPallete.white : AppPallete.primaryDark,
                        textColor: homeController.buttonPressed.value ==1 ? AppPallete.white : AppPallete.primaryDark),
                  ) ,
                  Obx(
                        ()=> Togglebutton(
                        onPressed: ()async{
                          homeController.buttonPressed.value = 2;
                          await homeController.getImageByCamera(ImageSource.gallery);
                        },
                        iconSize: width*0.045,
                        textSize: width*0.04,
                        height: width*0.15,
                        wid: width*0.42,
                        backColor:  homeController.buttonPressed.value ==2? AppPallete.transparent : AppPallete.white,
                        gradient: homeController.buttonPressed.value ==2 ? AppPallete.primaryGradient : null,
                        iconData: Icons.file_open_outlined,
                        title: "Gallery",
                        iconColor:  homeController.buttonPressed.value ==2? AppPallete.white : AppPallete.primaryDark,
                        textColor: homeController.buttonPressed.value ==2? AppPallete.white : AppPallete.primaryDark),
                  )
                ],
              ) ,

            Togglebutton(
                    onPressed: ()async{
                      if (homeController.imageFile.value == null) {
                        return;
                      }
                      await homeController.getLable(homeController.imageFile.value!);
                    },
                    iconSize: width*0.06,
                    textSize: width*0.04,
                    height: width*0.15,
                    wid: width,
                    backColor: AppPallete.transparent,
                    gradient: AppPallete.primaryGradient ,
                    iconData: Icons.insert_emoticon_rounded,
                    title: "Analyze Image",
                    iconColor: AppPallete.warning,
                    textColor: AppPallete.white ),
              SizedBox(height: width*0.02,) ,
              Obx(
                ()=>
                    homeController.labels.isEmpty || homeController.imageFile.value.isNull ?Container():
                    SizedBox(
                  width: width,
                  child: Card(
                    elevation: width*0.02,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(width*0.03)
                    ),
                    shadowColor: AppPallete.textHint.withOpacity(0.2),
                    color: AppPallete.white,
                    child: Column(
                      children: [
                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: width*0.02 , vertical: width*0.03),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.check_box , size: width*0.06, color: AppPallete.primary),
                              SizedBox(width: width*0.01,) ,
                              Text("Model Predictions" , style: GoogleFonts.sora(fontSize: width*0.06, fontWeight: FontWeight.w600 , color: AppPallete.textPrimary),) ,
                              Spacer() ,
                              Container(
                                decoration: BoxDecoration(
                                  color: AppPallete.textSecondary.withOpacity(0.2) ,
                                  borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(width*0.01) ,
                                  child: Text("${homeController.labels.length} labels" ,style: TextStyle(color: AppPallete.textSecondary ,
                                    fontWeight: FontWeight.w500 , fontSize: width*0.03),),),
                              )
                            ],
                          ),
                        ),
                        Divider(thickness: width*0.0013 ,color: AppPallete.textSecondary.withOpacity(0.6),endIndent: width*0.02, indent: width*0.02,) ,
                        ListView.builder(
                            itemCount: homeController.labels.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context , index){
                              final label = homeController.labels[index];
                          return Padding(
                            padding:  EdgeInsets.all(width*0.04),
                            child: Column(
                              children :[
                                Row(
                                  children: [
                                    Text(label.label,style: TextStyle(color: AppPallete.textSecondary , fontSize: width*0.035 , fontWeight: FontWeight.w600),)  ,
                                    Spacer(),
                                    Text("${(label.confidence*100).toStringAsPrecision(2)} %" , style: TextStyle(color: AppPallete.primaryDark , fontWeight: FontWeight.bold , fontSize: width*0.04),) ,

                                  ],
                                ),
                                   LinearProgressIndicator(
                                     color: AppPallete.white,
                                     value: label.confidence,

                                     valueColor: const AlwaysStoppedAnimation<Color>(
                                       AppPallete.primary,
                              ),
                                     backgroundColor: AppPallete.textHint,

                                   )
                              ]
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: width*0.02,),
              SizedBox(
                  width: width,
                  child: Card(elevation: width*0.02,
                  color: AppPallete.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(width*0.04) ,
                    ),
                    shadowColor: AppPallete.white,
                    child: Padding(
                      padding:  EdgeInsets.all(width*0.04),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("How it works" , style: GoogleFonts.poppins(color: AppPallete.textPrimary.withOpacity(0.95) , fontSize: width*0.03 , fontWeight: FontWeight.w600),) ,
                          SizedBox(height: width*0.02,) ,
                          Row(
                            children: [
                              Padding(
                                padding:  EdgeInsets.all(width*0.02),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppPallete.textSecondary.withOpacity(0.2) ,
                                    borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                                  ),
                                  child: Padding(padding: EdgeInsets.all(width*0.02) , child: Text("Image" , style: TextStyle(color: AppPallete.textSecondary , fontWeight: FontWeight.w500 , fontSize: width*0.03),),),

                                ),
                              ),
                              SizedBox(width: width*0.03,) ,
                              Text("->" , style: TextStyle(color: AppPallete.textSecondary  , fontSize: width*0.04 , fontWeight: FontWeight.w600),) ,
                              Padding(
                                padding:  EdgeInsets.all(width*0.02),
                                child: Container(
                                    decoration: BoxDecoration(
                                      color: AppPallete.textSecondary.withOpacity(0.2) ,
                                      borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                                    ),
                                    child: Padding(padding: EdgeInsets.all(width*0.02) , child: Text("ML Model" , style: TextStyle(color: AppPallete.primaryLight , fontWeight: FontWeight.w500 , fontSize: width*0.03),),),

                                ),
                              ),
                              SizedBox(width: width*0.03,) ,
                              Text("->" , style: TextStyle(color: AppPallete.textSecondary  , fontSize: width*0.04 , fontWeight: FontWeight.w600),) ,
                              Padding(
                                padding:  EdgeInsets.all(width*0.02),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppPallete.textSecondary.withOpacity(0.2) ,
                                    borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                                  ),
                                  child: Padding(padding: EdgeInsets.all(width*0.02) , child: Text("Prediction" , style: TextStyle(color: AppPallete.textSecondary , fontWeight: FontWeight.w500 , fontSize: width*0.03),),),

                                ),
                              ),
                              SizedBox(width: width*0.03,) ,
                            ],
                          ),
                          Text("The model analyzes the image and returns labels with confidence scores." , overflow: TextOverflow.ellipsis , softWrap: true , maxLines: 3 , style: TextStyle(color: AppPallete.textSecondary , fontWeight: FontWeight.w500 , fontSize: width*0.03 ),) ,
                        ],
                      ),
                    ),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
