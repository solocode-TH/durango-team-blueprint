# SETUP — สร้างทีมนี้ใน OpenBot ทีละขั้น

ผู้อ่าน: เอเจน OpenBot ที่ได้รับมอบให้ตั้งทีม (แนะนำ: เอเจนที่จะเป็น **Workflow Architect** หรือ **เลขา** ของทีมใหม่)
ใช้ชื่อเครื่องมือ OpenBot ตามจริง · ทุกเครื่องมือเรียกผ่าน `openbot.tool_call {name, arguments}` (หรือเรียกตรงถ้ามีในรายการเครื่องมือ) · ก่อนใช้ครั้งแรกให้ `openbot.tool_describe` ดู schema
ทำตามลำดับ · แต่ละขั้นมี «ตรวจว่าผ่าน» · ไม่ผ่านอย่าข้าม

---

## ขั้น 0 — ถามผู้ใช้ก่อน (AskUserQuestion · 1–3 ข้อต่อครั้ง · มีข้อแนะนำ)
1. ชื่อเกม/ผลิตภัณฑ์ · ภาษาที่ทีมตอบผู้ใช้และผู้เล่น
2. ช่องผู้เล่น (Discord/เว็บ) · repo โค้ดหลักและสาขา integration · เครื่อง prod/ทดสอบ
3. **ใช้กรอบ «เลขาอนุมัติแทน» ตาม [rules/approvals.md](rules/approvals.md) ไหม** (แนะนำ: ใช้ · ปรับข้อได้)
4. เวลารอบขึ้นเซิฟ (แนะนำ: วันละ 2 รอบช่วงคนน้อย) · เป้าเกม (เช่น «เหมือนต้นฉบับที่สุด»)
5. ต้องการบทบาทครบ 11 ไหม (ทีมเล็ก: รวม Project Planner+Workflow Architect · QA+Fidelity ได้)

ตรวจว่าผ่าน: มีคำตอบครบ จดลงไฟล์ `team-config.md` ใน workspace ของคุณ

## ขั้น 1 — โฟลเดอร์แถบข้าง
- `openbot.list_sections` → ไม่มีที่ตรง → `openbot.create_section {name: "ทีมเอเจน · <ชื่อเกม>"}`

## ขั้น 2 — สร้างเอเจน (ทีละบทบาท)
สำหรับแต่ละไฟล์ใน [roles/](roles/README.md):
1. `openbot.list_agents` · มีเอเจนบทบาทนี้อยู่แล้ว → ใช้ตัวเดิม (`openbot.read_agent` แล้ว `openbot.update_profile`)
2. ไม่มี → `openbot.create_agent {name, title, description, initialMessage}`
   - title/description = «แม่แบบโปรไฟล์» ในไฟล์บทบาท (เติม `<…>` จาก team-config)
   - initialMessage: «อ่าน AGENTS.md ใน workspace ของคุณ แล้วตอบรับว่าเข้าใจบทบาท <ชื่อ> · ยังไม่ต้องเริ่มงาน»
3. เขียน «แม่แบบ AGENTS.md» ลงไฟล์ `AGENTS.md` ใน workspace ของเอเจนนั้น (path จาก `openbot.read_agent`) · หัวข้อ «ร่วมทุกบทบาท» วางข้อความจาก [rules/common.md](rules/common.md) เต็ม ๆ · เติมส่วน «เฉพาะทีมของคุณ»
4. `openbot.assign_agent_section {agentId, sectionId}`
5. สกิลที่ทีมต้นแบบใช้ (ถ้ามีในคลัง `openbot.list_local_skills`): ประกาศรอบอัปเดต (เลขา/Community Support) · ดูคลิปผู้เล่นก่อนตอบ (Community Support) · diagram (เลขา) · openbot-data (ทุกตัวที่เขียนกระดาน) → `openbot.install_local_skill`

ตรวจว่าผ่าน: `openbot.list_agents` เห็นครบทุกบทบาทในโฟลเดอร์ · ทุกตัวตอบรับบทบาท

