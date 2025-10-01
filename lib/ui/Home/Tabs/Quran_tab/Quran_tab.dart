import 'package:flutter/material.dart';
import 'package:islami/core/App_Color.dart';
import 'package:islami/model/sura_model.dart';
import 'package:islami/ui/Home/Tabs/Quran_tab/sura_card.dart';

import '../../../../core/Text_style.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {

  List<SuraModel> searchList = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/Islami Files/PNG Images/taj-mahal-agra-india.jpg'),
            fit: BoxFit.cover,
        )
      ),
      child: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColor.black.withAlpha(70),
                AppColor.black,
              ],
              begin:
              Alignment.topCenter,
              end: Alignment.bottomCenter,
            )
        ),
        child: Scaffold(
        backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Align(
                alignment: Alignment.center,
                child: Image.asset("assets/Islami Files/PNG Images/img_header.png",
                  width: MediaQuery.of(context).size.width*0.6,

                ),
              ),
                SizedBox(height: 16,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextFormField(
              onChanged: (input){
                  _searchInSuraList(input);
                },
                decoration:InputDecoration(
                  hintText: 'search',
                  hintStyle: TextStyle(
                    color: AppColor.white
                  ),
                  filled: true,
                  fillColor: AppColor.black.withAlpha(70),
                  prefix: ImageIcon(
                    AssetImage('assets/Islami Files/PNG Images/ic_quran.png'),
                    color: AppColor.gold,
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 2,color: AppColor.gold),
                    borderRadius:BorderRadius.circular(16),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 2,color: AppColor.gold),
                    borderRadius:BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
                Expanded(
                  child: LayoutBuilder(builder: (context , constraints){
                    if(searchList.isEmpty){
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text('Most Recent ',
                                style: TextStyles.smallLabel(
                                    textColor: AppColor.white)
                            ),
                          ),
                          SizedBox(height: 16,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text('sura List',
                                style: TextStyles.smallLabel(
                                    textColor: AppColor.white)
                            ),
                          ),
                          Expanded(
                              child: ListView.separated(
                                  padding: EdgeInsets.all(16),
                                  itemBuilder: (context,index)=> SuraCard(sura:SuraModel.suraList[index]),
                                  separatorBuilder: (_,_)=>Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Divider(indent: 40,endIndent: 40,),
                                  ),
                                  itemCount: SuraModel.suraList.length

                              )
                          )
                        ],
                      );
                    }else{
                      return ListView.separated(
                          padding: EdgeInsets.all(16),
                          itemBuilder: (context,index)=> SuraCard(sura: searchList[index]),
                          separatorBuilder: (_,_)=>Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Divider(indent: 40,endIndent: 40,),
                          ),
                          itemCount:searchList.length

                      );

                    }



                  }
                  ),
                ),

              ],
             ),
          ),
        ),
      ),
    );
  }
  void _searchInSuraList(String input) {
if(input.isEmpty){
  searchList=[];
}else{
  searchList= SuraModel.suraList.where((e)=>  e.nameAR.contains(input)).toList();
  if(input.isEmpty){
    searchList= SuraModel.suraList.where((e)=>  e.nameEN.contains(input)).toList();

  }
  }
setState(() {

});
  }
}