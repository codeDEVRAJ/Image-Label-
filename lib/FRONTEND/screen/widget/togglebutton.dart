import 'package:flutter/material.dart';
import 'package:imagelable/BACKEND/Controller/HomeController.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imagelable/Theme/AppPallete.dart';
class Togglebutton extends StatelessWidget {
  final String title;
  final Color textColor;
  final IconData iconData;
  final Color iconColor;
  final Gradient? gradient;
  final Color backColor;
  final double height;
  final double textSize;
  final double wid;
  final double iconSize;
  final VoidCallback onPressed;


   Togglebutton({super.key , required this.onPressed  , required this.iconSize  , required this.textSize  , required this.height  , required this.wid , this.gradient , required this.backColor   , required this.iconData , required this.title ,required this.iconColor , required this.textColor});


  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.all(width*0.03),
      child: SizedBox(
        height: height,
        width: wid,

        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadiusGeometry.circular(width*0.02) ,
            color: gradient == null ? backColor :null ,
            gradient: gradient
          ),
          child: ElevatedButton(onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                  backgroundColor: backColor,
                  shadowColor: AppPallete.transparent,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(width*0.02),
                  )
              ),
              child: Padding(
                padding:  EdgeInsets.all(width*0.01),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Icon(iconData , size: iconSize , color: iconColor,),

                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: width*0.01),
                      child: Text(title , softWrap: true , overflow: TextOverflow.ellipsis , style:GoogleFonts.poppins(color: textColor  ,fontWeight: FontWeight.w600 , fontSize: textSize ) ,),
                    ),
                  ],
                ),
              )),
        ),
      ),
    );
  }
}
