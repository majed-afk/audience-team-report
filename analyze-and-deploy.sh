#!/bin/bash
# =============================================================
# Audience Team WhatsApp Performance Analysis & Auto-Deploy
# Runs every Thursday at 10:00 PM Makkah time (UTC+3)
# =============================================================

OUTPUTS_DIR="/Users/majedalkhudhayr/Desktop/outputs"
LOG_FILE="$OUTPUTS_DIR/automation.log"

echo "$(date '+%Y-%m-%d %H:%M:%S') - Starting Audience team analysis..." >> "$LOG_FILE"

# Run Claude Code with the analysis task
claude --print \
  --allowedTools "mcp__Claude_in_Chrome__*,Bash,Read,Write,Edit,Glob,Grep,WebFetch,TodoWrite" \
  "أنت مسؤول عن تحليل أداء فريق Audience الأسبوعي. قم بالتالي:

1. افتح واتساب ويب عبر Chrome (web.whatsapp.com)
2. ابحث عن جميع المجموعات التي تحتوي على كلمة 'Audience' أو 'audience'
3. لكل مجموعة، حلل:
   - عدد الرسائل خلال آخر أسبوع
   - سرعة الرد (هدف SLA: 30 دقيقة)
   - جودة التفاعل
   - الأعضاء النشطين
4. أنشئ تقرير HTML احترافي بنفس تنسيق الملف الموجود في $OUTPUTS_DIR/index.html
5. احفظ التقرير المحدّث في $OUTPUTS_DIR/index.html
6. بعد الحفظ، نفّذ أمر النشر: vercel --prod --yes --scope majeds-projects-09f5edc9

تأكد من تحديث التواريخ والبيانات في التقرير لتعكس الأسبوع الحالي." 2>> "$LOG_FILE"

echo "$(date '+%Y-%m-%d %H:%M:%S') - Analysis complete." >> "$LOG_FILE"
