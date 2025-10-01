import 'package:flutter/material.dart';
import 'package:islami/core/App_Color.dart';
import 'package:islami/model/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/Text_style.dart';
import '../../../sura_details/sura_details_screen.dart';

class SuraCard extends StatelessWidget {
  const SuraCard({super.key, required this.sura});
final SuraModel sura;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        storeSuraId(sura.suraNamber);
        Navigator.pushReplacementNamed(context, SuraDetailsScreen.routeName , arguments: sura);
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
      children: [Image.asset('assets/Islami Files/PNG Images/Vector.png',width: 50,),
        Text(sura.suraNamber.toString(),
      style: TextStyles.smallLabel(
        textColor: AppColor.white,
      ),)
      ],),
          SizedBox(height: 16,),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sura.nameEN ,
                    style: TextStyles.smallLabel(
                      textColor: AppColor.white,)
      
                ),
                Text(sura.ayatNumber ,
                    style: TextStyles.mediumBody(
                      textColor: AppColor.white,)
      
                )
      
              ],
            ),
          ),
          SizedBox(height: 16,),
          Text(sura.nameAR ,
            style: TextStyles.smallLabel(
            textColor: AppColor.white,)
      
      )
        ],
      ),
    );
  }
}

void storeSuraId(int suraNamber) {
}