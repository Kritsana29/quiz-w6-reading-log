# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: Kritsana Pirom

รหัสนักศึกษา: 67109116

ค่าจาก `lib/config.dart:7` และ `lib/config.dart:10` คือ `minTitle = 3` และ `maxPages = 400`

## A1 · Validation

`lib/validators.dart:3`–`lib/validators.dart:10`

```dart
String? validateTitle(String? value) {
  final title = value?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}
```

- `"AB"` ยาว 2 ตัวอักษร จึงขึ้นข้อความ `ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร` ตาม `screenshots/s2_error.png`
- `"  DDD  "` ผ่านพอดี เพราะ `trim()` ที่ `lib/validators.dart:4` ตัดช่องว่างหัวท้ายออกก่อนนับ เหลือ `DDD` ยาว 3 ตัวอักษร แล้ว `validateTitle` คืน `null`

## A2 · setState

`lib/screens/home_screen.dart:35` เรียก `setState(() => book.finished = true);` หลัง Detail ส่ง `true` กลับมา

เมื่อเปลี่ยนชั่วคราวเป็น `book.finished = true;` การทดสอบกลับมาที่ Home แล้วไม่พบตัวนับ `อ่านจบ 1/1 เล่ม` ตัวนับยังค้างที่ `0/1` เพราะเปลี่ยนค่าใน `Book` แต่ไม่ได้ขอให้ Home สร้าง UI ใหม่ ตัวนับคำนวณใน `lib/screens/home_screen.dart:40` และชื่อขีดฆ่ากับไอคอนเปลี่ยนเมื่อสร้างแถวใหม่ตาม `lib/screens/home_screen.dart:81` และ `lib/screens/home_screen.dart:88` ใส่ `setState` กลับแล้วทดสอบผ่าน

## A3 · รับผลลัพธ์จาก Add

`lib/screens/home_screen.dart:18`–`lib/screens/home_screen.dart:26`

```dart
Future<void> _openAddScreen() async {
  final addedBook = await Navigator.push<Book>(
    context,
    MaterialPageRoute(builder: (_) => const AddScreen()),
  );
  if (!mounted || addedBook == null) return;

  setState(() => _books.add(addedBook));
}
```

กด Back จาก Add จะได้ `null` เพราะหน้า Add ถูกปิดโดยไม่มีผลลัพธ์ เงื่อนไขที่ `lib/screens/home_screen.dart:23` ออกจากเมธอดก่อนเพิ่มหนังสือ ส่วน `mounted` ต้องเช็กหลัง `await` เพราะระหว่างรอ Home อาจถูกถอดออกจาก widget tree แล้ว การเช็กช่วยให้เรียก `setState` เฉพาะตอนที่ Home ยังอยู่

## A4 · ข้อมูลระหว่างหน้า

- Home ส่ง `Book` ของแถวที่แตะผ่าน constructor `DetailScreen(book: book)` ที่ `lib/screens/home_screen.dart:31` โดย Detail รับไว้ใน `final Book book` ที่ `lib/screens/detail_screen.dart:6`–`lib/screens/detail_screen.dart:8`
- เมื่อกด **อ่านจบแล้ว** Detail ปิดตัวเองและส่ง `true` ผ่าน `Navigator.pop(context, true)` ที่ `lib/screens/detail_screen.dart:24` ส่วน Back คืน `null` Home จึงอัปเดตเฉพาะเมื่อได้ `true` ตาม `lib/screens/home_screen.dart:33`–`lib/screens/home_screen.dart:35`
- `_HomeScreenState` เป็นเจ้าของ `_books` ที่ `lib/screens/home_screen.dart:16` เพราะ Home ต้องแสดงรายการต่อหลัง Add ปิด Add สร้างหนังสือครั้งละหนึ่งเล่มแล้วส่งกลับที่ `lib/screens/add_screen.dart:23`
- `_AddScreenState.dispose()` ที่ `lib/screens/add_screen.dart:27`–`lib/screens/add_screen.dart:30` ปล่อยทั้ง `_titleController` และ `_pagesController` แล้วเรียก `super.dispose()`

## การใช้ AI และแหล่งข้อมูล

- ใช้ PDF โจทย์ภาษาไทยและไฟล์ starter จาก Classroom เป็นหลัก ใช้ ChatGPT ช่วยดูโจทย์ อธิบายวิธีทำฟอร์มและส่งข้อมูลระหว่างหน้า รวมถึงช่วยปรับโค้ด ร่างคำตอบ และทดสอบแอป
- ตรวจการกรอกข้อมูล การกด Back และการอัปเดตสถานะอ่านจบ โดยลองเอา `setState()` ออกชั่วคราวแล้วใส่กลับ
