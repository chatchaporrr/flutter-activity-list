# Flutter Activity List Screen

แอปพลิเคชัน Flutter สำหรับแสดงรายการกิจกรรม (**Activity List Screen**) ออกแบบด้วยหลักการ UI/UX และ Material 3 รองรับการค้นหา กรองสถานะ ดูรายละเอียด ลงทะเบียนเข้าร่วมกิจกรรม และเพิ่มกิจกรรมใหม่

## ภาพหน้าจอ (Screenshot)

![Activity List Screen](screenshots/activity_list_screen.png)

## ความครบถ้วนตามข้อกำหนด (Requirements)

- **แสดงรายการกิจกรรมด้วย `ListView.builder` และ `Card`**: รองรับการเลื่อนดูรายการจำนวนมากอย่างลื่นไหลพร้อม `InkWell` สำหรับโต้ตอบ
- **ข้อมูลสำคัญครบถ้วน**: แสดงชื่อกิจกรรม หมวดหมู่ วันที่และเวลา สถานที่ ไอคอนประจำหมวดหมู่ แถบความคืบหน้าจำนวนผู้เข้าร่วม และป้ายสถานะ (`เปิดรับสมัคร`, `กำลังดำเนินการ`, `ใกล้ถึงวันงาน`, `เสร็จสิ้น`)
- **Flutter Widgets & Layout**: ใช้ `Scaffold`, `AppBar`, `SafeArea`, `Column`, `Row`, `Expanded`, `LayoutBuilder`, `ConstrainedBox`, `SingleChildScrollView` และ `FloatingActionButton.extended`
- **UI/UX & Responsive Layout**: โทนสี Material 3 แยกสีตามสถานะ จัดลำดับตัวอักษรและระยะห่างชัดเจน พร้อมจำกัดความกว้างสูงสุด 720px บนหน้าจอขนาดใหญ่

## โครงสร้างไฟล์หลัก

- `lib/main.dart` — กำหนด `MaterialApp` และธีม Material 3
- `lib/models/activity.dart` — โมเดลข้อมูล `Activity` และ `ActivityStatus`
- `lib/data/sample_activities.dart` — ข้อมูลกิจกรรมตัวอย่าง 8 รายการ
- `lib/screens/activity_list_screen.dart` — หน้าจอหลักพร้อมระบบค้นหาและตัวกรองสถานะ
- `lib/widgets/summary_stats_row.dart` — แถบสรุปสถิติ 3 ช่องด้วย `Row` + `Expanded`
- `lib/widgets/activity_card.dart` — การ์ดแสดงข้อมูลกิจกรรมแต่ละรายการ
- `lib/widgets/activity_detail_sheet.dart` — Bottom Sheet แสดงรายละเอียดและปุ่มลงทะเบียน
- `lib/widgets/add_activity_sheet.dart` — Bottom Sheet สำหรับเพิ่มกิจกรรมใหม่

## วิธีรันโปรเจกต์

```bash
flutter pub get
flutter run
```

## การทดสอบ

```bash
flutter analyze
flutter test
```
