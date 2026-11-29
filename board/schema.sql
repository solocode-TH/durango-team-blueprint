-- กระดาน «งานทีม» · รันทีละคำสั่งด้วย openbot.execute_data
CREATE TABLE "งานทีม" (
  id INTEGER PRIMARY KEY,
  "รหัสงาน" TEXT NOT NULL UNIQUE,
  "เรื่อง" TEXT NOT NULL,
  "ห้องตอนนี้" TEXT NOT NULL CHECK ("ห้องตอนนี้" IN ('งานโค้ด','งานตรวจ','งานกราฟฟิค','งานวางแผน','งานเซิฟ','งานผู้เล่น','เลขา')),
  "เจ้าของ" TEXT,
  "สถานะ" TEXT NOT NULL DEFAULT 'รอ' CHECK ("สถานะ" IN ('รอ','กำลังทำ','รอตรวจ','รออนุมัติ','รอขึ้น','เสร็จ','ยกเลิก')),
  "เลน" TEXT,
  "PR" TEXT,
  "head_SHA" TEXT,
  "ขั้นต่อไป" TEXT,
  "อัปเดตล่าสุด" TEXT NOT NULL,
  "หมายเหตุ" TEXT,
  "ระดับ" TEXT CHECK ("ระดับ" IS NULL OR "ระดับ" IN ('P0','P1','P2','P3'))
);
-- ทีมต้นแบบเพิ่ม «ระดับ» ทีหลังจึงบังคับค่าด้วย trigger · สร้างใหม่ใส่ CHECK ตรงนี้ได้เลย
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