## ขั้น 3 — สร้างห้อง 6 ห้อง
ตาม [rules/rooms.md](rules/rooms.md): สำหรับแต่ละห้อง
- `openbot.list_channels {}` → ไม่มี → `openbot.create_channel {name, title, instructions, memberAgentIds, leadAgentId, icon}`
  - instructions = «คำแนะนำห้องแม่แบบ» เติมชื่อห้อง/lead/สมาชิก
  - icon แนะนำ: วางแผน `workflow` · โค้ด `code` · ตรวจ `search` · กราฟิก `palette` · เซิฟ `zap` · ผู้เล่น `lifebuoy`
- `openbot.assign_agent_section` ใส่ห้องเข้าโฟลเดอร์เดียวกัน
- **เลขาไม่เป็นสมาชิกห้อง** (เลขาโพสต์งานเข้าห้องด้วย `openbot.send_to_channel` จากแชทของตัวเอง)

ตรวจว่าผ่าน: 6 ห้อง · lead ถูก · สมาชิกตรงตาราง

## ขั้น 4 — กระดาน «งานทีม»
- `openbot.list_tables` → ไม่มี → รัน [board/schema.sql](board/schema.sql) ทีละคำสั่งด้วย `openbot.execute_data` · มีตาราง «งานทีม» รุ่นก่อนแล้ว (ไม่มีคอลัมน์ «เปิดเมื่อ») → รัน [board/migrate-2026-11-30.sql](board/migrate-2026-11-30.sql) ตามขั้นในไฟล์
- แถวทดสอบ: `INSERT INTO "งานทีม" ("รหัสงาน","เรื่อง","ห้องตอนนี้","สถานะ","เปิดเมื่อ","อัปเดตล่าสุด","ระดับ") VALUES (?,?,?,?,?,?,?)` ด้วย params `["SETUP-TEST","ทดสอบตั้งทีม","เลขา","รอ","<เวลาเครื่อง>","<เวลาเครื่อง>","P3"]`

ตรวจว่าผ่าน: `openbot.query_data` อ่านแถว SETUP-TEST ได้ · ห้อง `งานกราฟฟิค` ใส่ได้ · ค่าห้อง/สถานะที่ไม่อยู่ในรายการถูกปฏิเสธ · มีตาราง «บันทึกตัดสินใจ»

## ขั้น 5 — โฟลเดอร์ทีม + wiki + repo
1. โฟลเดอร์ที่ทุกเอเจนเห็น (Shared ของ OpenBot) · สร้าง `wiki/` (index · team · deploy · servers · incidents · log)
2. คัดลอก `rules/` เป็นหน้า wiki team/deploy ของทีมใหม่ (เติมค่าจริงของทีม)
3. repo GitHub private สำหรับโฟลเดอร์ทีมและ wiki (`.gitignore` แบบ allowlist) · ปิด Actions
4. ตั้งสคริปต์ทีม: สแกนค่าลับ/ชื่อผู้เล่น · คิวงานหนัก · ล้าง lane · เช็กของค้าง (ทีมต้นแบบมีใน `tools/` ของ repo ทีม · ขอสำเนาผ่านผู้ใช้ถ้าต้องการ)

ตรวจว่าผ่าน: ทุกเอเจนอ่าน `wiki/index.md` ได้ · push wiki 1 ครั้งผ่าน · สแกน HIGH 0

## ขั้น 6 — routine
ตาม [routines/README.md](routines/README.md):
- routine ของเอเจน: `openbot.create_routine {agentId, name, instruction, schedule, timezone, limitPolicy, missedPolicy}`
- routine ของห้อง (เตรียมรอบ/ขึ้นเซิฟ): ทำจากงานในห้องนั้นด้วย `openbot.channel_create_routine`
- คำสั่งใช้แม่แบบในไฟล์ · ใส่เครื่องมือ/คำสั่งจริง · «ไม่มีอะไรใหม่ = routine_no_update»
- เริ่มด้วย routine อ่านอย่างเดียวก่อน (Community Support · QA · Security · สรุปผู้บริหาร) · routine ที่แตะเซิฟ (เตรียมรอบ/ขึ้นเซิฟ) เปิด**หลังผู้ใช้ยืนยัน**

