/* ============================================================
   Car Assistance — interface language
   Two languages, no build step: every interface string lives in
   the dictionary below and every page marks its text with a
   data-i18n attribute. Adding a third language means adding one
   block to I18N (and one to DATA_I18N in i18n-data.js).
   ============================================================ */

const LANGS = ['ar', 'en'];
const DEFAULT_LANG = 'ar';
const LANG_KEY = 'ca_lang';

const I18N = {

  /* ---------------------------- English ---------------------------- */
  en: {
    'lang.name': 'English',
    'lang.other': 'العربية',
    'lang.switch': 'Switch to Arabic',
    'nav.home': 'Home',
    'nav.chat': 'Chat',
    'nav.emergency': 'Emergency',
    'nav.back': 'Back',
    'nav.faults': 'Faults',

    'app.name': 'Car Assistance',
    'app.vehicle': 'Mercedes-Benz B-Class · W245',

    'index.title': 'Car Assistance — Understand your Mercedes',
    'index.hero.title': 'Understand what<br>your Mercedes is<br>telling you.',
    'index.hero.body': 'Fault codes, symptoms and dashboard photos — explained and cited to documented repair guides. No mechanic knowledge required.',
    'index.fact.model': 'Model',
    'index.fact.production': 'Production',
    'index.fact.engines': 'Engines',
    'index.fact.platform': 'Platform',
    'index.fact.model.value': 'B-Class (W245)',
    'index.fact.engines.value': '{n} variants',
    'index.fact.platform.value': 'Sandwich floor, FWD',
    'index.search.label': 'Quick search · fault code',
    'index.search.placeholder': 'Search a code… e.g. P0300',
    'index.search.aria': 'Search fault codes',
    'index.hint': 'Type a code (like <b>P0300</b>), a system (like <b>brakes</b>) or a symptom — results appear here instantly.',
    'index.more': 'More ways to start a diagnosis',
    'index.entry.code': 'I know the fault code',
    'index.entry.code.sub': 'Use the quick search above — or browse the full W245 codebook.',
    'index.entry.symptom': 'I can describe the symptom',
    'index.entry.symptom.sub': 'Tell the assistant what the car is doing, in your own words.',
    'index.entry.photo': 'I have a photo of the warning',
    'index.entry.photo.sub': 'Upload a dashboard shot; the warning is read and mapped to a code.',
    'index.entry.emergency': 'Emergency',
    'index.entry.emergency.sub': 'One tap to a roadside-assistance call or WhatsApp.',
    'index.entry.specs': 'Technical specifications',
    'index.entry.specs.sub': 'Full B150 data — engine, fuel, dimensions, brakes.',
    'index.entry.garage': 'My garage',
    'index.entry.garage.sub': 'Sign in to save your W245',
    'index.vehicle.label': 'Demo vehicle · verified facts',
    'index.vehicle.body': 'Mercedes-Benz B-Class (W245), 2005–2011. Petrol M266 engines (B160–B200 Turbo), diesel OM640 CDI (B180/B200 CDI), B170 NGT. 5/6-speed manual or Autotronic CVT. ESP, ABS and traction control standard.',

    'codes.title': 'Fault Codes — Car Assistance',
    'codes.topbar': 'Fault Codes · W245',
    'codes.placeholder': 'Search fault codes… (e.g. P0300)',
    'codes.search.aria': 'Search fault codes',
    'codes.hint': 'Type a fault code (like <b>P0300</b>), a system (like <b>brakes</b>) or a symptom to search the documented W245 codebook.',
    'codes.filter.all': 'All',
    'codes.results': 'Search results · Mercedes-Benz B-Class (W245)',
    'codes.empty': 'No documented W245 code matches “{term}”.',

    'code.title': 'Fault Code — Car Assistance',
    'code.hero.label': 'Fault code',
    'code.banner.high': 'Safety-critical. Address this before further driving — the MAYDAY buttons below connect you to help.',
    'code.banner.medium': 'Driveable short-term; schedule a check soon.',
    'code.banner.low': 'Low urgency — safe to book a normal service visit.',
    'code.symptoms': 'Symptoms',
    'code.causes': 'Possible causes',
    'code.steps': 'Recommended steps',
    'code.source.note': '— every answer is cited to a retrieved document.',
    'code.danger.head': 'Safety warning',
    'code.danger.body': '<b>{name}</b> is flagged safety-critical for your {model}. Stop driving and get help now.',
    'code.call': 'Call MAYDAY (demo number)',
    'code.whatsapp': 'WhatsApp MAYDAY (demo number)',
    'code.workshop': 'Find nearest workshop',
    'code.back': 'Back to fault codes',
    'code.notfound.label': 'Not found',
    'code.notfound.body': 'No documented W245 code with this ID. <a href="codes.html">Browse the list</a>.',

    'chat.title': 'Diagnosis Chat — Car Assistance',
    'chat.topbar': 'Diagnosis Assistant',
    'chat.placeholder': 'Describe what the car is doing…',
    'chat.send': 'Send',
    'chat.attach': 'Attach a photo',
    'chat.chip.shake': 'Engine shakes at idle',
    'chat.chip.light': 'Check engine light is flashing',
    'chat.chip.crank': 'Long cranking before start',
    'chat.chip.blower': 'Blower only works on max speed',
    'chat.action.diagnosis': 'View diagnosis',
    'chat.action.workshop': 'Find workshop',
    'chat.action.emergency': 'Emergency',
    'chat.action.again': 'Try another symptom',
    'chat.sources': 'Knowledge-base excerpts · not a diagnosis',
    'chat.sources.lead': 'Model unavailable — the closest knowledge-base entries for your description:',
    'chat.danger': '<b>Safety warning.</b> This fault is flagged safety-critical. Stop driving and get help.',
    'chat.attach.name': '{file} · demo simulation — not analysed',
    'chat.attach.alt': 'Attached dashboard photo',
    'chat.demo.first': 'Demo simulation: no image analysis runs in this build. The following is a fixed example result — a <b>flashing engine-shaped warning lamp</b> with amber-to-red colouring.',
    'chat.demo.second': 'The detected lamp maps to a documented W245 fault code:<br><br><b>P0300</b> — {name} · severity <b>{sev}</b>.',
    'chat.demo.cite': 'SOURCE: W245 COMMON-FAULTS DIGEST · R-01',

    'photo.title': 'Photo Diagnosis — Car Assistance',
    'photo.topbar': 'Photo Diagnosis',
    'photo.drop.title': 'Tap to add a dashboard photo',
    'photo.drop.sub': 'Demo mode: a mock warning-light image is analysed by the vision pipeline.',
    'photo.reading': 'Reading dashboard… detecting warning lamps and text.',
    'photo.result.label': 'Vision result · mock VLM',
    'photo.result.title': 'Detected: flashing warning symbol',
    'photo.result.sub': 'Engine-shaped lamp · flashing · amber-to-red',
    'photo.result.body': 'Mapped to a documented W245 fault code. The vision result is passed to the diagnosis pipeline with the same source-citation rule as text.',
    'photo.linked': 'Linked diagnosis',
    'photo.workshop.sub': 'Six documented Cairo workshops, sorted by distance',
    'photo.retake': 'Analyse another photo',

    'mayday.title': 'MAYDAY — Car Assistance',
    'mayday.topbar': 'MAYDAY · Roadside Assistance',
    'mayday.hero': 'Get help now.',
    'mayday.body': 'If the diagnosis flagged brakes, steering or fuel as safety-critical, stop driving. The numbers below are demo placeholders for this coursework build — in an emergency call your local emergency number.',
    'mayday.call': 'Call MAYDAY — Roadside Assistance (demo number)',
    'mayday.whatsapp': 'WhatsApp MAYDAY (demo number)',
    'mayday.wait': 'While you wait',
    'mayday.workshops': 'Nearest workshops',
    'mayday.workshops.sub': 'Sorted by distance from the demo position',
    'mayday.codes': 'Browse fault codes',
    'mayday.codes.sub': 'Check severity before deciding to drive',

    'locator.title': 'Service Locator — Car Assistance',
    'locator.topbar': 'Service Locator',
    'locator.position': 'Downtown, Cairo (demo position)',
    'locator.note': 'Showing nearest workshops for {code} — call ahead and mention the code.',
    'locator.label': 'Nearest workshops · sorted by distance',
    'locator.body': 'Demo data: the workshops, ratings and phone numbers listed here are illustrative placeholders, not real businesses. Distances are computed from a mock position using the haversine formula.',
    'locator.km': '{km} km',

    'garage.title': 'My Garage — Car Assistance',
    'garage.topbar': 'My Garage',
    'garage.signout': 'Sign out',
    'garage.signedas': 'Signed in as',
    'garage.notsigned': 'not signed in',
    'garage.vehicles': 'Vehicles',
    'garage.loading': 'Loading…',
    'garage.signin.title': 'Sign in to view your garage',
    'garage.signin.sub': 'Create an account or sign in',
    'garage.add': 'Add your W245',
    'garage.year': 'Model year',
    'garage.engine': 'Engine',
    'garage.select': 'Select…',
    'garage.submit': 'Add to my garage',
    'garage.scope': 'Demo scope: Mercedes-Benz B-Class (W245) 2005–2011 — the seeded codebook matches this model.',
    'garage.err.notsigned': 'You are not signed in.',
    'garage.err.expired': 'Session expired — sign in again.',
    'garage.err.backend': 'Backend not configured — set localStorage["api_base"] (see README).',
    'garage.err.offline': 'Open the app over HTTP so the same-origin API can be reached.',
    'garage.err.load': 'Failed to load',
    'garage.err.save': 'Failed to save',
    'garage.empty': 'Garage empty — add your W245 below.',
    'garage.engine.unspecified': 'engine not specified',
    'garage.synced': '{n} vehicle(s) synced from the live database.',
    'garage.saved': 'Saved to your garage ✓',
    'garage.noapi': 'no API configured',
    'garage.account': 'account',

    'faults.title': 'Most common faults — Car Assistance',
    'faults.topbar': 'Most common faults · W245',
    'faults.hero.title': 'What actually goes wrong on a W245',
    'faults.hero.body': 'The faults owners report most, grouped by system. Each one opens the documented code where the codebook has one, or the assistant with the symptom already written in.',
    'faults.filter.all': 'All',
    'faults.group.engine': 'Engine',
    'faults.group.transmission': 'CVT and transmission',
    'faults.group.suspension': 'Suspension and steering',
    'faults.group.electrical': 'Electrical',
    'faults.group.body': 'Body and cabin',
    'faults.group.comfort': 'Comfort',
    'faults.count': '{n} faults',
    'faults.count.one': '1 fault',
    'faults.note': 'Grouped from the knowledge base. Every card cites its source on the code or chat screen it opens.',
    'faults.empty': 'The knowledge base did not load, so there is nothing to list here yet.',
    'index.entry.faults': 'Most common faults',
    'index.entry.faults.sub': 'What W245 owners report most, grouped by system.',
    'auth.title': 'Sign in — Car Assistance',
    'auth.signin': 'Sign in',
    'auth.signup': 'Create account',
    'auth.band.label': 'My garage',
    'auth.band.body': 'Sign in to save your W245 and get diagnoses linked to your car.',
    'auth.email': 'Email',
    'auth.password': 'Password',
    'auth.password.hint': 'Password (8+ characters)',
    'auth.name': 'Display name',
    'auth.email.ph': 'you@example.com',
    'auth.name.ph': 'e.g. Emam',
    'auth.backend.note': 'Accounts use the live backend (Supabase) on this same origin. When running locally with <b>npm start</b>, open the app from the local server so the API is reached automatically.',
    'auth.err.backend': 'Backend not configured — see the note below.',
    'auth.err.request': 'Request failed',

    'specs.title': 'Specifications — Car Assistance',
    'specs.topbar': 'Technical specifications',
    'specs.band': 'Vehicle facts',
    'specs.power': 'Power',
    'specs.torque': 'Torque',
    'specs.topspeed': 'Top speed',
    'specs.engine': 'Engine',
    'specs.fuel': 'Fuel',
    'specs.accel': '0–100 km/h',
    'specs.variants': 'W245 family variants',
    'specs.source': 'Source: ultimatespecs.com — Mercedes-Benz B-Class (W245) B150 (2005–2008).',

    'sev.HIGH': 'HIGH',
    'sev.MEDIUM': 'MEDIUM',
    'sev.LOW': 'LOW'
  },

  /* ---------------------------- Arabic ---------------------------- */
  ar: {
    'lang.name': 'العربية',
    'lang.other': 'English',
    'lang.switch': 'التبديل إلى الإنجليزية',
    'nav.home': 'الرئيسية',
    'nav.chat': 'المحادثة',
    'nav.emergency': 'طوارئ',
    'nav.back': 'رجوع',
    'nav.faults': 'الأعطال',

    'app.name': 'مساعد السيارة',
    'app.vehicle': 'مرسيدس-بنز الفئة B · W245',

    'index.title': 'مساعد السيارة — افهم ما تقوله لك سيارتك',
    'index.hero.title': 'افهم ما تقوله<br>لك سيارتك<br>المرسيدس.',
    'index.hero.body': 'أكواد الأعطال والأعراض وصور لوحة العدادات — مشروحة وموثّقة بأدلة صيانة منشورة. لا تحتاج خبرة ميكانيكية.',
    'index.fact.model': 'الموديل',
    'index.fact.production': 'سنوات الإنتاج',
    'index.fact.engines': 'المحركات',
    'index.fact.platform': 'قاعدة البناء',
    'index.fact.model.value': 'الفئة B (W245)',
    'index.fact.engines.value': '{n} نسخة',
    'index.fact.platform.value': 'أرضية ساندويتش · دفع أمامي',
    'index.search.label': 'بحث سريع · كود العطل',
    'index.search.placeholder': 'ابحث عن كود… مثل P0300',
    'index.search.aria': 'البحث في أكواد الأعطال',
    'index.hint': 'اكتب كودًا (مثل <b>P0300</b>) أو منظومة (مثل <b>الفرامل</b>) أو عَرَضًا — تظهر النتائج هنا فورًا.',
    'index.more': 'طرق أخرى لبدء التشخيص',
    'index.entry.code': 'أعرف كود العطل',
    'index.entry.code.sub': 'استخدم البحث السريع بالأعلى — أو تصفّح دليل أكواد W245 كاملًا.',
    'index.entry.symptom': 'أستطيع وصف العَرَض',
    'index.entry.symptom.sub': 'احكِ للمساعد ما تفعله السيارة بكلماتك.',
    'index.entry.photo': 'لديّ صورة لمبة التحذير',
    'index.entry.photo.sub': 'ارفع صورة لوحة العدادات، فيُقرأ التحذير ويُربط بكود العطل.',
    'index.entry.emergency': 'طوارئ',
    'index.entry.emergency.sub': 'لمسة واحدة للاتصال بالمساعدة على الطريق أو واتساب.',
    'index.entry.specs': 'المواصفات الفنية',
    'index.entry.specs.sub': 'بيانات B150 كاملة — المحرك والوقود والأبعاد والفرامل.',
    'index.entry.garage': 'الجراج',
    'index.entry.garage.sub': 'سجّل الدخول لحفظ سيارتك W245',
    'index.vehicle.label': 'سيارة العرض · حقائق موثّقة',
    'index.vehicle.body': 'مرسيدس-بنز الفئة B (W245) موديلات 2005–2011. محركات بنزين M266 (B160–B200 Turbo)، وديزل OM640 CDI (B180/B200 CDI)، وB170 NGT. ناقل حركة يدوي 5/6 سرعات أو أوتوماتيك CVT. أنظمة ESP وABS والتحكم في الجر قياسية.',

    'codes.title': 'أكواد الأعطال — مساعد السيارة',
    'codes.topbar': 'أكواد الأعطال · W245',
    'codes.placeholder': 'ابحث في أكواد الأعطال… (مثل P0300)',
    'codes.search.aria': 'البحث في أكواد الأعطال',
    'codes.hint': 'اكتب كود عطل (مثل <b>P0300</b>) أو منظومة (مثل <b>الفرامل</b>) أو عَرَضًا للبحث في دليل أكواد W245 الموثّق.',
    'codes.filter.all': 'الكل',
    'codes.results': 'نتائج البحث · مرسيدس-بنز الفئة B (W245)',
    'codes.empty': 'لا يوجد كود موثّق في W245 يطابق «{term}».',

    'code.title': 'كود العطل — مساعد السيارة',
    'code.hero.label': 'كود العطل',
    'code.banner.high': 'خطر على السلامة. عالِج هذا قبل مواصلة القيادة — أزرار الطوارئ بالأسفل توصلك بالمساعدة.',
    'code.banner.medium': 'يمكن القيادة لفترة قصيرة؛ احجز فحصًا قريبًا.',
    'code.banner.low': 'أولوية منخفضة — يمكن حجز زيارة صيانة عادية بأمان.',
    'code.symptoms': 'الأعراض',
    'code.causes': 'الأسباب المحتملة',
    'code.steps': 'الخطوات الموصى بها',
    'code.source.note': '— كل إجابة موثّقة بمستند مسترجَع.',
    'code.danger.head': 'تحذير سلامة',
    'code.danger.body': '<b>{name}</b> مصنّف خطرًا على السلامة في سيارتك {model}. أوقف القيادة واطلب المساعدة الآن.',
    'code.call': 'اتصل بالطوارئ (رقم تجريبي)',
    'code.whatsapp': 'واتساب الطوارئ (رقم تجريبي)',
    'code.workshop': 'ابحث عن أقرب ورشة',
    'code.back': 'العودة إلى أكواد الأعطال',
    'code.notfound.label': 'غير موجود',
    'code.notfound.body': 'لا يوجد كود موثّق في W245 بهذا المعرّف. <a href="codes.html">تصفّح القائمة</a>.',

    'chat.title': 'محادثة التشخيص — مساعد السيارة',
    'chat.topbar': 'مساعد التشخيص',
    'chat.placeholder': 'احكِ ما تفعله السيارة…',
    'chat.send': 'إرسال',
    'chat.attach': 'إرفاق صورة',
    'chat.chip.shake': 'المحرك يرتجّ في الوقوف',
    'chat.chip.light': 'لمبة المحرك تنور وتطفي',
    'chat.chip.crank': 'تأخير طويل قبل ما تدور',
    'chat.chip.blower': 'المروحة ما تشتغلش إلا على أعلى سرعة',
    'chat.action.diagnosis': 'اعرض التشخيص',
    'chat.action.workshop': 'ابحث عن ورشة',
    'chat.action.emergency': 'طوارئ',
    'chat.action.again': 'جرّب عَرَضًا آخر',
    'chat.sources': 'مقتطفات من قاعدة المعرفة · ليست تشخيصًا',
    'chat.sources.lead': 'النموذج غير متاح — دي أقرب مدخلات قاعدة المعرفة لوصفك:',
    'chat.danger': '<b>تحذير سلامة.</b> هذا العطل مصنّف خطرًا على السلامة. أوقف القيادة واطلب المساعدة.',
    'chat.attach.name': '{file} · محاكاة تجريبية — لم تُحلَّل',
    'chat.attach.alt': 'صورة لوحة عدادات مرفقة',
    'chat.demo.first': 'محاكاة تجريبية: لا يجري تحليل للصور في هذه النسخة. النتيجة التالية مثال ثابت — <b>لمبة تحذير بشكل المحرك</b> بإضاءة كهرمانية إلى حمراء.',
    'chat.demo.second': 'اللمبة المكتشفة تُربط بكود عطل موثّق في W245:<br><br><b>P0300</b> — {name} · الخطورة <b>{sev}</b>.',
    'chat.demo.cite': 'المصدر: ملخّص الأعطال الشائعة في W245 · R-01',

    'photo.title': 'تشخيص بالصورة — مساعد السيارة',
    'photo.topbar': 'تشخيص بالصورة',
    'photo.drop.title': 'اضغط لإضافة صورة لوحة العدادات',
    'photo.drop.sub': 'وضع تجريبي: تُحلَّل صورة محاكاة للمبة التحذير عبر مسار الرؤية.',
    'photo.reading': 'جارٍ قراءة لوحة العدادات… تحديد لمبات التحذير والنصوص.',
    'photo.result.label': 'نتيجة الرؤية · محاكاة',
    'photo.result.title': 'تم اكتشاف: رمز تحذير وامض',
    'photo.result.sub': 'لمبة بشكل المحرك · وامضة · من الكهرماني إلى الأحمر',
    'photo.result.body': 'مربوط بكود عطل موثّق في W245. تُمرَّر نتيجة الرؤية إلى مسار التشخيص بنفس قاعدة التوثيق بالمصدر المطبّقة على النص.',
    'photo.linked': 'التشخيص المرتبط',
    'photo.workshop.sub': 'ست ورش موثّقة في القاهرة، مرتبة حسب المسافة',
    'photo.retake': 'حلّل صورة أخرى',

    'mayday.title': 'طوارئ — مساعد السيارة',
    'mayday.topbar': 'طوارئ · المساعدة على الطريق',
    'mayday.hero': 'اطلب المساعدة الآن.',
    'mayday.body': 'إذا صنّف التشخيص الفرامل أو التوجيه أو الوقود كخطر على السلامة، فأوقف القيادة. الأرقام بالأسفل أرقام تجريبية لهذه النسخة الدراسية — في حالة الطوارئ اتصل برقم الطوارئ في بلدك.',
    'mayday.call': 'اتصل بالطوارئ — المساعدة على الطريق (رقم تجريبي)',
    'mayday.whatsapp': 'واتساب الطوارئ (رقم تجريبي)',
    'mayday.wait': 'في أثناء الانتظار',
    'mayday.workshops': 'أقرب الورش',
    'mayday.workshops.sub': 'مرتبة حسب المسافة من الموقع التجريبي',
    'mayday.codes': 'تصفّح أكواد الأعطال',
    'mayday.codes.sub': 'تحقّق من الخطورة قبل أن تقرر القيادة',

    'locator.title': 'دليل الورش — مساعد السيارة',
    'locator.topbar': 'دليل الورش',
    'locator.position': 'وسط البلد، القاهرة (موقع تجريبي)',
    'locator.note': 'عرض أقرب الورش لكود {code} — اتصل قبل الذهاب واذكر الكود.',
    'locator.label': 'أقرب الورش · مرتبة حسب المسافة',
    'locator.body': 'بيانات تجريبية: أسماء الورش والتقييمات وأرقام الهواتف هنا أمثلة توضيحية وليست أنشطة حقيقية. تُحسب المسافات من موقع تجريبي بمعادلة هافرساين.',
    'locator.km': '{km} كم',

    'garage.title': 'الجراج — مساعد السيارة',
    'garage.topbar': 'الجراج',
    'garage.signout': 'خروج',
    'garage.signedas': 'مسجّل الدخول باسم',
    'garage.notsigned': 'لم تسجّل الدخول',
    'garage.vehicles': 'السيارات',
    'garage.loading': 'جارٍ التحميل…',
    'garage.signin.title': 'سجّل الدخول لعرض الجراج',
    'garage.signin.sub': 'أنشئ حسابًا أو سجّل الدخول',
    'garage.add': 'أضف سيارتك W245',
    'garage.year': 'سنة الموديل',
    'garage.engine': 'المحرك',
    'garage.select': 'اختر…',
    'garage.submit': 'أضف إلى الجراج',
    'garage.scope': 'نطاق العرض التجريبي: مرسيدس-بنز الفئة B (W245) موديلات 2005–2011 — دليل الأكواد المضمّن يطابق هذا الموديل.',
    'garage.err.notsigned': 'لم تسجّل الدخول.',
    'garage.err.expired': 'انتهت الجلسة — سجّل الدخول من جديد.',
    'garage.err.backend': 'الخادم غير مهيّأ — اضبط localStorage["api_base"] (انظر README).',
    'garage.err.offline': 'افتح التطبيق عبر HTTP ليصل إلى الـ API على نفس النطاق.',
    'garage.err.load': 'تعذّر التحميل',
    'garage.err.save': 'تعذّر الحفظ',
    'garage.empty': 'الجراج فارغ — أضف سيارتك W245 بالأسفل.',
    'garage.engine.unspecified': 'المحرك غير محدّد',
    'garage.synced': 'تمت مزامنة {n} سيارة من قاعدة البيانات.',
    'garage.saved': 'تم الحفظ في الجراج ✓',
    'garage.noapi': 'لا يوجد خادم مهيّأ',
    'garage.account': 'حساب',

    'faults.title': 'أشهر الأعطال — مساعد السيارة',
    'faults.topbar': 'أشهر الأعطال · W245',
    'faults.hero.title': 'إيه اللي بيتعطل فعلاً في W245',
    'faults.hero.body': 'الأعطال اللي أصحاب العربية بيشتكوا منها أكتر، مرتبة حسب النظام. كل عطل بيفتح كود العطل الموثّق لو موجود، أو المحادثة ووصف العَرَض مكتوب فيها.',
    'faults.filter.all': 'الكل',
    'faults.group.engine': 'المحرك',
    'faults.group.transmission': 'الفتيس CVT',
    'faults.group.suspension': 'العفشة والدركسيون',
    'faults.group.electrical': 'الكهرباء',
    'faults.group.body': 'الهيكل والصالون',
    'faults.group.comfort': 'التكييف والكماليات',
    'faults.count': '{n} عطل',
    'faults.count.one': 'عطل واحد',
    'faults.count.few': '{n} أعطال',
    'faults.note': 'مجمّعة من قاعدة المعرفة، وكل عطل بيذكر مصدره في صفحة الكود أو المحادثة اللي بيفتحها.',
    'faults.empty': 'قاعدة المعرفة ما اتحمّلتش، فمافيش قائمة تتعرض دلوقتي.',
    'index.entry.faults': 'أشهر الأعطال',
    'index.entry.faults.sub': 'أكتر الأعطال اللي أصحاب W245 بيشتكوا منها، مرتبة حسب النظام.',
    'auth.title': 'تسجيل الدخول — مساعد السيارة',
    'auth.signin': 'تسجيل الدخول',
    'auth.signup': 'إنشاء حساب',
    'auth.band.label': 'الجراج',
    'auth.band.body': 'سجّل الدخول لحفظ سيارتك W245 وربط التشخيص بها.',
    'auth.email': 'البريد الإلكتروني',
    'auth.password': 'كلمة المرور',
    'auth.password.hint': 'كلمة المرور (8 أحرف على الأقل)',
    'auth.name': 'الاسم الظاهر',
    'auth.email.ph': 'البريد الإلكتروني',
    'auth.name.ph': 'مثال: إمام',
    'auth.backend.note': 'الحسابات تعمل على الخادم الفعلي (Supabase) على نفس النطاق. عند التشغيل محليًا بالأمر <b>npm start</b>، افتح التطبيق من الخادم المحلي ليصل إلى الـ API تلقائيًا.',
    'auth.err.backend': 'الخادم غير مهيّأ — انظر الملاحظة بالأسفل.',
    'auth.err.request': 'فشل الطلب',

    'specs.title': 'المواصفات — مساعد السيارة',
    'specs.topbar': 'المواصفات الفنية',
    'specs.band': 'حقائق السيارة',
    'specs.power': 'القدرة',
    'specs.torque': 'العزم',
    'specs.topspeed': 'السرعة القصوى',
    'specs.engine': 'المحرك',
    'specs.fuel': 'الوقود',
    'specs.accel': 'من 0 إلى 100 كم/س',
    'specs.variants': 'نسخ عائلة W245',
    'specs.source': 'المصدر: ultimatespecs.com — مرسيدس-بنز الفئة B (W245) B150 (2005–2008).',

    'sev.HIGH': 'خطر',
    'sev.MEDIUM': 'متوسط',
    'sev.LOW': 'منخفض'
  }
};

