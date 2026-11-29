-- กระดาน «งานทีม» · รันทีละคำสั่งด้วย openbot.execute_data · ทีมที่มีตารางแล้วใช้ migrate-2026-11-30.sql
CREATE TABLE "งานทีม" (
  id INTEGER PRIMARY KEY,
  "รหัสงาน" TEXT NOT NULL UNIQUE,
  "เรื่อง" TEXT NOT NULL,
  "ห้องตอนนี้" TEXT NOT NULL CHECK ("ห้องตอนนี้" IN ('งานโค้ด','งานตรวจ','งานกราฟฟิค','งานวางแผน','งานเซิฟ','งานผู้เล่น','เลขา')),
  "เจ้าของ" TEXT,
  "สถานะ" TEXT NOT NULL DEFAULT 'รอ' CHECK ("สถานะ" IN ('รอ','กำลังทำ','รอตรวจ','รออนุมัติ','รอผู้ใช้','ติด','รอขึ้น','เสร็จ','ยกเลิก')),
  "เลน" TEXT,
  "PR" TEXT,
  "head_SHA" TEXT,
  "ขั้นต่อไป" TEXT,
  "เปิดเมื่อ" TEXT NOT NULL DEFAULT (strftime('%Y-%m-%d %H:%M','now','+7 hours')),  -- เวลาไทยตอนเพิ่มแถว · INSERT เดิมที่ไม่ใส่คอลัมน์นี้ยังผ่าน
  "อัปเดตล่าสุด" TEXT NOT NULL,
  "หมายเหตุ" TEXT,
  "ระดับ" TEXT CHECK ("ระดับ" IS NULL OR "ระดับ" IN ('P0','P1','P2','P3')),
  "ขึ้นกับ" TEXT,
  "รอบที่ขึ้น" TEXT,
  "รายงานต้นทาง" INTEGER,
  "รางวัล" TEXT  -- รางวัลแจ้งบั๊กที่เลขาจด เช่น «100 Dcoin» · ว่าง = แม่แบบ «แก้แล้วรอรอบ» ใช้ไม่ได้
);
-- บันทึกการตัดสินใจของเลขา (rules/approvals.md) · สรุปผู้บริหารอ่านจากตารางนี้
CREATE TABLE "บันทึกตัดสินใจ" (
  id INTEGER PRIMARY KEY,
  "เวลา" TEXT NOT NULL,
  "รหัสงาน" TEXT,
  "เรื่อง" TEXT NOT NULL,
  "ผล" TEXT NOT NULL CHECK ("ผล" IN ('อนุมัติ','ไม่อนุมัติ','ส่งผู้ใช้','ตามแนะนำ (ผู้ใช้ไม่ตอบ)','ผู้ใช้ตัดสิน')),
  "เหตุผล" TEXT NOT NULL,
  "ถอยกลับ" TEXT NOT NULL,
  "ผู้ตัดสิน" TEXT NOT NULL CHECK ("ผู้ตัดสิน" IN ('เลขา','ผู้ใช้','เช็กลิสต์'))
);
-- ตาราง Community Support (ติดตามรายงานผู้เล่น · เก็บในฐานข้อมูลเครื่องเท่านั้น ไม่ขึ้น repo)
CREATE TABLE discord_report_followup (
  id INTEGER PRIMARY KEY,
  thread_url TEXT NOT NULL UNIQUE,
  reporter_name TEXT,
  topic TEXT NOT NULL,
  reply_status TEXT NOT NULL,
  checked_at TEXT NOT NULL,
  approved_reply TEXT,
  sent_at TEXT,
  evidence_path TEXT NOT NULL,
  note TEXT
);
