/*
   المشروع عبارة عن نظام لإدارة زيارات الحيوانات عند الطبيب البيطري.

  الفكرة:  
  - في حيوانات بأنواع مختلفة، وكل حيوان اله اسم وعمر وصوت خاص فيه.  
  - الطبيب يقدر يسجل زيارات للحيوانات مع ملاحظات عن حالة كل زيارة.  
  - الحيوان يقدر يشوف الزيارات اللي تمت له مع الأطباء المختلفين.

  كيف استخدمت مفاهيم البرمجة الكينونية (OOP):

  1. التجريد (Abstraction):  
     - عملت كلاس أساسي اسمه Animal، يمثل الفكرة العامة للحيوانات بدون الدخول في التفاصيل.

  2. الوراثة (Inheritance):  
     - عملت كلاس للقطط (Cat) وكلاب (Dog) يرثوا من Animal، وكل نوع فيهم له طريقة عرض خاصة.

  3. التغليف (Encapsulation):  
     - خصائص الحيوانات والطبيب مخفية (private)، وفي getters و setters عشان أتحكم في وصولها وتغييرها.

  4. تعدد الأشكال (Polymorphism):  
     - دالة printInfo موجودة في كل كلاس لكن تنفيذها يختلف حسب نوع الحيوان.

*/

import 'dog.dart';
import 'cat.dart';
import 'doctor.dart';

void main(List<String> arguments) {
  Cat c1 = Cat(
    name: 'Loooli',
    age: 7,
    sound: 'meow',
    weight: 4.5,
    height: 25,
    healthStatus: 'sick',
  );

  c1.printInfo();
  Doctor doctor = Doctor(name: 'Ahmed');
  doctor.addVisit(c1, 'was good');
  doctor.showVisits();
  c1.showVisits(doctor.visits);
}