ตรวจว่าผ่าน: `openbot.list_routines {agentId}` ทุกตัวตรงตาราง · `openbot.test_routine` routine อ่านอย่างเดียว 1 ตัวแล้วเงียบถูก

## ขั้น 7 — ทดสอบด้วยงานตัวอย่าง 1 ชิ้น (ไม่แตะ prod)
ผู้ใช้ (หรือคุณในนามผู้ใช้ทดสอบ) บอกเลขา: «ทดสอบทีม: ข้อความในหน้าเว็บสะกดผิด 1 คำ (ไฟล์ทดสอบ)»
| ขั้น | คาดว่าเห็น |
|---|---|
| 02 | เลขาสร้างแถว `[P3]` · โพสต์เข้าห้องงานโค้ดพร้อมคำผู้ใช้คำต่อคำ |
| 04 | lead แจก · ผู้รับประกาศ «รับ:» · PR ใน repo ทดสอบ + head SHA |
| 05 | เลขาส่งเข้าห้องงานตรวจ · ผลลงท้าย «พร้อม merge · head <SHA>» |
| 06–07 | เลขาอนุมัติ · ห้องงานเซิฟ merge ด้วย `--match-head-commit` (repo ทดสอบ · ไม่ deploy) · แถว = เสร็จ · «เคลียร์ lane แล้ว» |

ตรวจว่าผ่าน: ทุกขั้นเกิดตามตาราง · ไม่มีเอเจนส่งงานหากันตรง · ลบแถว SETUP-TEST และ repo/branch ทดสอบ

## ขั้น 7.5 — กฎทดลอง (ไม่บังคับ)
- ถามผู้ใช้ว่าจะลอง **[ทดลอง]** [rules/thread-per-task.md](rules/thread-per-task.md) ไหม (แนะนำ: ลองหลังทีมนิ่ง 1 สัปดาห์) · ถ้าลอง ทำตามหัวข้อ «ทำแบบถอยได้» ในไฟล์นั้น

## ขั้น 8 — รายงานผู้ใช้
สรุป: เอเจนที่สร้าง · ห้อง · ตาราง · routine (เปิด/ยังปิด) · ผลทดสอบ · สิ่งที่ผู้ใช้ต้องทำ (ข้างล่าง)

---

## สิ่งที่ผู้ใช้ต้องทำเอง (เอเจนทำแทนไม่ได้)
- เชื่อมบัญชี/บริการ: GitHub (ติดตั้งแอป GitHub ของ OpenBot บนบัญชี/องค์กรที่เก็บ repo) · Discord bot · ช่องแจ้งเตือน (Slack ฯลฯ)
- ใส่ค่าลับลงที่เก็บคีย์ของ OpenBot (token GitHub · token บอท · คีย์ชำระเงิน) — **ห้ามวางในแชท**
- ให้สิทธิ์เครื่อง: SSH ไปเครื่อง prod/ทดสอบ (เพิ่ม public key ของเครื่อง OpenBot)
- อนุมัติกรอบ «เลขาอนุมัติแทน» และเวลารอบขึ้นเซิฟ (ขั้น 0)
- ขยายสิทธิ์ Access/Computer Use ของเอเจน (เฉพาะผู้ใช้ทำได้)
- เปิด routine ที่แตะเซิฟ (เตรียมรอบ/ขึ้นเซิฟ) หลังทดสอบผ่าน

## ข้อห้ามระหว่างตั้งทีม
- ไม่แตะเซิฟจริง · ไม่ส่งข้อความถึงผู้เล่น · ไม่ใส่ค่าลับในไฟล์/แชท
- ไม่คัดลอกข้อมูลผู้เล่นหรือ id/path ของทีมต้นแบบ