/* ---------------------------------------------------------------- */

function currentLang() {
  const saved = localStorage.getItem(LANG_KEY);
  return LANGS.includes(saved) ? saved : DEFAULT_LANG;
}

function isRTL() {
  return currentLang() === 'ar';
}

/* Look up an interface string and fill {placeholders}. */
function t(key, vars) {
  const table = I18N[currentLang()] || I18N.en;
  let s = table[key];
  if (s === undefined) s = I18N.en[key];
  if (s === undefined) return key;
  if (vars) {
    Object.keys(vars).forEach(k => { s = s.split('{' + k + '}').join(vars[k]); });
  }
  return s;
}

/* Apply the dictionary to one element tree. Text nodes keep their markup
   where a translation needs it (data-i18n-html). */
function applyI18n(root) {
  const scope = root || document;
  scope.querySelectorAll('[data-i18n]').forEach(el => {
    el.textContent = t(el.getAttribute('data-i18n'));
  });
  scope.querySelectorAll('[data-i18n-html]').forEach(el => {
    el.innerHTML = t(el.getAttribute('data-i18n-html'));
  });
  scope.querySelectorAll('[data-i18n-ph]').forEach(el => {
    el.setAttribute('placeholder', t(el.getAttribute('data-i18n-ph')));
  });
  scope.querySelectorAll('[data-i18n-aria]').forEach(el => {
    el.setAttribute('aria-label', t(el.getAttribute('data-i18n-aria')));
  });
  scope.querySelectorAll('[data-i18n-title]').forEach(el => {
    el.setAttribute('title', t(el.getAttribute('data-i18n-title')));
  });
}

/* Direction, language attribute and the toggle label. */
function applyDirection() {
  const html = document.documentElement;
  html.lang = currentLang();
  html.dir = isRTL() ? 'rtl' : 'ltr';
  document.querySelectorAll('[data-lang-toggle]').forEach(btn => {
    btn.textContent = t('lang.other');
    btn.setAttribute('aria-label', t('lang.switch'));
    btn.setAttribute('lang', currentLang() === 'ar' ? 'en' : 'ar');
  });
}

/* Switching reloads the page: every string, including the ones the page
   scripts render from data, is then built once in the new language. */
function setLang(next) {
  if (!LANGS.includes(next) || next === currentLang()) return;
  localStorage.setItem(LANG_KEY, next);
  location.reload();
}

function toggleLang() {
  setLang(currentLang() === 'ar' ? 'en' : 'ar');
}

document.addEventListener('DOMContentLoaded', () => {
  applyDirection();
  applyI18n(document);
  document.querySelectorAll('[data-lang-toggle]').forEach(btn => {
    btn.addEventListener('click', toggleLang);
  });
});
