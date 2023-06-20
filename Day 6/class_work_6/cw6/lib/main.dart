import 'package:cw6/pages/building_details.dart';
import 'package:flutter/material.dart';

import 'models/buildings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LandmarksHomePage(),
    );
  }
}

class LandmarksHomePage extends StatelessWidget {
  LandmarksHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kuwait City Landmarks'),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              tileColor: Colors.grey[300],
              leading: CircleAvatar(
                backgroundImage: NetworkImage(buildings[index].imageUrl),
              ),
              title: Text(buildings[index].name),
              trailing: Container(
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.rectangle, color: Colors.grey[500]),
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return LandmarkDetailsPage(
                                buildings: buildings[index]);
                          },
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.arrow_forward,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        itemCount: buildings.length,
      ),
    );
  }
}

var buildings = [
  Building(
      name: 'أبراج الكويت',
      imageUrl:
          'https://user-images.githubusercontent.com/24327781/188260105-52be6a2e-a6d3-4ceb-86c0-ddc83e0aa5b6.jpeg',
      description:
          'براج الكويت هي ثلاثة أبراج على ساحل الخليج العربي في مدينة الكويت في منطقة تسمى رأس عجوزة، تقع على شاطئ الخليج العربي مقابل قصر دسمان في منطقة شرق بمدينة الكويت.صممت الأبراج من قبل مكتب ليندستروم الهندسي في السويد ونفذت من قبل شركة انيرجوبروجيكت اليوغوسلافية، بنيت في عام 1975 وافتتحت رسميًا في 1 مارس من عام 1979، ويصل ارتفاع البرج الرئيسي إلى 187 مترا. تعتبر من أبرز معالم الكويت وتمثل رمز من رموز النهضة المعاصرة ودليل تقدمها وارتقائها.'),
  Building(
      name: 'برج التحرير',
      imageUrl:
          'https://user-images.githubusercontent.com/24327781/188260123-28de85b4-d272-4ebb-b2ad-22a9582079bf.jpeg',
      description:
          'برج التحرير هو برج للاتصالات يقع في مدينة الكويت بارتفاع 372 متر كثاني أعلى مبنى في الكويت بعد برج الحمراء، ويحتل المركز الثالث عشر بين أطول أبراج العالم، ويشغل مساحة تبلغ 21 ألف متر مربع، ويعد أهم المعالم في دولة الكويت، ويستخدم البرج كبرج للاتصالات حيث يعتبر من أهم المرافق التابعة لوزارة المواصلات في الكويت.'),
  Building(
      name: 'المسجد الكبير',
      imageUrl:
          'https://user-images.githubusercontent.com/24327781/188260137-021d865a-625e-4941-ad75-6427c690e0cf.jpeg',
      description:
          'مسجد الدولة الكبير هو مسجد يقع في مدينة الكويت قرب شاطئ الخليج العربي اُفتتح عام 1986م بناء على توجيهات من الشيخ جابر الأحمد الصباح. بدأ العمل في بنائه عام 1979 واكتمل عام 1986 وبلغت كلفة إنجازه 14 مليون دينار كويتي وساهم في بنائه خمسون مهندسا وأربعمائة وخمسون عاملا. صمم المسجد المهندس المعماري محمد صالح مكية واختار تصميمه على الطراز الأندلسي الفاخر وتبلغ مساحة المسجد 45 ألف مترا مربعا، منها 25 ألف مترا مربعا مبنية، و 20 ألف مترا مربعا مكشوفة تشكل حدائق وممرات المسجد الخارجية.'),
];
