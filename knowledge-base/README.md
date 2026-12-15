# RAG & Fault Data — المعرفة المصدرية (W245)

بعد التصفية والتنظيف، هذا المجلد هو مصدر المعرفة المنظم لتغذية RAG وقاعدة البيانات.

## الملفات النظيفة (الفعّالة)

| ملف | المحتوى | العدد |
|---|---|---|
| `fault_codes.json` | دليل أكواد الأعطال (كود · نظام · EN/AR · نصيحة · أفضل نوع · الإجراء) | 57 كود فريد |
| `knowledge.json` | معرفة إصلاح منظمة: فيوزات · فتيس CVT · تكييف · حساسات · ابواب · زيوت · فلاتر… | 121 عنصر |

### مخطط `fault_codes.json`
```json
{ "code": "P0100", "system": "محرك M266", "en": "...", "ar": "...",
  "tip": "...", "best_type": "Bosch / Mercedes OE", "action": "..." }
```

### مخطط `knowledge.json`
```json
{ "id": "...", "category": "...", "q": "...", "q_variants": ["..."],
  "a": "...", "fault_codes": ["P0100"]?, "parts": { "no"?, "recommended"? }?,
  "critical_tip"?, "danger"?, "torque_spec"?, "source"? }
```
(الحقول بـ `?` اختيارية؛ عناصر الفيوزات تحمل `fuses: [{fuse_no, amp, func_en, func_ar, location}]`)

## الاستخدام في المشروع

- **قاعدة البيانات:** أكواد `fault_codes.json` الـ57 الفريدة جزء من كتاب الأكواد الكامل (104 كود) في بذور `database/02-seed-w245.sql` والبيانات المدمجة؛
  `knowledge.json` يغذي جدول `kb_chunks` في مسار `api/ingest.js`.
- **الشات/RAG:** `q_variants` موجودة لتدريب المطابقة الكلماتية (keyword fallback) قبل تفعيل pgvector.

