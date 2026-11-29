# PR · head SHA · merge

1. ผู้เขียนเปิด PR เข้าสาขา integration · ส่ง **PR # + head SHA เต็ม + ผลเทส + จุดคล้าย** · เช็ก head บน GitHub ก่อนส่ง (`gh api repos/<repo>/pulls/<n> --jq .head.sha`)
2. **หลังส่งตรวจ ผู้เขียนห้าม push เพิ่ม** · ต้องแก้ = ประกาศในห้อง + ผู้ตรวจตรวจ head ใหม่ · แก้หลัง merge = PR ใหม่
3. Code Reviewer ลงท้ายทุกผล: `พร้อม merge · head <SHA เต็ม>` หรือ `มีรอบแก้ตามมา`
4. Release Manager ก่อน merge: ผลตรวจล่าสุด = «พร้อม merge» + head ที่ผ่าน · head ของ PR = head ที่ผ่าน · merge ด้วย `gh pr merge --match-head-commit <SHA>` · เทียบ diff merge = diff PR · หลัง merge เช็กไม่มี commit ใหม่บน branch
5. หลาย PR แก้ไฟล์/มอดเดียวกัน → merge ตัวแรกแล้ว rebase + relock ตัวที่เหลือ
6. ห้าม push ตรงสาขาหลัก · ห้าม force-push สาขาที่คนอื่นใช้ · ต่อคำสั่ง git ที่ขึ้นต่อกันด้วย `&&`

เหตุ: ทีมต้นแบบมี commit ตกหล่น 3 ครั้งในวันเดียว เพราะผู้เขียน push เพิ่มหลังขอ merge แล้ว merge ล็อก head เดิม ([../lessons.md](../lessons.md))
