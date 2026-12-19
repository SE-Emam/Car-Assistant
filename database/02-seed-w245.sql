-- ============================================================
-- Car Assistance — seed (02-seed-w245.sql)
-- Mercedes-Benz B-Class (W245) 2005–2011 · verified public data
-- Run AFTER 01-schema.sql
-- ============================================================

-- ---------- fault codes (~24, W245-documented patterns) ----------
insert into fault_codes (code, name, system, severity, symptoms, causes, dangerous, make, model_scope) values
('P0300','Random/Multiple Cylinder Misfire Detected','Ignition / Engine','HIGH',
 '["Rough idle and vibration","Flashing malfunction indicator lamp","Loss of power under load","Fuel smell from exhaust"]',
 '["Worn spark plugs or ignition coils (M266 engines)","Vacuum leak in intake tract","Low fuel pressure","Sticking manifold flap (common on W245 petrol)"]',
 true,'mercedes-benz','W245'),
('P0171','System Too Lean (Bank 1)','Fuel & Air Metering','MEDIUM',
 '["Hesitation on cold start","High long-term fuel trim values","Occasional lean-mixture misfire"]',
 '["Vacuum leak (intake boot, PCV hose)","Dirty MAF sensor (P0101 companion)","Weak fuel pump or clogged filter"]',
 false,'mercedes-benz','W245'),
('P0101','MAF Sensor Circuit Range/Performance','Fuel & Air Metering','MEDIUM',
 '["Jerky acceleration","Hesitation on throttle tip-in","CVT shift quality complaints"]',
 '["Contaminated MAF hot film","Torn intake boot after MAF","Wiring/connector corrosion"]',
 false,'mercedes-benz','W245'),
('P0128','Coolant Thermostat (Below Regulating Temperature)','Cooling System','LOW',
 '["Engine never reaches 90°C","Weak cabin heating","Higher fuel consumption"]',
 '["Thermostat stuck open (classic M266 wear item)","Low coolant","Coolant temperature sensor drift"]',
 false,'mercedes-benz','W245'),
('P0410','Secondary Air Injection System Malfunction','Emissions','LOW',
 '["Code appears on cold starts","Occasional cold-start roughness","Malfunction lamp with no driveability loss"]',
 '["Failed secondary air pump","Stuck check valve (moisture corrosion)","Blocked or cracked air hoses"]',
 false,'mercedes-benz','W245'),
('P2004','Intake Manifold Runner Control Stuck Open','Fuel & Air Metering','MEDIUM',
 '["Check-engine lamp with rough idle","Loss of low-end torque","Rattling from intake manifold"]',
 '["Sticking manifold swirl/flap actuator (known M266 issue)","Carbon build-up on flap linkage","Failed actuator motor"]',
 false,'mercedes-benz','W245'),
('P0670','Glow Plug Control Module (Cylinder 1-4)','Diesel Starting','MEDIUM',
 '["Long cranking on cold diesel starts","White smoke at start","Glow-plug lamp flashing"]',
 '["Failed glow plug control module (OM640)","Open-circuit glow plug harness"]',
 false,'mercedes-benz','W245'),
('P0671','Cylinder 1 Glow Plug Circuit','Diesel Starting','LOW',
 '["Slightly longer cold start","Single-cylinder glow fault logged"]','["Failed cylinder-1 glow plug","Corroded connector at the plug"]',
 false,'mercedes-benz','W245'),
('P0672','Cylinder 2 Glow Plug Circuit','Diesel Starting','LOW',
 '["Extended cranking in cold weather"]','["Failed cylinder-2 glow plug"]',
 false,'mercedes-benz','W245'),
('P0673','Cylinder 3 Glow Plug Circuit','Diesel Starting','LOW',
 '["Extended cranking in cold weather"]','["Failed cylinder-3 glow plug"]',
 false,'mercedes-benz','W245'),
('P0674','Cylinder 4 Glow Plug Circuit','Diesel Starting','LOW',
 '["Extended cranking in cold weather"]','["Failed cylinder-4 glow plug"]',
 false,'mercedes-benz','W245'),
('C1095','Steering Angle Sensor Implausible Signal','ESP / Steering','HIGH',
 '["ESP/ABS warning lamps on","ESP intervenes unnecessarily","Steering wheel off-centre reading"]',
 '["Steering angle sensor out of calibration (known W245 issue after battery disconnect)","Clockspring fault"]',
 true,'mercedes-benz','W245'),
('C1201','ESP Hydraulic Unit Malfunction','ESP / Brakes','HIGH',
 '["ABS/ESP lamps on together","Pedal feedback abnormal"]',
 '["Hydraulic unit internal fault","Low brake fluid"]',
 true,'mercedes-benz','W245'),
('B1048','Blower Motor Resistor (Air Conditioning)','HVAC','LOW',
 '["Blower works only on highest speed","No blower at all","Intermittent cabin airflow"]',
 '["Failed blower resistor pack (very common W245 fault)","Worn blower motor brushes"]',
 false,'mercedes-benz','W245'),
('B1104','Battery / SAM Control Module Fault','Electrical','MEDIUM',
 '["Random electrical glitches","Battery warning","Slow cranking after short trips"]',
 '["Weak or aged auxiliary battery","SAM module corroded connectors","Parasitic drain"]',
 false,'mercedes-benz','W245'),
('P0562','System Voltage Low','Electrical','MEDIUM',
 '["Dim lights at idle","Multiple warning lamps at once","Hard starts"]',
 '["Ageing battery (common after 5+ years)","Alternator undercharging","Corroded ground strap"]',
 false,'mercedes-benz','W245'),
('P0501','Vehicle Speed Sensor Range/Performance','Transmission','MEDIUM',
 '["Speedometer erratic","CVT holds gears oddly","Cruise control inoperative"]',
 '["Wheel speed sensor fault","Wiring to ABS unit"]',
 false,'mercedes-benz','W245'),
('P0700','Transmission Control System (Autotronic CVT)','Transmission','MEDIUM',
 '["CVT jerks or flares","Limp-home mode","Gear indicator flashing"]',
 '["CVT fluid degradation (needs dedicated CVT fluid)","Valve body wear","Overheating CVT"]',
 false,'mercedes-benz','W245'),
('P0030','HO2S Heater Control Circuit (Bank 1 Sensor 1)','Emissions','LOW',
 '["Fuel consumption up","Lean/rich codes following"]',
 '["Failed oxygen sensor heater element","Wiring fault at sensor"]',
 false,'mercedes-benz','W245'),
('P0016','Crankshaft/Camshaft Position Correlation','Engine Timing','HIGH',
 '["Hard start or no start","Rattling at front of engine","Limp mode"]',
 '["Stretched timing chain (M266 high mileage)","Failed camshaft adjuster","Crank/cam sensor drift"]',
 true,'mercedes-benz','W245'),
('P0234','Turbocharger Overboost Condition (B200 Turbo)','Boost Control','MEDIUM',
 '["Limp mode under hard acceleration","Whistling from charge pipes"]',
 '["Stuck wastegate actuator","Leaking charge pipe (B200 Turbo)","Boost pressure sensor drift"]',
 false,'mercedes-benz','W245'),
('P0401','EGR Flow Insufficient (OM640 CDI)','Emissions','LOW',
 '["Rough diesel idle","Lamp on with no power loss"]',
 '["Carbon-clogged EGR valve (diesel-typical)","Blocked EGR passage"]',
 false,'mercedes-benz','W245'),
('P0442','EVAP System Small Leak Detected','Emissions','LOW',
 '["Fuel smell occasionally","Lamp on after refuelling"]',
 '["Loose or worn fuel filler cap","Cracked EVAP hose","Failed purge valve"]',
 false,'mercedes-benz','W245'),
('P0011','Camshaft Position - Timing Over-Advanced (Bank 1)','Engine Timing','MEDIUM',
 '["Cold-start rattle","Slight power loss"]',
 '["Camshaft adjuster sticking (M266)","Low or degraded engine oil"]',
 false,'mercedes-benz','W245'),
('U0100','Lost Communication With ECM/PCM','Network / CAN','HIGH',
 '["Multiple warning lamps","No-start condition","Random module dropouts"]',
 '["CAN bus wiring fault","Corroded SAM/can connector","Low system voltage collapsing the bus"]',
 true,'mercedes-benz','W245');

-- ---------- repair guides (~10) ----------
insert into repair_guides (fault_code_id, title, steps, source_ref, verified)
select f.id, g.title, g.steps::jsonb, g.ref, true
from (values
  ('P0300','Misfire diagnosis — W245 petrol (M266)',
   '["Read the freeze frame to identify which cylinder(s) misfired.","Inspect and, if due, replace spark plugs (NGK/Bosch spec for M266).","Swap the suspect ignition coil with another cylinder; see if the misfire follows it.","Inspect vacuum hoses and the intake manifold flap for leaks or sticking.","Clear the code and re-test drive; if it returns, check fuel pressure."]',
   'R-01 · W245 common-faults digest'),
  ('P0171','Lean mixture — air/vacuum check',
   '["Visually inspect intake boot and all vacuum hoses for cracks (heat-brittle on older W245).","Clean the MAF sensor with dedicated cleaner; compare MAF reading with spec.","Check long-term fuel trim at idle and at 2500 rpm (lean at both = delivery; lean at idle only = vacuum).","If trims normalise after a smoke test, repair the leaking hose and re-test."]',
   'R-02 · Fuel & air metering digest'),
  ('P0101','MAF sensor service — W245',
   '["Inspect the intake duct between MAF and throttle for tears.","Clean the MAF hot film with MAF-safe cleaner; never touch the film.","Compare live MAF g/s at idle against factory spec; replace if far off.","Clear codes and verify fuel trims return to ±5%."]',
   'R-02 · Fuel & air metering digest'),
  ('P0128','Thermostat replacement',
   '["Confirm with live data: coolant stuck below 80°C after 15 min of driving.","Drain coolant and replace the thermostat with gasket.","Refill and bleed the cooling system per W245 procedure.","Verify 87–95°C reached and held on a test drive."]',
   'R-03 · Cooling system digest'),
  ('P0410','Secondary air system check',
   '["Listen for the pump running 20–60 s after a cold start.","Inspect the combination valve for moisture corrosion (common failure).","Test pump output and hoses for blockage.","Replace the failed pump or valve; clear code and re-test cold start."]',
   'R-04 · Emissions digest'),
  ('P2004','Intake manifold flap service',
   '["Access the manifold flap linkage; check for free movement and carbon deposits.","Clean the flap and linkage; verify the actuator rod moves freely.","If the actuator motor is dead, replace the flap unit.","Clear codes and confirm the flap cycles on a live-data test."]',
   'R-05 · Manifold & induction digest'),
  ('P0670','Glow plug module — OM640 CDI',
   '["Measure glow plug resistance at the module connector (spec ~0.5–2 Ω).","Test module output during a cold start.","Replace the failed module or harness section.","Verify quick cold start after replacement."]',
   'R-06 · Diesel starting digest'),
  ('C1095','Steering angle sensor calibration',
   '["Perform the documented steering-angle zero calibration with the car on level ground.","Turn the steering lock-to-lock and back to centre per the procedure.","Clear codes; ESP/ABS lamps should extinguish.","If signals remain implausible, inspect the clockspring before replacing the sensor."]',
   'R-07 · ESP & chassis electronics digest'),
  ('B1048','Blower resistor replacement',
   '["Remove the passenger-side under-dash trim for resistor access.","Unplug and test the resistor pack; replace if open on any stage.","Check the blower motor brushes while the unit is exposed.","Reassemble and verify all blower speeds."]',
   'R-08 · HVAC & comfort digest'),
  ('P0562','Charging system diagnosis',
   '["Measure resting battery voltage (≥ 12.4 V healthy).","Measure charging voltage at idle: 13.8–14.6 V expected.","Inspect and clean the engine ground strap.","Replace the battery or alternator per findings."]',
   'R-09 · Electrical & SAM digest'),
  ('P0700','Autotronic CVT health check',
   '["Read the transmission control unit sub-codes (P0700 is a pointer).","Check CVT fluid level and condition; use only the specified fluid.","If fluid is degraded, service it and re-test.","Persistent sub-codes require a transmission specialist evaluation."]',
   'R-10 · Transmission & driveline digest'),
  ('U0100','CAN communication diagnosis',
   '["Test battery and charging system first — low voltage mimics bus faults.","Inspect CAN harness under the dash and at the SAM for corrosion or chafe.","Professional network diagnosis required if wiring checks clean."]',
   'R-09 · Electrical & SAM digest')
) as g(code, title, steps, ref)
join fault_codes f on f.code = g.code;

-- ---------- knowledge-base chunks (vector store; embeddings added by the RAG pipeline) ----------
-- Insert text chunks with zero vectors as placeholders; the LangChain.js ingestion job
-- replaces each placeholder vector with a real 768-dim embedding from the free embedding API.
insert into kb_chunks (guide_id, chunk_text, embedding, metadata)
select r.id, r.title || ' — ' || (r.steps->>0), '[0,0]'::vector(768),
  jsonb_build_object('code', f.code, 'system', f.system, 'severity', f.severity,
                     'make', 'mercedes-benz', 'model_scope', 'W245')
from repair_guides r
join fault_codes f on f.id = r.fault_code_id;

-- ---------- workshops (Cairo, mock demo data) ----------
insert into workshops (name, area, lat, lng, phone, whatsapp, rating, specialty) values
('El-Nasr Auto Service — Nasr City','Nasr City, Cairo',30.0566,31.3300,'+201001112233','+201001112233',4.6,'Mercedes specialist · engine & electrical'),
('Mansour Mercedes Service — Mohandiseen','Mohandiseen, Giza',30.0444,31.2000,'+201002223344','+201002223344',4.8,'Mercedes dealer-grade diagnostics'),
('AutoFix Downtown — Tahrir','Downtown, Cairo',30.0444,31.2357,'+201003334455','+201003334455',4.3,'General European cars · quick diagnostics'),
('Shoubra Motor Care','Shoubra, Cairo',30.0900,31.2460,'+201004445566','+201004445566',4.1,'Brakes & suspension · same-day service'),
('Nasr City Diesel Center','Heliopolis, Cairo',30.0908,31.3400,'+201005556677','+201005556677',4.5,'Diesel (OM640) · glow plugs & injectors'),
('Giza Motors — Dokki','Dokki, Giza',30.0330,31.2160,'+201006667788','+201006667788',4.4,'Transmission (CVT) & general repair');

-- ---------- MAYDAY emergency contacts ----------
insert into emergency_contacts (label, phone, whatsapp, active) values
('Roadside Assistance (MAYDAY)','+201234567890','+201234567890',true);


-- ============================================================
-- >>> knowledge-base supplement (generated by scripts/sync-sql.js — run: npm run sync-sql. Do not edit by hand.)

-- 79 supplementary fault codes from the cleaned knowledge-base corpus (total codebook: 104)
insert into fault_codes (code, name, system, severity, symptoms, causes, dangerous, make, model_scope) values
('P0100','Mass Air Flow Circuit Malfunction','محرك M266','MEDIUM',
 '["دائرة حساس الهواء"]',
 '["نضف حساس MAF بمنظف الكترونيات، شيك فلتر هواء"]',
false,'mercedes-benz','W245'),
('P0170','Fuel Trim Malfunction Bank1','محرك M266','MEDIUM',
 '["خليط بنزين/هواء مش مظبوط"]',
 '["شيك تسريب هواء، حساس شكمان، رشاشات"]',
false,'mercedes-benz','W245'),
('P0172','System Too Rich Bank1','محرك M266','MEDIUM',
 '["خليط غني"]',
 '["رشاش بيسيل، حساس MAF بايظ"]',
false,'mercedes-benz','W245'),
('P0301','Cylinder 1-4 Misfire','محرك M266','HIGH',
 '["تقطيع سلندر محدد"]',
 '["بوجيه، موبينة، رشاش نفس السلندر"]',
true,'mercedes-benz','W245'),
('P0302','Cylinder 1-4 Misfire','محرك M266','HIGH',
 '["تقطيع سلندر محدد"]',
 '["بوجيه، موبينة، رشاش نفس السلندر"]',
true,'mercedes-benz','W245'),
('P0303','Cylinder 1-4 Misfire','محرك M266','HIGH',
 '["تقطيع سلندر محدد"]',
 '["بوجيه، موبينة، رشاش نفس السلندر"]',
true,'mercedes-benz','W245'),
('P0304','Cylinder 1-4 Misfire','محرك M266','HIGH',
 '["تقطيع سلندر محدد"]',
 '["بوجيه، موبينة، رشاش نفس السلندر"]',
true,'mercedes-benz','W245'),
('P0335','Crankshaft Position Sensor A Circuit','محرك M266','MEDIUM',
 '["حساس الكرنك"]',
 '["العربية بتبطل فجأة - حساس خلف الموتور A0031532828"]',
false,'mercedes-benz','W245'),
('P0340','Camshaft Position Sensor A Circuit Bank1','محرك M266','MEDIUM',
 '["حساس الكامة"]',
 '["مارش طويل ومش بيعدي 3000 لفة"]',
false,'mercedes-benz','W245'),
('P0420','Catalyst Efficiency Below Threshold Bank1','محرك M266','MEDIUM',
 '["كفاءة علبة بيئة ضعيفة"]',
 '["بنزين وحش، علبة مسدودة، حساس شكمان خلفي"]',
false,'mercedes-benz','W245'),
('P0430','Catalyst Efficiency Bank2','محرك M266','MEDIUM',
 '["علبة بيئة بنك2"]',
 '["نفسه"]',
false,'mercedes-benz','W245'),
('P0446','Evap Vent Control Circuit','محرك M266','MEDIUM',
 '["بلف بخار بنزين"]',
 '["علبة كانستر، بلف EVAP"]',
false,'mercedes-benz','W245'),
('P0500','Vehicle Speed Sensor','محرك M266','MEDIUM',
 '["حساس سرعة العربية"]',
 '["عداد سرعة بيرقص"]',
false,'mercedes-benz','W245'),
('P0560','System Voltage Low/High','محرك M266','MEDIUM',
 '["فولت بطارية ضعيف/عالي"]',
 '["بطارية، دينامو"]',
false,'mercedes-benz','W245'),
('P0561','System Voltage Low/High','محرك M266','MEDIUM',
 '["فولت بطارية ضعيف/عالي"]',
 '["بطارية، دينامو"]',
false,'mercedes-benz','W245'),
('P0563','System Voltage Low/High','محرك M266','MEDIUM',
 '["فولت بطارية ضعيف/عالي"]',
 '["بطارية، دينامو"]',
false,'mercedes-benz','W245'),
('P0600','Internal Control Module Memory Error','محرك M266','MEDIUM',
 '["ذاكرة كنترول داخلية"]',
 '["كنترول موتور، محتاج برمجة او تغيير"]',
false,'mercedes-benz','W245'),
('P0601','Internal Control Module Memory Error','محرك M266','MEDIUM',
 '["ذاكرة كنترول داخلية"]',
 '["كنترول موتور، محتاج برمجة او تغيير"]',
false,'mercedes-benz','W245'),
('P0602','Internal Control Module Memory Error','محرك M266','MEDIUM',
 '["ذاكرة كنترول داخلية"]',
 '["كنترول موتور، محتاج برمجة او تغيير"]',
false,'mercedes-benz','W245'),
('P0603','Internal Control Module Memory Error','محرك M266','MEDIUM',
 '["ذاكرة كنترول داخلية"]',
 '["كنترول موتور، محتاج برمجة او تغيير"]',
false,'mercedes-benz','W245'),
('P0604','Internal Control Module Memory Error','محرك M266','MEDIUM',
 '["ذاكرة كنترول داخلية"]',
 '["كنترول موتور، محتاج برمجة او تغيير"]',
false,'mercedes-benz','W245'),
('P0605','Internal Control Module Memory Error','محرك M266','MEDIUM',
 '["ذاكرة كنترول داخلية"]',
 '["كنترول موتور، محتاج برمجة او تغيير"]',
false,'mercedes-benz','W245'),
('P0606','Internal Control Module Memory Error','محرك M266','MEDIUM',
 '["ذاكرة كنترول داخلية"]',
 '["كنترول موتور، محتاج برمجة او تغيير"]',
false,'mercedes-benz','W245'),
('P0705','Transmission Range Sensor Implausible','فتيس CVT 722.8 / ESM','LOW',
 '["اشارة عصا الفتيس غير منطقية"]',
 '["عصا فتيس N15/5 ESM"]',
false,'mercedes-benz','W245'),
('P0706','Transmission Range Sensor Implausible','فتيس CVT 722.8 / ESM','LOW',
 '["اشارة عصا الفتيس غير منطقية"]',
 '["عصا فتيس N15/5 ESM"]',
false,'mercedes-benz','W245'),
('P0710','Transmission Fluid Temp Sensor','فتيس CVT 722.8 / ESM','LOW',
 '["حساس حرارة زيت فتيس"]',
 '["فيشة فتيس، زيت ناقص"]',
false,'mercedes-benz','W245'),
('P0711','Transmission Fluid Temp Sensor','فتيس CVT 722.8 / ESM','LOW',
 '["حساس حرارة زيت فتيس"]',
 '["فيشة فتيس، زيت ناقص"]',
false,'mercedes-benz','W245'),
('P0712','Transmission Fluid Temp Sensor','فتيس CVT 722.8 / ESM','LOW',
 '["حساس حرارة زيت فتيس"]',
 '["فيشة فتيس، زيت ناقص"]',
false,'mercedes-benz','W245'),
('P0713','Transmission Fluid Temp Sensor','فتيس CVT 722.8 / ESM','LOW',
 '["حساس حرارة زيت فتيس"]',
 '["فيشة فتيس، زيت ناقص"]',
false,'mercedes-benz','W245'),
('P0714','Transmission Fluid Temp Sensor','فتيس CVT 722.8 / ESM','LOW',
 '["حساس حرارة زيت فتيس"]',
 '["فيشة فتيس، زيت ناقص"]',
false,'mercedes-benz','W245'),
('P0715','Input/Turbine Speed Sensor','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة دخل"]',
 '["Y3/9b3 / Y3/9b4"]',
false,'mercedes-benz','W245'),
('P0716','Input/Turbine Speed Sensor','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة دخل"]',
 '["Y3/9b3 / Y3/9b4"]',
false,'mercedes-benz','W245'),
('P0717','Input/Turbine Speed Sensor','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة دخل"]',
 '["Y3/9b3 / Y3/9b4"]',
false,'mercedes-benz','W245'),
('P0718','Input/Turbine Speed Sensor','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة دخل"]',
 '["Y3/9b3 / Y3/9b4"]',
false,'mercedes-benz','W245'),
('P0720','Output Speed Sensor Circuit','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة خرج Y3/9b5"]',
 '["اشهر كود W245 CVT - لحام بارد بوردة"]',
false,'mercedes-benz','W245'),
('P0721','Output Speed Sensor Circuit','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة خرج Y3/9b5"]',
 '["اشهر كود W245 CVT - لحام بارد بوردة"]',
false,'mercedes-benz','W245'),
('P0722','Output Speed Sensor Circuit','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة خرج Y3/9b5"]',
 '["اشهر كود W245 CVT - لحام بارد بوردة"]',
false,'mercedes-benz','W245'),
('P0723','Output Speed Sensor Circuit','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة خرج Y3/9b5"]',
 '["اشهر كود W245 CVT - لحام بارد بوردة"]',
false,'mercedes-benz','W245'),
('P0730','Incorrect Gear Ratio','فتيس CVT 722.8 / ESM','MEDIUM',
 '["نسبة تعشيق غلط"]',
 '["جنزير CVT متآكل او بوردة"]',
false,'mercedes-benz','W245'),
('P0746-P0796','Pressure Control Solenoid Performance','فتيس CVT 722.8 / ESM','MEDIUM',
 '["بلف ضغط زيت فتيس"]',
 '["فلتر مسدود، بوردة"]',
false,'mercedes-benz','W245'),
('P0793','Intermediate Shaft Speed Sensor','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة وسيط Y3/9b4"]',
 '["نفس عيب P0720"]',
false,'mercedes-benz','W245'),
('P0794','Intermediate Shaft Speed Sensor','فتيس CVT 722.8 / ESM','MEDIUM',
 '["حساس سرعة وسيط Y3/9b4"]',
 '["نفس عيب P0720"]',
false,'mercedes-benz','W245'),
('P0810','Clutch Position Control','فتيس CVT 722.8 / ESM','MEDIUM',
 '["كلتش فتيس"]',
 '["CVT clutch"]',
false,'mercedes-benz','W245'),
('P0811','Clutch Position Control','فتيس CVT 722.8 / ESM','MEDIUM',
 '["كلتش فتيس"]',
 '["CVT clutch"]',
false,'mercedes-benz','W245'),
('P0812','Clutch Position Control','فتيس CVT 722.8 / ESM','MEDIUM',
 '["كلتش فتيس"]',
 '["CVT clutch"]',
false,'mercedes-benz','W245'),
('P0896','Shift Time Too Long','فتيس CVT 722.8 / ESM','MEDIUM',
 '["زمن نقل طويل"]',
 '["زيت غلط او فلتر مسدود - W245 CVT"]',
false,'mercedes-benz','W245'),
('P1000','Electronic Gear Selector Module Defective N15/5','فتيس CVT 722.8 / ESM','LOW',
 '["عصا فتيس بايظة"]',
 '["تصليح بوردة عصا"]',
false,'mercedes-benz','W245'),
('P1840-P1895','Gear Selector Module Various','فتيس CVT 722.8 / ESM','LOW',
 '["عصا فتيس اكواد متنوعة"]',
 '["ESM"]',
false,'mercedes-benz','W245'),
('P240C','CAN Signal from N15/5 Implausible','فتيس CVT 722.8 / ESM','LOW',
 '["اشارة CAN من عصا الفتيس"]',
 '["ESM"]',
false,'mercedes-benz','W245'),
('P1856','Selector Lever Position Implausible','فتيس CVT 722.8 / ESM','LOW',
 '["وضع عصا غير منطقي"]',
 '["ESM"]',
false,'mercedes-benz','W245'),
('P1872','CAN Communication TCU Interrupted','فتيس CVT 722.8 / ESM','MEDIUM',
 '["انقطاع CAN مع كنترول فتيس"]',
 '["ضفيرة او EZS"]',
false,'mercedes-benz','W245'),
('B1000','HRA Headlamp Range Undervoltage','بودي / ايرباج / ابواب / مناخ','LOW',
 '["كشاف امامي فولت ضعيف"]',
 '["فيوز او ضفيرة فانوس"]',
false,'mercedes-benz','W245'),
('B1004','LCP Lower Control Panel Mismatch','بودي / ايرباج / ابواب / مناخ','LOW',
 '["لوحة تحكم سفلية غير مطابقة"]',
 '["برمجة"]',
false,'mercedes-benz','W245'),
('B1016','EIS No Enable from EWM','بودي / ايرباج / ابواب / مناخ','MEDIUM',
 '["كونتاكت EZS مش مدي تمكين"]',
 '["EZS"]',
false,'mercedes-benz','W245'),
('B1056','DCM-RL CAN Communication','بودي / ايرباج / ابواب / مناخ','MEDIUM',
 '["قطع اتصال وحدة باب خلفي"]',
 '["ضفيرة باب او كنترول باب"]',
false,'mercedes-benz','W245'),
('B1056-002','S20/1 Switch Group Fault','بودي / ايرباج / ابواب / مناخ','LOW',
 '["مجموعة مفاتيح زجاج باب سائق"]',
 '["لوحة مفاتيح A1698206410"]',
false,'mercedes-benz','W245'),
('B1088','Window Switch Signal Implausible','بودي / ايرباج / ابواب / مناخ','LOW',
 '["اشارة مفتاح زجاج غير منطقية"]',
 '["مفتاح زجاج"]',
false,'mercedes-benz','W245'),
('B1226','In-car Temp Sensor B10/4','بودي / ايرباج / ابواب / مناخ','LOW',
 '["حساس حرارة صالون"]',
 '["لوحة مناخ"]',
false,'mercedes-benz','W245'),
('B1227','Outside Temp Sensor','بودي / ايرباج / ابواب / مناخ','LOW',
 '["حساس حرارة خارجية"]',
 '["مراية او اكصدام"]',
false,'mercedes-benz','W245'),
('B1230','Evaporator Temp Sensor B10/6','بودي / ايرباج / ابواب / مناخ','LOW',
 '["حساس حرارة ثلاجة"]',
 '["تكييف"]',
false,'mercedes-benz','W245'),
('B1232','Refrigerant Pressure Sensor B12','بودي / ايرباج / ابواب / مناخ','LOW',
 '["حساس ضغط فريون"]',
 '["تكييف"]',
false,'mercedes-benz','W245'),
('B1310','Left Window Airbag Sensor Defective','بودي / ايرباج / ابواب / مناخ','HIGH',
 '["حساس ايرباج جانبي شمال"]',
 '["ضفيرة او حساس"]',
true,'mercedes-benz','W245'),
('B1315','Front Passenger Child Seat Recognition','بودي / ايرباج / ابواب / مناخ','LOW',
 '["حساس كرسي طفل راكب"]',
 '["B48 حصيرة مقعد"]',
false,'mercedes-benz','W245'),
('B1850','CAN Interrupted with DCM','بودي / ايرباج / ابواب / مناخ','MEDIUM',
 '["CAN مقطوع مع وحدة باب"]',
 '["ضفيرة باب"]',
false,'mercedes-benz','W245'),
('B1703','EZS Transponder Key','بودي / ايرباج / ابواب / مناخ','LOW',
 '["تراسسوندر مفتاح"]',
 '["مفتاح او EZS"]',
false,'mercedes-benz','W245'),
('B2100','EZS Internal Fault','بودي / ايرباج / ابواب / مناخ','MEDIUM',
 '["عطل داخلي EZS"]',
 '["تصليح بوردة EZS"]',
false,'mercedes-benz','W245'),
('B1760','EZS Fault','بودي / ايرباج / ابواب / مناخ','MEDIUM',
 '["عطل EZS عام"]',
 '["EZS"]',
false,'mercedes-benz','W245'),
('9022','B48 Seat Occupancy Sensor','بودي / ايرباج / ابواب / مناخ','LOW',
 '["حساس اشغال مقعد راكب"]',
 '["حصيرة مقعد"]',
false,'mercedes-benz','W245'),
('9223','Airbag Resistance High','بودي / ايرباج / ابواب / مناخ','HIGH',
 '["مقاومة عالية ايرباج جانبي/طارة"]',
 '["شريط طارة Clock Spring"]',
true,'mercedes-benz','W245'),
('9243','Airbag Resistance High','بودي / ايرباج / ابواب / مناخ','HIGH',
 '["مقاومة عالية ايرباج جانبي/طارة"]',
 '["شريط طارة Clock Spring"]',
true,'mercedes-benz','W245'),
('900B','Airbag Resistance High','بودي / ايرباج / ابواب / مناخ','HIGH',
 '["مقاومة عالية ايرباج جانبي/طارة"]',
 '["شريط طارة Clock Spring"]',
true,'mercedes-benz','W245'),
('C1000','Traction Control Module Defective','شاسيه / ESP / BAS','HIGH',
 '["كنترول تراكشن بايظ"]',
 '["ESP/BAS"]',
true,'mercedes-benz','W245'),
('C1010','Battery Voltage Low','شاسيه / ESP / BAS','MEDIUM',
 '["فولت بطارية ضعيف"]',
 '["بطارية"]',
false,'mercedes-benz','W245'),
('C1011','ASR/ETS/ESP Circuit Open','شاسيه / ESP / BAS','HIGH',
 '["دائرة ESP مقطوعة"]',
 '["فيوز او ضفيرة"]',
true,'mercedes-benz','W245'),
('C1012','Battery Voltage High','شاسيه / ESP / BAS','MEDIUM',
 '["فولت عالي"]',
 '["دينامو"]',
false,'mercedes-benz','W245'),
('C1020','CAN Communication Fault','شاسيه / ESP / BAS','MEDIUM',
 '["عطل CAN عام"]',
 '["ضفيرة او كنترول"]',
false,'mercedes-benz','W245'),
('C1021','CAN EA/CC/ISC Interrupted','شاسيه / ESP / BAS','MEDIUM',
 '["CAN مع وحدة تثبيت سرعة"]',
 '["مثبت سرعة"]',
false,'mercedes-benz','W245'),
('P0017','Crank/Cam Correlation','محرك - كاتينة','MEDIUM',
 '["جنزير كاتينة ممدود"]',
 '["شداد A2660520216 وجنزير"]',
false,'mercedes-benz','W245'),
('MOST ring open','MOST ring open circuit','صوت - MOST','LOW',
 '["حلقة فايبر مفتوحة - مفيش صوت"]',
 '["AGW او كابل فايبر متني - ممنوع ثني الفايبر"]',
false,'mercedes-benz','W245');

-- repair guides for the supplementary codes
insert into repair_guides (fault_code_id, title, steps, source_ref, verified)
select f.id, g.title, g.steps::jsonb, g.ref, true
from (values
  ('P0100','Mass Air Flow Circuit Malfunction — W245 (محرك M266)',
   '["نضف حساس MAF بمنظف الكترونيات، شيك فلتر هواء.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0170','Fuel Trim Malfunction Bank1 — W245 (محرك M266)',
   '["شيك تسريب هواء، حساس شكمان، رشاشات.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0172','System Too Rich Bank1 — W245 (محرك M266)',
   '["رشاش بيسيل، حساس MAF بايظ.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0301','Cylinder 1-4 Misfire — W245 (محرك M266)',
   '["بوجيه، موبينة، رشاش نفس السلندر.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0302','Cylinder 1-4 Misfire — W245 (محرك M266)',
   '["بوجيه، موبينة، رشاش نفس السلندر.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0303','Cylinder 1-4 Misfire — W245 (محرك M266)',
   '["بوجيه، موبينة، رشاش نفس السلندر.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0304','Cylinder 1-4 Misfire — W245 (محرك M266)',
   '["بوجيه، موبينة، رشاش نفس السلندر.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0335','Crankshaft Position Sensor A Circuit — W245 (محرك M266)',
   '["العربية بتبطل فجأة - حساس خلف الموتور A0031532828.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0340','Camshaft Position Sensor A Circuit Bank1 — W245 (محرك M266)',
   '["مارش طويل ومش بيعدي 3000 لفة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0420','Catalyst Efficiency Below Threshold Bank1 — W245 (محرك M266)',
   '["بنزين وحش، علبة مسدودة، حساس شكمان خلفي.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0430','Catalyst Efficiency Bank2 — W245 (محرك M266)',
   '["نفسه.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0446','Evap Vent Control Circuit — W245 (محرك M266)',
   '["علبة كانستر، بلف EVAP.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0500','Vehicle Speed Sensor — W245 (محرك M266)',
   '["عداد سرعة بيرقص.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0560','System Voltage Low/High — W245 (محرك M266)',
   '["بطارية، دينامو.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0561','System Voltage Low/High — W245 (محرك M266)',
   '["بطارية، دينامو.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0563','System Voltage Low/High — W245 (محرك M266)',
   '["بطارية، دينامو.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0600','Internal Control Module Memory Error — W245 (محرك M266)',
   '["كنترول موتور، محتاج برمجة او تغيير.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0601','Internal Control Module Memory Error — W245 (محرك M266)',
   '["كنترول موتور، محتاج برمجة او تغيير.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0602','Internal Control Module Memory Error — W245 (محرك M266)',
   '["كنترول موتور، محتاج برمجة او تغيير.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0603','Internal Control Module Memory Error — W245 (محرك M266)',
   '["كنترول موتور، محتاج برمجة او تغيير.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0604','Internal Control Module Memory Error — W245 (محرك M266)',
   '["كنترول موتور، محتاج برمجة او تغيير.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0605','Internal Control Module Memory Error — W245 (محرك M266)',
   '["كنترول موتور، محتاج برمجة او تغيير.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0606','Internal Control Module Memory Error — W245 (محرك M266)',
   '["كنترول موتور، محتاج برمجة او تغيير.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0705','Transmission Range Sensor Implausible — W245 (فتيس CVT 722.8 / ESM)',
   '["عصا فتيس N15/5 ESM.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0706','Transmission Range Sensor Implausible — W245 (فتيس CVT 722.8 / ESM)',
   '["عصا فتيس N15/5 ESM.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0710','Transmission Fluid Temp Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["فيشة فتيس، زيت ناقص.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0711','Transmission Fluid Temp Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["فيشة فتيس، زيت ناقص.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0712','Transmission Fluid Temp Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["فيشة فتيس، زيت ناقص.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0713','Transmission Fluid Temp Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["فيشة فتيس، زيت ناقص.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0714','Transmission Fluid Temp Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["فيشة فتيس، زيت ناقص.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0715','Input/Turbine Speed Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["Y3/9b3 / Y3/9b4.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0716','Input/Turbine Speed Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["Y3/9b3 / Y3/9b4.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0717','Input/Turbine Speed Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["Y3/9b3 / Y3/9b4.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0718','Input/Turbine Speed Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["Y3/9b3 / Y3/9b4.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0720','Output Speed Sensor Circuit — W245 (فتيس CVT 722.8 / ESM)',
   '["اشهر كود W245 CVT - لحام بارد بوردة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0721','Output Speed Sensor Circuit — W245 (فتيس CVT 722.8 / ESM)',
   '["اشهر كود W245 CVT - لحام بارد بوردة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0722','Output Speed Sensor Circuit — W245 (فتيس CVT 722.8 / ESM)',
   '["اشهر كود W245 CVT - لحام بارد بوردة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0723','Output Speed Sensor Circuit — W245 (فتيس CVT 722.8 / ESM)',
   '["اشهر كود W245 CVT - لحام بارد بوردة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0730','Incorrect Gear Ratio — W245 (فتيس CVT 722.8 / ESM)',
   '["جنزير CVT متآكل او بوردة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0746-P0796','Pressure Control Solenoid Performance — W245 (فتيس CVT 722.8 / ESM)',
   '["فلتر مسدود، بوردة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0793','Intermediate Shaft Speed Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["نفس عيب P0720.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0794','Intermediate Shaft Speed Sensor — W245 (فتيس CVT 722.8 / ESM)',
   '["نفس عيب P0720.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0810','Clutch Position Control — W245 (فتيس CVT 722.8 / ESM)',
   '["CVT clutch.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0811','Clutch Position Control — W245 (فتيس CVT 722.8 / ESM)',
   '["CVT clutch.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0812','Clutch Position Control — W245 (فتيس CVT 722.8 / ESM)',
   '["CVT clutch.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0896','Shift Time Too Long — W245 (فتيس CVT 722.8 / ESM)',
   '["زيت غلط او فلتر مسدود - W245 CVT.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P1000','Electronic Gear Selector Module Defective N15/5 — W245 (فتيس CVT 722.8 / ESM)',
   '["تصليح بوردة عصا.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P1840-P1895','Gear Selector Module Various — W245 (فتيس CVT 722.8 / ESM)',
   '["ESM.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P240C','CAN Signal from N15/5 Implausible — W245 (فتيس CVT 722.8 / ESM)',
   '["ESM.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P1856','Selector Lever Position Implausible — W245 (فتيس CVT 722.8 / ESM)',
   '["ESM.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P1872','CAN Communication TCU Interrupted — W245 (فتيس CVT 722.8 / ESM)',
   '["ضفيرة او EZS.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1000','HRA Headlamp Range Undervoltage — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["فيوز او ضفيرة فانوس.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1004','LCP Lower Control Panel Mismatch — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["برمجة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1016','EIS No Enable from EWM — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["EZS.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1056','DCM-RL CAN Communication — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["ضفيرة باب او كنترول باب.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1056-002','S20/1 Switch Group Fault — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["لوحة مفاتيح A1698206410.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1088','Window Switch Signal Implausible — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["مفتاح زجاج.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1226','In-car Temp Sensor B10/4 — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["لوحة مناخ.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1227','Outside Temp Sensor — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["مراية او اكصدام.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1230','Evaporator Temp Sensor B10/6 — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["تكييف.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1232','Refrigerant Pressure Sensor B12 — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["تكييف.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1310','Left Window Airbag Sensor Defective — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["ضفيرة او حساس.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1315','Front Passenger Child Seat Recognition — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["B48 حصيرة مقعد.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1850','CAN Interrupted with DCM — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["ضفيرة باب.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1703','EZS Transponder Key — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["مفتاح او EZS.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B2100','EZS Internal Fault — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["تصليح بوردة EZS.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('B1760','EZS Fault — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["EZS.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('9022','B48 Seat Occupancy Sensor — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["حصيرة مقعد.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('9223','Airbag Resistance High — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["شريط طارة Clock Spring.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('9243','Airbag Resistance High — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["شريط طارة Clock Spring.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('900B','Airbag Resistance High — W245 (بودي / ايرباج / ابواب / مناخ)',
   '["شريط طارة Clock Spring.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('C1000','Traction Control Module Defective — W245 (شاسيه / ESP / BAS)',
   '["ESP/BAS.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('C1010','Battery Voltage Low — W245 (شاسيه / ESP / BAS)',
   '["بطارية.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('C1011','ASR/ETS/ESP Circuit Open — W245 (شاسيه / ESP / BAS)',
   '["فيوز او ضفيرة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('C1012','Battery Voltage High — W245 (شاسيه / ESP / BAS)',
   '["دينامو.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('C1020','CAN Communication Fault — W245 (شاسيه / ESP / BAS)',
   '["ضفيرة او كنترول.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('C1021','CAN EA/CC/ISC Interrupted — W245 (شاسيه / ESP / BAS)',
   '["مثبت سرعة.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('P0017','Crank/Cam Correlation — W245 (محرك - كاتينة)',
   '["شداد A2660520216 وجنزير.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest'),
  ('MOST ring open','MOST ring open circuit — W245 (صوت - MOST)',
   '["AGW او كابل فايبر متني - ممنوع ثني الفايبر.","Recommended action: اقرب مركز صيانة متخصص مرسيدس."]',
   'knowledge-base corpus · community digest')
) as g(code, title, steps, ref)
join fault_codes f on f.code = g.code;

-- placeholder vectors for the supplementary guides (replaced by /api/ingest embeddings)
insert into kb_chunks (guide_id, chunk_text, embedding, metadata)
select r.id, r.title || ' — ' || (r.steps->>0), '[0,0]'::vector(768),
  jsonb_build_object('code', f.code, 'system', f.system, 'severity', f.severity,
                     'make', 'mercedes-benz', 'model_scope', 'W245')
from repair_guides r
join fault_codes f on f.id = r.fault_code_id
where f.code in ('P0100','P0170','P0172','P0301','P0302','P0303','P0304','P0335','P0340','P0420','P0430','P0446','P0500','P0560','P0561','P0563','P0600','P0601','P0602','P0603','P0604','P0605','P0606','P0705','P0706','P0710','P0711','P0712','P0713','P0714','P0715','P0716','P0717','P0718','P0720','P0721','P0722','P0723','P0730','P0746-P0796','P0793','P0794','P0810','P0811','P0812','P0896','P1000','P1840-P1895','P240C','P1856','P1872','B1000','B1004','B1016','B1056','B1056-002','B1088','B1226','B1227','B1230','B1232','B1310','B1315','B1850','B1703','B2100','B1760','9022','9223','9243','900B','C1000','C1010','C1011','C1012','C1020','C1021','P0017','MOST ring open');

-- standalone knowledge chunks (183 items: fuses · CVT · AC · sensors · doors · oils…) — guide_id is NULL
insert into kb_chunks (chunk_text, metadata, embedding) values
('فيوز مفتاح لمبة الفرامل رقمه كام؟ — فيوز مفتاح لمبة الفرامل (Stop light switch) رقمه 1 - 10 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو مفتاح لمبة الفرامل فصل عندك. [phrasings: فيوز مفتاح لمبة الفرامل | مفتاح لمبة الفرامل فصل | Stop light switch fuse W245 | فيوز رقم 1]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز سخان الزجاج الخلفي رقمه كام؟ — فيوز سخان الزجاج الخلفي (Heated rear window) رقمه 2 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو سخان الزجاج الخلفي فصل عندك. [phrasings: فيوز سخان الزجاج الخلفي | سخان الزجاج الخلفي فصل | Heated rear window fuse W245 | فيوز رقم 2]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز عدادات الطابلوه وكنترول الكونتاكت رقمه كام؟ — فيوز عدادات الطابلوه وكنترول الكونتاكت (Instrument cluster / EIS control unit) رقمه 3 - 7.5 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو عدادات الطابلوه وكنترول الكونتاكت فصل عندك. [phrasings: فيوز عدادات الطابلوه وكنترول الكونتاكت | عدادات الطابلوه وكنترول الكونتاكت فصل | Instrument cluster / EIS control unit fuse W245 | فيوز رقم 3]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كونتاكت ولوك الدركسيون الكهرباء رقمه كام؟ — فيوز كونتاكت ولوك الدركسيون الكهرباء (EIS control unit / Electric steering lock) رقمه 4 - 15 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كونتاكت ولوك الدركسيون الكهرباء فصل عندك. [phrasings: فيوز كونتاكت ولوك الدركسيون الكهرباء | كونتاكت ولوك الدركسيون الكهرباء فصل | EIS control unit / Electric steering lock fuse W245 | فيوز رقم 4]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كنترول التكييف رقمه كام؟ — فيوز كنترول التكييف (Air conditioning control unit) رقمه 5 - 7.5 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كنترول التكييف فصل عندك. [phrasings: فيوز كنترول التكييف | كنترول التكييف فصل | Air conditioning control unit fuse W245 | فيوز رقم 5]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز الكلاكس رقمه كام؟ — فيوز الكلاكس (Horn - Fanfare horn left/right) رقمه 6 - 15 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو الكلاكس فصل عندك. [phrasings: فيوز الكلاكس | الكلاكس فصل | Horn - Fanfare horn left/right fuse W245 | فيوز رقم 6]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز ريلاي طلمبة البنزين رقمه كام؟ — فيوز ريلاي طلمبة البنزين (Fuel pump relay) رقمه 7 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو ريلاي طلمبة البنزين فصل عندك. [phrasings: فيوز ريلاي طلمبة البنزين | ريلاي طلمبة البنزين فصل | Fuel pump relay fuse W245 | فيوز رقم 7]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز لوحة تحكم السقف والاضاءة العلوية رقمه كام؟ — فيوز لوحة تحكم السقف والاضاءة العلوية (Overhead control panel) رقمه 8 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو لوحة تحكم السقف والاضاءة العلوية فصل عندك. [phrasings: فيوز لوحة تحكم السقف والاضاءة العلوية | لوحة تحكم السقف والاضاءة العلوية فصل | Overhead control panel fuse W245 | فيوز رقم 8]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كنترول ESP و BAS رقمه كام؟ — فيوز كنترول ESP و BAS (ESP and BAS control unit) رقمه 9 - 40 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كنترول ESP و BAS فصل عندك. [phrasings: فيوز كنترول ESP و BAS | كنترول ESP و BAS فصل | ESP and BAS control unit fuse W245 | فيوز رقم 9]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز مروحة التكييف الداخلية رقمه كام؟ — فيوز مروحة التكييف الداخلية (Blower regulator / interior wiring) رقمه 10 - 40 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو مروحة التكييف الداخلية فصل عندك. [phrasings: فيوز مروحة التكييف الداخلية | مروحة التكييف الداخلية فصل | Blower regulator / interior wiring fuse W245 | فيوز رقم 10]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز ريلاي دوارة الموتور رقمه كام؟ — فيوز ريلاي دوارة الموتور (Circuit 87 relay engine) رقمه 11 - 30/40 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو ريلاي دوارة الموتور فصل عندك. [phrasings: فيوز ريلاي دوارة الموتور | ريلاي دوارة الموتور فصل | Circuit 87 relay engine fuse W245 | فيوز رقم 11]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز طارة مالتي وموديول القطمة رقمه كام؟ — فيوز طارة مالتي وموديول القطمة (Steering column module / Multifunction steering wheel) رقمه 12 - 5 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو طارة مالتي وموديول القطمة فصل عندك. [phrasings: فيوز طارة مالتي وموديول القطمة | طارة مالتي وموديول القطمة فصل | Steering column module / Multifunction steering wheel fuse W245 | فيوز رقم 12]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كنترول باب شمال امامي - زجاج ومراية رقمه كام؟ — فيوز كنترول باب شمال امامي - زجاج ومراية (Left front door control unit) رقمه 13 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كنترول باب شمال امامي - زجاج ومراية فصل عندك. [phrasings: فيوز كنترول باب شمال امامي - زجاج ومراية | كنترول باب شمال امامي - زجاج ومراية فصل | Left front door control unit fuse W245 | فيوز رقم 13]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كنترول باب يمين امامي رقمه كام؟ — فيوز كنترول باب يمين امامي (Right front door control unit) رقمه 14 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كنترول باب يمين امامي فصل عندك. [phrasings: فيوز كنترول باب يمين امامي | كنترول باب يمين امامي فصل | Right front door control unit fuse W245 | فيوز رقم 14]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كنترول ESP احتياطي رقمه كام؟ — فيوز كنترول ESP احتياطي (ESP and BAS control unit) رقمه 15 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كنترول ESP احتياطي فصل عندك. [phrasings: فيوز كنترول ESP احتياطي | كنترول ESP احتياطي فصل | ESP and BAS control unit fuse W245 | فيوز رقم 15]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز فيشة كشف الاعطال OBD و حساسات الركن رقمه كام؟ — فيوز فيشة كشف الاعطال OBD و حساسات الركن (Data link connector / Parktronic) رقمه 16 - 10 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو فيشة كشف الاعطال OBD و حساسات الركن فصل عندك. [phrasings: فيوز فيشة كشف الاعطال OBD و حساسات الركن | فيشة كشف الاعطال OBD و حساسات الركن فصل | Data link connector / Parktronic fuse W245 | فيوز رقم 16]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز ريلاي المارش رقمه كام؟ — فيوز ريلاي المارش (Starter relay) رقمه 21 - 30 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو ريلاي المارش فصل عندك. [phrasings: فيوز ريلاي المارش | ريلاي المارش فصل | Starter relay fuse W245 | فيوز رقم 21]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز العدادات رقمه كام؟ — فيوز العدادات (Instrument cluster) رقمه 22 - 7.5 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو العدادات فصل عندك. [phrasings: فيوز العدادات | العدادات فصل | Instrument cluster fuse W245 | فيوز رقم 22]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز سخان بخاخات المساحات رقمه كام؟ — فيوز سخان بخاخات المساحات (Washer nozzle heating / Fuel filter heating) رقمه 23 - 7.5/20 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو سخان بخاخات المساحات فصل عندك. [phrasings: فيوز سخان بخاخات المساحات | سخان بخاخات المساحات فصل | Washer nozzle heating / Fuel filter heating fuse W245 | فيوز رقم 23]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كنترول الباور الكهرباء رقمه كام؟ — فيوز كنترول الباور الكهرباء (Electric power steering control unit) رقمه 24 - 7.5 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كنترول الباور الكهرباء فصل عندك. [phrasings: فيوز كنترول الباور الكهرباء | كنترول الباور الكهرباء فصل | Electric power steering control unit fuse W245 | فيوز رقم 24]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز مفتاح الفرامل و ESP رقمه كام؟ — فيوز مفتاح الفرامل و ESP (Stop light switch / ESP) رقمه 25 - 7.5 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو مفتاح الفرامل و ESP فصل عندك. [phrasings: فيوز مفتاح الفرامل و ESP | مفتاح الفرامل و ESP فصل | Stop light switch / ESP fuse W245 | فيوز رقم 25]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز عصاية الفتيس الاوتوماتيك رقمه كام؟ — فيوز عصاية الفتيس الاوتوماتيك (Electronic selector lever module) رقمه 26 - 7.5 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو عصاية الفتيس الاوتوماتيك فصل عندك. [phrasings: فيوز عصاية الفتيس الاوتوماتيك | عصاية الفتيس الاوتوماتيك فصل | Electronic selector lever module fuse W245 | فيوز رقم 26]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كنترول الفتيس الـ CVT الاوتوماتيك - مهم جدا رقمه كام؟ — فيوز كنترول الفتيس الـ CVT الاوتوماتيك - مهم جدا (CVT transmission control unit) رقمه 27 - 10 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كنترول الفتيس الـ CVT الاوتوماتيك - مهم جدا فصل عندك. [phrasings: فيوز كنترول الفتيس الـ CVT الاوتوماتيك - مهم جدا | كنترول الفتيس الـ CVT الاوتوماتيك - مهم جدا فصل | CVT transmission control unit fuse W245 | فيوز رقم 27]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز مفتاح النور الرئيسي رقمه كام؟ — فيوز مفتاح النور الرئيسي (Rotary light switch) رقمه 28 - 5 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو مفتاح النور الرئيسي فصل عندك. [phrasings: فيوز مفتاح النور الرئيسي | مفتاح النور الرئيسي فصل | Rotary light switch fuse W245 | فيوز رقم 28]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كنترول SAM الرئيسي رقمه كام؟ — فيوز كنترول SAM الرئيسي (SAM control unit) رقمه 29 - 30 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كنترول SAM الرئيسي فصل عندك. [phrasings: فيوز كنترول SAM الرئيسي | كنترول SAM الرئيسي فصل | SAM control unit fuse W245 | فيوز رقم 29]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز ريلاي 87F رقمه كام؟ — فيوز ريلاي 87F (Circuit 87F relay) رقمه 30 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو ريلاي 87F فصل عندك. [phrasings: فيوز ريلاي 87F | ريلاي 87F فصل | Circuit 87F relay fuse W245 | فيوز رقم 30]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز الكاسيت والشاشة رقمه كام؟ — فيوز الكاسيت والشاشة (Radio / COMAND navigation) رقمه 33 - 15 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو الكاسيت والشاشة فصل عندك. [phrasings: فيوز الكاسيت والشاشة | الكاسيت والشاشة فصل | Radio / COMAND navigation fuse W245 | فيوز رقم 33]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز باب خلفي شمال رقمه كام؟ — فيوز باب خلفي شمال (Left rear door control unit) رقمه 34 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو باب خلفي شمال فصل عندك. [phrasings: فيوز باب خلفي شمال | باب خلفي شمال فصل | Left rear door control unit fuse W245 | فيوز رقم 34]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز باب خلفي يمين رقمه كام؟ — فيوز باب خلفي يمين (Right rear door control unit) رقمه 35 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو باب خلفي يمين فصل عندك. [phrasings: فيوز باب خلفي يمين | باب خلفي يمين فصل | Right rear door control unit fuse W245 | فيوز رقم 35]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز الولاعة الامامية وشاحن الولاعة - فيوز الولاعة رقمه كام؟ — فيوز الولاعة الامامية وشاحن الولاعة - فيوز الولاعة (Front cigar lighter with ashtray illumination) رقمه 38 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو الولاعة الامامية وشاحن الولاعة - فيوز الولاعة فصل عندك. [phrasings: فيوز الولاعة الامامية وشاحن الولاعة - فيوز الولاعة | الولاعة الامامية وشاحن الولاعة - فيوز الولاعة فصل | Front cigar lighter with ashtray illumination fuse W245 | فيوز رقم 38]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز موتور المساحات الامامية رقمه كام؟ — فيوز موتور المساحات الامامية (Wiper motor) رقمه 39 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو موتور المساحات الامامية فصل عندك. [phrasings: فيوز موتور المساحات الامامية | موتور المساحات الامامية فصل | Wiper motor fuse W245 | فيوز رقم 39]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز مساحة الزجاج الخلفي رقمه كام؟ — فيوز مساحة الزجاج الخلفي (Liftgate wiper motor) رقمه 41 - 15 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو مساحة الزجاج الخلفي فصل عندك. [phrasings: فيوز مساحة الزجاج الخلفي | مساحة الزجاج الخلفي فصل | Liftgate wiper motor fuse W245 | فيوز رقم 41]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز جي ام الصوت الاصلي رقمه كام؟ — فيوز جي ام الصوت الاصلي (Amplifier for sound system) رقمه 46 - 40 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو جي ام الصوت الاصلي فصل عندك. [phrasings: فيوز جي ام الصوت الاصلي | جي ام الصوت الاصلي فصل | Amplifier for sound system fuse W245 | فيوز رقم 46]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز الولاعة الخلفية وفيشة الشنطة رقمه كام؟ — فيوز الولاعة الخلفية وفيشة الشنطة (Rear cigar lighter / Interior socket) رقمه 53 - 30 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو الولاعة الخلفية وفيشة الشنطة فصل عندك. [phrasings: فيوز الولاعة الخلفية وفيشة الشنطة | الولاعة الخلفية وفيشة الشنطة فصل | Rear cigar lighter / Interior socket fuse W245 | فيوز رقم 53]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز مضخم الصوت والبيز رقمه كام؟ — فيوز مضخم الصوت والبيز (Amplifier for sound system / Bass module) رقمه 54 - 25 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو مضخم الصوت والبيز فصل عندك. [phrasings: فيوز مضخم الصوت والبيز | مضخم الصوت والبيز فصل | Amplifier for sound system / Bass module fuse W245 | فيوز رقم 54]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كرسي السواق كهرباء رقمه كام؟ — فيوز كرسي السواق كهرباء (Driver seat connector block) رقمه 60 - 20 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كرسي السواق كهرباء فصل عندك. [phrasings: فيوز كرسي السواق كهرباء | كرسي السواق كهرباء فصل | Driver seat connector block fuse W245 | فيوز رقم 60]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز كرسي الراكب كهرباء رقمه كام؟ — فيوز كرسي الراكب كهرباء (Front passenger seat connector block) رقمه 61 - 20 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو كرسي الراكب كهرباء فصل عندك. [phrasings: فيوز كرسي الراكب كهرباء | كرسي الراكب كهرباء فصل | Front passenger seat connector block fuse W245 | فيوز رقم 61]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز طلمبة هوا ثانوية / سخانات الديزل رقمه كام؟ — فيوز طلمبة هوا ثانوية / سخانات الديزل (Air pump relay / Glow time output) رقمه 64 - 40/80 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو طلمبة هوا ثانوية / سخانات الديزل فصل عندك. [phrasings: فيوز طلمبة هوا ثانوية / سخانات الديزل | طلمبة هوا ثانوية / سخانات الديزل فصل | Air pump relay / Glow time output fuse W245 | فيوز رقم 64]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز فيوز عمومي للباور الكهرباء - 80 امبير رقمه كام؟ — فيوز فيوز عمومي للباور الكهرباء - 80 امبير (Electric power steering control unit) رقمه 65 - 80 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو فيوز عمومي للباور الكهرباء - 80 امبير فصل عندك. [phrasings: فيوز فيوز عمومي للباور الكهرباء - 80 امبير | فيوز عمومي للباور الكهرباء - 80 امبير فصل | Electric power steering control unit fuse W245 | فيوز رقم 65]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز فيوز عمومي لـ SAM رقمه كام؟ — فيوز فيوز عمومي لـ SAM (SAM control unit main) رقمه 66 - 60 امبير - مكانه في علبة الفيوزات الداخلية تحت ارضية الكرسي الامامي يمين. فكه وشيك عليه لو فيوز عمومي لـ SAM فصل عندك. [phrasings: فيوز فيوز عمومي لـ SAM | فيوز عمومي لـ SAM فصل | SAM control unit main fuse W245 | فيوز رقم 66]', '{"category":"فيوزات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('فيوز الولاعة والشاحن فين؟ — ولاعة W245 ليها 2 فيوز: فيوز رقم 38 (25 امبير) للولاعة الامامية، وفيوز رقم 53 (30 امبير) للولاعة الخلفية وفيشة الشنطة. الاتنين في العلبة الداخلية تحت ارضية الراكب. [phrasings: الولاعة مش شغالة | الشاحن فصل | cigar lighter fuse | فيوز الولاعة W245] [aliases: ولاعة, شاحن, cigar lighter, fuse]', '{"category":"فيوزات مشهورة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('فيوز الفتيس CVT فين؟ العربية مش بتنقل — فيوز الفتيس الـ CVT رقمه 27 - 10 امبير، وفيوز عصاية الفتيس رقمه 26 - 7.5 امبير. لو العربية مش بتنقل او العصاية معلقة شيك عليهم الاول في العلبة الداخلية. مكان العلبة تحت ارضية الراكب. [phrasings: فيوز الفتيس | CVT fuse | الفتيس فصل | فيوز عصاية الفتيس] [aliases: فيوز الفتيس, CVT fuse, الفتيس فصل]', '{"category":"فيوزات مشهورة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('الفتيس الـ CVT بينتش وبيأخر والعربية مش بتسحب — مشكلة مشهورة جدا في W245: السبب الاساسي هو تآكل في سير الـ CVT الداخلي بيطلع رايش معدن، والرايش ده بيتجمع على قطع مغناطيسية في بوردة الكنترول (Valve Body + Circuit Board) وبيعمل قفلة. الاعراض: تدوس بنزين مفيش حركة 5 ثواني وبعدين نتشة وتمشي بطيء، رسالة Transmission Visit Workshop، العربية تدخل Safe Mode. الحل المؤقت: تمسح العطل بـ OBD2 dongle بيرجع طبيعي كام يوم. الحل النهائي: تغيير Valve Body والبوردة كاملة، التوكيل بيقول غير فتيس كامل، لكن برا بتتصلح البوردة. كود الاعطال: P0793 - Secondary RPM Sensor, P0896 - Step Down Ratio, P0722 - Output RPM Sensor. [phrasings: CVT transmission playing up | العربية بتنتش في الطلعة | بدوس بنزين مفيش استجابة 5 ثواني | Transmission Visit Workshop | الفتيس داخل limp mode] [aliases: نتشة, نتشه, بتنتش, بينتش, مش بتنقل, بيفصل, limp, فتيس, جير, judder, slip, transmission, shudder]', '{"category":"فتيس CVT","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":"P0793"}'),
('كود P0793 و P0896 في W245 — الاكواد دي معناها مشكلة في حساسات سرعة الفتيس CVT. P0793: حساس السرعة الثانوي Y3/9B4 مش بيبعت اشارة. P0722: حساس السرعة الخارجي Y3/9B5. P0896: نسبة التخفيض في الفتيس مش مظبوطة بسبب انزلاق السير. كلهم سببه بوردة الكنترول اللي جوا الفتيس (TCM) اللي بتتأثر بالرايش المعدني. الحل: فك الكنترول وتنضيفه او تغييره واعادة برمجة. لازم زيت فتيس اصلي CVT فقط. [phrasings: P0793 Secondary RPM Sensor | P0896 Impermissible Adjustment | P0722 Output RPM Sensor] [aliases: حساس فتيس, P0793, P0722, secondary rpm, speed sensor]', '{"category":"فتيس CVT - اكواد","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":"P0793"}'),
('هل في استدعاء للفتيس CVT W245؟ — ايوه في استدعاء واحد في كندا رقم 2012114 بتاريخ 2012/04/02 لـ 37 عربية موديل 2011 فقط: سير الـ CVT الداخلي ممكن يتقطع ويعمل فقدان كامل للحركة. لكن المشكلة الاكبر (Valve Body) مفيش عليها استدعاء رسمي لحد دلوقتي، والمنتدى بينصح تقدم شكوى في Transport Canada عشان يضغطوا على مرسيدس تعمل استدعاء. [aliases: استدعاء, recall, CVT]', '{"category":"فتيس CVT - استدعاء","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('زيت الفتيس CVT بيتغير كل كام؟ — زيت الفتيس الـ CVT في W245 لازم يتغير كل 60 الف كم بزيت مرسيدس الاصلي CVT فقط (A001 989 46 03). ممنوع تحط زيت ATF عادي هيبوظ الفتيس. تغيير الزيت بدري بيقلل الرايش وبيطول عمر البوردة. لو الزيت اسود وفيه رايش كتير يبقى الفتيس في مرحلة خطر. [phrasings: زيت فتيس W245 | CVT oil change interval | احسن زيت للفتيس] [aliases: زيت الفتيس, زيت CVT, مقفول, sealed for life, صيانة الفتيس, oil change]', '{"category":"فتيس CVT - صيانة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('رسالة ESP Visit Workshop بتظهر — رسالة ESP / BAS Visit Workshop في W245 غالبا سببها حساس فرامل (Stop light switch) فيوز رقم 1 او 25 (7.5A)، او كنترول ESP نفسه فيوز 9 (40A) و 15 (25A). شيك على الفيوزات الاول، بعدين اكشف بالجهاز. لو معاها لمبة ABS يبقى حساس عجلة. [aliases: ESP, BAS, رسالة, لمبة, visit workshop, traction, ثبات]', '{"category":"ESP و BAS","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('في بارومة تحت كاوتش الباب — عيب مشهور في W245 موديل 2005-2008: صدأ تحت جوان الباب الداخلي بسبب جلدة مشرشرة بتحبس مياه. الاعراض: فقاقيع بوية اسفل الباب من جوه. الحل: فك الجلدة، صنفرة لحد الصاج السليم، دهان Epoxy + حقن شمع Waxoyl. الحل المعتمد من مرسيدس قص الشفة المعدنية وملئها سيليكون. التكلفة في مصر: 2000-3500 للباب سمكرة، باب استيراد 5000-8000. الوقاية: فك الجلد وتنظيف المجرة كل سنة. [phrasings: صدأ اسفل الباب | door rust under seal W245 | بارومة باب B-Class] [aliases: بارومة, صدأ, باب, rust, door, corrosion]', '{"category":"بارومة وصدأ","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('صدأ في داير الرفرف الخلفي — داير الرفرف الخلفي والامامي من اماكن الصدأ في W245 بسبب تراكم طين. لازم غسيل بطانة الرفرف كل شتاء ورش شمع. [aliases: بارومة, صدأ, رفرف, rust, arch, corrosion]', '{"category":"بارومة وصدأ","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('التكييف بيهرب فريون وبيسرب زيت جوه العربية — اكبر مشكلة مكلفة في W245: تسريب ثلاجة التكييف الداخلية ورا الطابلوه. الاعراض: التكييف يبرد ضعيف ويفقد فريون كل اسبوعين، ريحة زيت جوه الصالون، تعريق زيت اصفر في فايظ المياه تحت العربية. السبب: تآكل مواسير الالومنيوم بسبب رطوبة وعدم تغيير فلتر التكييف. الحل الوحيد: فك الطابلوه كامل 10-12 ساعة وتغيير الثلاجة + فلتر دراير + بلف Expansion. التكلفة: مصنعية + ثمن الثلاجة. الوقاية: غير فلتر التكييف كل 15000 كم وشغل التكييف 10 دقايق كل اسبوع في الشتاء. [phrasings: ثلاجة التكييف W245 | AC evaporator leak W245 | ريحة فريون جوه | التكييف ضعيف] [aliases: فريون, تكييف, تسريب, ثلاجة, evaporator, refrigerant, leak]', '{"category":"تكييف","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('التكييف فصل مرة واحدة بعد سفر — سربنتينة التكييف الامامية (Condenser) في W245 مكشوفة خلف الشبكة واي زلطة تخرمها. التوكيل يشخصها stone damage. الحل تغيير السربنتينة ويفضل تركيب شبكة حماية سلك امامها. [aliases: تكييف, سربنتينة, زلطة, condenser, leak, stone]', '{"category":"تكييف","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('كمبريسور التكييف مش بيلقط — كلاتش كمبريسور التكييف المغناطيسي بيبوظ في W245. الاعراض: تبريد متقطع، صوت خشونة. الحل تغيير الكلاتش فقط لو الكباس سليم ، كباس كامل 7000-10000.', '{"category":"تكييف","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('البطارية بتنام كل يومين — موقع علبة الفيوزات والـ SAM الامامي في W245 تحت ارضية الراكب جنب البطارية. انسداد تصريف فلتر التكييف (pollen filter) بيدخل مياه على الـ SAM ويعمل تآكل وتهريب كهرباء 0.5-2.2 امبير حتى والعربية مقفولة. الاعراض: بطارية تفضى في يومين، نور او مساحات شغالة لوحدها، فيوز 29 و 66 بيضرب. الحل: تنظيف SAM وسبراي الكتروني، لو محروق غيره استيراد بنفس الرقم . الوقاية: نظف مزراب فلتر التكييف كل 6 شهور وشيل الكاوتشة الصغيرة اللي بتتسد. [phrasings: battery drain W245 | تهريب كهرباء | البطارية بتفضى | SAM module failure] [aliases: بطارية, بتنام, بتفضى, تهريب, battery, drain, SAM]', '{"category":"كهرباء SAM","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('وحدة البلوتوث تحت الكرسي بتسخن وبتفضي البطارية — وحدة الهاتف UHI / بلوتوث تحت كرسي الراكب في W245 بتبوظ من مياه التكييف وتعمل تهريب بطارية. الحل فصلها او تغييرها. [aliases: بطارية, بلوتوث, بتفضى, battery, drain, bluetooth]', '{"category":"كهرباء","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('كشف الاعطال بيقول No Communication with SAM — ده معناه SAM فاصل او فيشته مهزوزة او فيوز 29 (30A) او 66 (60A) ضارب. شيك على الفيوزات ونضف الفيشة.', '{"category":"كهرباء","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('طقطقة في الملفات مع لف الدركسيون — كاوتشة الكوبلن الخارجي اتقطعت ودخل تراب والشحم نشف. الاعراض: طقطقة متكررة مع لف الدركسيون على الاخر. الحل: لو لسه بدري غير الكاوتشة وشحم ، لو بيطقطق جامد غير راس كوبلن GKN للجنب. [phrasings: كوبلن بيطقطق | clicking when turning W245 | طقطقة كوبلن خارجي] [aliases: كوبلن, طقطقة, ملفات, cv joint, clicking, بتطقطق]', '{"category":"عفشة وكبالن","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('رجة واهتزاز على سرعة 50-80 — الكوبلن الداخلي (الصليبة الثلاثية Tripod) متآكل. الاعراض: رجة من 50 كم وانت طالع، دبة قوية لما تنقل من R لـ D. الحل فك عمود الكوبلن وتنظيف وتشحيم او تغيير صليبة. تكلفة العمود كامل استيراد . [phrasings: اهتزاز في الطلعة | vibration 50km/h W245 | دبة مع R و D] [aliases: رجة, اهتزاز, كوبلن, vibration, cv]', '{"category":"عفشة وكبالن","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('دبة في المطبات قدام — بطاحات ومساعدين امامي وبيض مقصات مشهورة في W245. شيك على جلب المقصات والشدادات. [aliases: خبطة, قدام, مطبات, مساعدين, shock, strut, front]', '{"category":"عفشة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('المياه بتنقص ومفيش تسريب ظاهر والحرارة مش بتسخن — اشهر مشكلة حرارة في W245: هاوسينج الثرموستات بلاستيك وبيشقق. الاعراض: نقص مياه مستمر بدون بقعة واضحة، مؤشر الحرارة يفضل على 60-70 ومش بيسخن بسرعة، ريحة كولانت حلوة، كود P0128. الحل تغيير الهاوسينج كامل بالثرموستات والجوان. التكلفة: قطعة + 1000-2000 مصنعية. لازم كولانت اصلي MB 325.0 فقط. [phrasings: thermostat housing leak W245 | نقص مياه | كود P0128 | الثرموستات] [aliases: ثرموستات, مياه, بتنقص, حرارة, thermostat, coolant]', '{"category":"حرارة وموتور","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('حرارة بتعلى في الزحمة وبقع مياه خضرا تحت العربية — قربة المياه بتشرخ (عيب بلاستيك مرسيدس)، طلمبة المياه بليتها تبوظ، خراطيم نشفت. الاعراض: حرارة في الزحمة، بقع خضرا، صوت ونة. الحل: قربة ، طلمبة مياه 5000-8500 + مصنعية 1500، رادياتير 3000-6000. الوقاية: فحص مستوى الكولانت اسبوعيا. [aliases: طلمبة مياه, مياه, حرارة, بقع, water pump, coolant, بتسخن]', '{"category":"حرارة وموتور","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('العربية بتغيب في الدوارة وبتقطع — ريلاي طلمبة البنزين فيوز 7 (25A) او الطلمبة نفسها. شيك على الفيوز والريلاي K تحت الكرسي.', '{"category":"موتور","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('تصليح بوردة فتيس CVT لحام بارد - حل الماني رخيص — الحل الالماني الرخيص اللي مش موجود في المنتديات الانجليزي: 90% من اعطال CVT سببها لحام بارد Kalte Lötstellen على بوردة الـ TCU المغمورة في الجيل داخل الفتيس، مش تآكل ميكانيكي. المنتدى الالماني Motor-Talk ينصح: فك الكرتيرة والـ valve tray بنفسك وارسال البوردة فقط للتصليح في المانيا بـ فقط (STG24.de و ABS-Steuergeraete.de و 888ch-Lab.ch) بدل ثمن وحدة جديدة + 400 مصنعية عند مرسيدس. عندهم نظام kein Erfolg = keine Kosten لو محروقة ما تدفعش. بيرجع بضمان سنتين. التوفير 80%. [phrasings: Getriebe Werkstatt aufsuchen رخيص | kalte Lötstellen CVT W245 | تصليح بوردة الفتيس] [aliases: بوردة الفتيس, لحام, solder, valve body]', '{"category":"فتيس CVT - حل الماني رخيص","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('تغيير حساسين الفتيس Y3/9b4 و Y3/9b5 لحام — منتدى بولندي وروسي: الحساسين نفسهم بيتكسروا، تشتري حساسين جديدين Y3/9b4 Secondary و Y3/9b5 Output وتلحمهم على البوردة القديمة بدل تغيير البوردة كاملة. اللحام محتاج فني الكترونيات شاطر. ده حل DIY أرخص من تغيير الوحدة كاملة. [aliases: حساس فتيس, لحام, sensor, valve body]', '{"category":"فتيس CVT - حل بولندي DIY","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('التكييف بيهرب فريون ومش لاقي التسريب - حل بدون فك طابلوه — الحيلة الالمانية: ثلاجة W245 بتهرب 775 جرام فريون كل 4-5 شهور والـ UV مش بيكشفها لانها جوه الطابلوه وبتنزل مع مياه الفايظ. بدل فك طابلوه ، استخدم مادة ERRECOM Extreme Ultra ( ) بتسد ثقوب 0.3mm في المعدن والمطاط. بتتفاعل مع الرطوبة مكان التسريب فقط وتعمل Patch. اعضاء Motor-Talk: ''Funktionieren tut das Dichtmittel sehr gut! Habe ich schon alles mögliche wieder dicht bekommen und die sind noch viele Jahre gelaufen''. كشف التسريب الصح بالماني: استخدم نيتروجين + هيدروجين 95%/5% مع جهاز Schnüffler بدل UV. تكلفة المادة مع الشحن مقابل فك طابلوه. [aliases: تكييف, سيلانت, sealant, تسريب]', '{"category":"تكييف - حل الماني رخيص بدون فك طابلوه","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('صوت خشخشة اول ما ادور الصبح بتروح بعد ثانيتين — مشهور في M266 (B150/B170/B200): شداد الجنزير الهيدروليكي بيفضى زيت لو فلتر الزيت بدون بلف راجع او زيت تقيل 10W-40. الاعراض: خشخشة 1-3 ثواني على البارد، بعدين مع الوقت كود P0016/P0017 وضعف سحب. الحل الرخيص: غير زيت فورا 5W-30 بمواصفة MB 229.5 + فلتر اصلي ببلف راجع + غير الشداد A2660520216 (INA 552014810) حوالي . لو الجنزير ممدود لازم طقم كامل (جنزير+شداد+مجرتين) ولازم تنزيل الموتور والفتيس لتحت 8-12 ساعة مصنعية ، طقم كامل . الوقاية: غيار زيت كل 7000 كم في مصر. [phrasings: جنزير الكاتينة W245 | M266 timing chain rattle | صوت خشانة على البارد] [aliases: خشخشة, جنزير, كاتينة, بارد, صبح, rattle, chain, timing, tensioner]', '{"category":"محرك M266 - كاتينة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":"P0016"}'),
('الموتور بياكل زيت — M266 بياكل زيت بعد 120 الف بسبب جلد صباب ناشف وشنبر. شيك بلف التبخير PCV، لو مسدود يزود اكل الزيت. الحل طقم شنبر وجلد صباب او موتور استيراد . [aliases: زيت, بياكل, دخان, ازرق, oil, consumption, smoke, نقص زيت]', '{"category":"محرك M266","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('كود P0420 وضعف سحب والعربية مكتومة — P0420 كفاءة علبة البيئة ضعيفة - مشهور جدا في W245 بسبب بنزين فيه كبريت. الاعراض: سحب ضعيف في المطالع، استهلاك بنزين زاد 15-25%، ريحة كبريت/بيض فاسد، خشخشة من تحت على البارد (فحم متكسر). الاسباب: بنزين وحش، زيت بيدخل العلبة، بوجيهات تالفة تحرق الفحم فوق 1370 درجة، حساس شكمان خلفي بايظ. الحل قبل ما تغير علبة: قيس Fuel Trim وقارن حساس امامي/خلفي، جرب منظف Liqui Moly Catalytic Clean ، او تنظيف هيدروجيني 800-1500، او سبيسر O2 Spacer يطفي اللمبة . حساس شكمان خلفي Bosch اصلي 2500-4500 ارخص من العلبة. علبة جديدة اصلي A1694900519 غالية، استيراد . [phrasings: علبة البيئة مسدودة W245 | P0420 catalytic | العربية مكتومة في المطالع] [aliases: علبة البيئة, P0420, كتاليتيك, catalytic, مكتومة]', '{"category":"علبة البيئة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"P0420"}'),
('العربية بتغيب دوارة وبتفصل فجأة وهي ماشية — حساس الكرنك A0031532828 مكانه خلف الموتور بين الموتور والفتيس مسمار واحد T30. الاعراض: تأخير دوارة على البارد، تبطيل مفاجئ وهي ماشية، RPM بيرقص في السلانسيه، كود P0335/P0336. السبب زيت على الفيشة وحرارة. الحل: فكه نضف برادة حديد من عليه ونضف الفيشة بAKAI، لو بايظ غيره Bosch 0261210170 سعره اصلي 2500-4000، تجاري 1200-1800، استيراد 700-1000، مصنعية 200-400 ولا يحتاج برمجة. [phrasings: حساس الكرنك W245 | P0335 crankshaft sensor | العربية بتبطل لوحدها] [aliases: كرنك, بتفصل, بتغيب, دوارة, crank, sensor, stall, P0335]', '{"category":"حساسات - كرنك","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":"P0335"}'),
('لفة مارش طويلة وخمول خشن ومش بتعدي 3000 لفة — حساس الكامة P0340/P0341 - في W245 فيه 2 Inlet و Outlet. الاعراض: مارش طويل، خمول خشن، يدخل Notlauf مش بيعدي 3000 RPM. السبب زيت وسخ او سلك مقطوع. الحل تغيير الحساس وتنظيف الفيشة. [aliases: كامة, دوارة, P0340, cam, sensor]', '{"category":"حساسات - كامة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('استهلاك بنزين عالي وريحة بنزين ني — حساس الشكمان الامامي (O2) لو بايظ يدي قراءة غلط ويزود بنزين. كود P0130/P0136. شيك على الفيشة والضفيرة، لو بايظ غيره Bosch.', '{"category":"حساسات - شكمان","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('بارومة في القنطرة الخلفية W245 — عيب مصنعي خطير في W245/W169: القنطرة الخلفية Hinterachsträger علبة مقفولة بتجمع طين ومياه وملح من جوه وتتآكل من الداخل للخارج، من بره تبان سليمة ومن جوه مخرومة. الاعراض: العربية بتترفض في الفحص، لما تفك الفردة وتبص بلمبة جوه الماسورة تلاقي صدأ واخرام. السبب طبقة حماية ضعيفة من المصنع وفي امريكا فيه قضية Class Action. رقم القطعة A1693500600 / A1693500500. الحل: استيراد مستعمل نظيف من اوروبا في مصر، جديد اصلي + 4 جلب + ظبط زوايا. الوقاية: اي قنطرة جديدة لازم تترش شمع WAX داخلي وخارجي وتخرم خرم 8مم في اوطى نقطة لتصريف المياه. [phrasings: Hinterachsträger Rost W245 | rear subframe rust W245 | القنطرة الخلفية متآكلة] [aliases: قنطرة, بارومة, subframe, rust, خلفي]', '{"category":"قنطرة خلفية - بارومة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('دبدبة ورا وبتعوم من ورا مع الفرامل — اعراض كسر او تآكل قواعد المقصات في القنطرة الخلفية: دبدبة وطقة ورا كأن الشنطة فيها حاجة بتخبط، تعويم وعدم ثبات والعربية بترمي يمين/شمال مع الفرملة الجامدة fishtailing، عجلة خلفية قالبة لجوه Negative Camber وفاتحة لبره، طقطقة مع الطلعة والفرملة. لو الاعراض دي موجودة وقف العربية فورا القنطرة ممكن تتكسر. [aliases: قنطرة, دبدبة, تعويم, subframe, خلفي]', '{"category":"قنطرة خلفية - اعراض","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('جلبة الدونجل الخلفية بايظة اغير جلبة ولا دونجل كامل؟ — جلبة الدونجل الخلفية في W245 هي اللي ماسكة الدونجل (المقص الطولي اللي شايل العجلة الخلفية) في القنطرة. لما تبوظ بتعمل: الاعراض:
- طقة و دبدبة ورا في المطبات كأن في حاجة سايبة في الشنطة
- العجل اللي ورا بياكل من جوه (Negative Camber)
- العربية بتعوم من ورا وبتحدف مع الفرامل
- طقطقة مع الطلعة والفرملة امتى تغير جلبة بس وامتى دونجل كامل؟ 1- غير جلبة بس لو:
- الدونجل نفسه سليم مش معوج ولا فيه بارومة
- مكان الجلبة في الدونجل مش مبوش ولا موسع
- البلي الخلفي سليم
- الميزانية ضيقة - الجلبة Lemforder اصلي للواحدة، الدونجل كامل استيراد 2- غير دونجل كامل لو:
- الدونجل معوج من مطب جامد او خبطة
- فيه بارومة في الدونجل نفسه (مشهور في W245)
- مكان الجلبة وسع من كتر الفك والتركيب وبقى مبوش حتى مع جلبة جديدة
- البلي الخلفي قافش ومكانه بايظ - ساعتها اوفر تجيب دونجل كامل بالبلي ايه اللي هيحصل لو غيرت جلبة بس؟
- لو ركبت صح هترجع العربية مظبوطة 100% وتقعد 60-80 الف كم
- لو ركبت غلط (وهي دي الكارثة) الجلبة هتتقطع في اسبوع وترجع نفس المشكلة التركة الاهم اللي انت قولتها وده كلام صنايعي فاهم:
لازم تربط مسمار الجلبة والعربية محملة مش مرفوعة! ليه؟ الجلبة دي فيها كاوتش ملفوف على جلبة حديد داخلية. لما تربط والعربية مرفوعة في الهوا، الكاوتش بيكون ملوي ومشدود. اول ما تنزل العربية على الارض وتحمل، الكاوتش بيتقطع من جوه وخلال اسبوع المسمار يتكسر او الجلبة تتفرتك. الصح:
- تركب الجلبة بصابون سايل مش شحم ولا زيت (الزيت بياكل الكاوتش)
- تدخلها بمكبس مش دق
- تهوي المسمار وانت رافع
- تنزل العربية على الارض او على رامب او تحط كوريك تحت الدونجل وترفعه لحد ما العربية تبقى في وضع التحميل الطبيعي (العجل محمل)
- وبعدين تربط المسمار بعزم 70 نيوتن + 90 درجة (او جامد بايدك + ربع لفة)
- بعدها لازم تظبط زوايا خلفي ضروري نصيحة اذكى واوفر:
- هات جلبة Lemforder او TRW الماني - اوعى تجيب صيني او بولي يوريثان ناشف هيخلي العربية تدب
- غير الجوز مع بعض يمين وشمال حتى لو واحدة بس بايظة - التانية على وشك
- بعد التركيب متجريش 100 كم الاولى - سيب الجلبة تطبع
- لو هتغير دونجل كامل هات استيراد اوروبي نضيف من اقرب مركز صيانة متخصص مرسيدس واتأكد انه نفس رقم W245 مش W169 التكلفة في مصر 2025:
- جلبة Lemforder: 800-1200 الواحدة
- مصنعية بالمكبس وظبط زوايا: 500-800
- دونجل كامل استيراد بالبلي: 3000-5000
- ظبط زوايا خلفي: 200-300 [phrasings: دبدبة ورا في المطبات | العجل اللي ورا بياكل من جوه | العربية بتحدف ورا | rear trailing arm bushing W245 | جلبة الدونجل بتتكسر بسرعة] [aliases: جلبة, دونجل, دبدبة, bushing, trailing arm, خلفي]', '{"category":"عفشة خلفية - جلبة الدونجل","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('شاشة العداد اللي في النص باهتة ومش باينة في الحر — اشهر عيب في عداد W245/W169: الشاشة اللي في النص (اللي بتكتب الحرارة والكيلومتر) بتبقى باهتة في الحر وبعدين تسود خالص وتبقى بيضا فاضية. السبب الشاشة نفسها نوعها تعبان وبتتأثر بالحرارة - بتبدأ في الصيف وتفضل لحد ما تبقى دائمة. امتى تصلح وامتى تغير عداد كامل؟ 1- لو الشاشة بس باهتة والعدادات والمؤشرات شغالة: تصلح الشاشة بس - اوعى حد يقولك غير عداد كامل. الحل الواقعي في مصر:
- الشاشة اسمها Minitools SEPDISP08-7V (فيه 7V و 8V لازم تظبطها) - بتتباع على AliExpress، وفي مراكز صيانة متخصصة في مرسيدس عند بتوع قطع غيار العدادات.
- التصليح في اقرب مركز صيانة متخصص مرسيدس عند بتوع العدادات (اسأل على ''تصليح شاشة عداد A-Class/B-Class'') مصنعية وبيغيرهالك في نص ساعة.
- لو هتعملها بنفسك: فك العداد بخطافين رفيعين من الجنبين (زي مفك رفيع)، فك الفيشة، فك 6 مسامير توركس، غير الشاشة ونضف الكابل الفلات، وركب. فيه فيديو على يوتيوب ''W245 instrument cluster display replacement'' شارحها خطوة بخطوة. 2- لو العداد كله فاصل ولا لمبة بتنور: شيك على فيوز رقم 3 (7.5A) و 22 (7.5A) في العلبة تحت رجل الراكب، وبعدين فيوز SAM 29 و 66. لو الفيوزات سليمة يبقى SAM او العداد نفسه. 3- لو العداد بيخرف (مؤشرات بترقص، لمبات بترعش): ده لحام بارد في البوردة - بيتفك ويتلحم في اقرب مركز صيانة متخصص مرسيدس. نصايح ذكية وانت بتغير الشاشة:
- افصل البطارية السالب و استنى 15 دقيقة قبل ما تفك العداد عشان الايرباج
- متفتحش كونتاك والعداد مفكوك - هيسجل عطل ايرباج وهتحتاج جهاز يمسحه
- متلمسش البوردة بايدك فيها شحنة - البس جوانتي
- صور الكيلومتر قبل الفك
- لو هتجيب عداد استيراد لازم يكون نفس الموديل ونفس البنزين/ديزل ونفس الاوتوماتيك/مانيوال، ولازم تنقل الكيلومتر القديم بالجهاز (Star Diagnosis) عند حد متخصص - متسيبش الكيلومتر مختلف هتعمل مشكلة في الفحص [phrasings: عداد W245 الشاشة باهتة | LCD display fading W245 | شاشة العداد مش شغالة | instrument cluster display W169 W245 repair] [aliases: شاشة العداد, عداد, LCD, cluster, display]', '{"category":"عدادات - شاشة العداد","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('شاشة الكاسيت سودة ومفيش صوت — شاشة الكاسيت في W245 نوعين: Audio 20 العادي و COMAND NTG2 اللي بشاشة كبيرة. مشاكلها: الاعراض:
- الشاشة رعشت وبعدين اسودت ومفيش صوت خالص
- الشاشة سودة بس الصوت شغال
- الشاشة بتعلق على لوجو مرسيدس الاسباب والحل بالترتيب من الارخص للاغلى (جرب بالترتيب): 1- بطارية ضعيفة: لو البطارية اقل من 12V الكاسيت بيفصل حماية. قيس البطارية الاول - لو ضعيفة غيرها. 2- فيوز: فيوز رقم 33 (15A) للكاسيت و فيوز 38 و 53 للولاعة بيغذي الكاسيت ساعات. شيك عليهم في العلبة تحت رجل الراكب. 3- اعادة تشغيل اجباري: دوس على زرار الباور 10 ثواني لحد ما يعمل Restart. او افصل كابل البطارية 10 دقايق ورجعه (هتحتاج كود الكاسيت لو عندك). 4- فيشة MOST الفايبر: ورا الكاسيت فيه كابل فايبر برتقالي (MOST ring) لو مهزوز او فيه جهاز من الحلقة بايظ (بلوتوث، صوت، تليفون) الحلقة كلها بتفصل والشاشة تسود. فك الكاسيت واتأكد الفيشة راكبة، ولو عندك بلوتوث تحت الكرسي افصله وجرب. 5- وحدة AGW (Audio Gateway) اللي في الشنطة: في W245 الصوت مش من الكاسيت نفسه، من وحدة AGW في الشنطة ورا. لو باظت الشاشة تفضل سودة. اعراضها: الكاسيت بينور وبعدين يطفي. حلها استيراد من اقرب مركز صيانة متخصص مرسيدس . امتى تغير شاشة بس وامتى جهاز كامل؟
- لو الشاشة مكسورة او فيها خطوط: غير شاشة بس - بتتباع شاشة COMAND LCD لوحدها وبتتركب.
- لو الجهاز بيسخن ويفصل: ده بوردة - يتصلح في اقرب مركز صيانة متخصص مرسيدس عند بتوع كاسيتات مرسيدس .
- لو جبت جهاز استيراد: لازم نفس رقم NTG ونفس الفيشة، ومش محتاج برمجة في W245 القديم غالبا بس لازم تكوده لو فيه بلوتوث. نصيحة اوفر: كتير من الناس في مصر بيلغوا COMAND ويركبوا شاشة اندرويد 9 بوصة بفريم W245 بـ فيها CarPlay وبتشتغل على نفس الفيش بدون تقطيع. اوفر من تصليح COMAND لو بايظ جامد. [phrasings: COMAND black screen W245 | شاشة Audio 20 فاصلة | الكاسيت فصل مرة واحدة] [aliases: كاسيت, شاشة, COMAND, radio, screen]', '{"category":"شاشة الكاسيت COMAND","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('لمبة الايرباج SRS منورة على طول — اشهر عيب ايرباج في W245: حصيرة حساس وزن مقعد الراكب B48 بتتشقق من الحرارة والعمر. الاعراض: لمبة SRS حمرا ثابتة ورسالة Werkstatt aufsuchen وكود 9022. واحيانا تطفي وتنور مع المطبات بسبب فيشة صفرا تحت الكرسي مهزوزة. امتى تصلح وامتى تغير؟ لو فيشة مفكوكة او عليها اكسدة تتنضف وتتثبت ويتمسح العطل بجهاز يدعم SRS. لو الحصيرة نفسها قاطعة ومقاومتها مفتوحة لازم تتغير كاملة - ممنوع تركيب محاكي Emulator لانه بيلغي حماية الطفل وبيسقط في الفحص. نصيحة حرجة: قبل اي شغل في الايرباج افصل كابل البطارية السالب واستنى 15 دقيقة لتفريغ المكثفات، وممنوع تحط المفتاح في الكونتاكت اثناء فك فيش الكراسي، وممنوع تقيس كبسولة الايرباج بالافوميتر العادي ممكن تفجرها. افضل الانواع: حصيرة اصلية Mercedes OE او بديل OE من Bosch / TRW / Autoliv / Continental بفيش اصلية TE Connectivity. [phrasings: لمبة SRS شغالة W245 | كود B48 حساس مقعد الراكب | SRS Fehlermeldung] [aliases: ايرباج, SRS, لمبة, حساس كرسي, airbag, seat]', '{"category":"ايرباج و SRS - حساس الكرسي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('لمبة ايرباج مع لف الطارة او مع فتح الباب — اكواد 9223 / 9243 / 900B مقاومة عالية في دائرة الايرباج الجانبي او شريط الطارة Clock Spring. الاعراض: لمبة SRS تنور مع لف الطارة للاخر، او مع فتح وقفل الباب، كلاكس بيفصل احيانا، مثبت سرعة بيفصل. السبب: شريط الطارة بيتقطع من كتر اللف، او ضفيرة تحت الكرسي او في قائم الباب فيها سلك مكسور. الحل: فحص مقاومة الدائرة بجهاز Star - لو شريط الطارة هو السبب يتغير كامل. افضل نوع اصلي Mercedes او Valeo / Bosch. نصيحة: لما تغير شريط الطارة لازم الطارة تكون في النص بالظبط والعجل عدل، ولو اتركب لفة زيادة هيتقطع تاني اول ما تلف للاخر. توجه لاقرب مركز صيانة متخصص مرسيدس. [aliases: ايرباج, SRS, شريط, طارة, airbag, clock spring]', '{"category":"ايرباج و SRS - شريط الطارة والجانبي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('الكاسيت شغال بس مفيش صوت خالص — في W245 الصوت مش من الكاسيت نفسه من وحدة AGW اللي هي ماستر حلقة MOST الضوئية. الاعراض: الشاشة شغالة وتقلب راديو و CD بس مفيش صوت من اي سماعة، صوت حزام الامان والباركنج بيختفي، CD بيقف على 0:00. الاسباب: AGW سخن او دخله رطوبة، فيوز AGW فاصل، بطارية ضعيفة اقل من 12 فولت، تركيب شاشة اندرويد بدون برمجة MOST سايب الحلقة مفتوحة. امتى تصلح وامتى تغير؟ لو تهنيج سوفت وير يتعمل فصل بطارية 15 دقيقة ثم MOST Reset بجهاز Star وترتيب الحلقة AGW-Phone-COMAND وحفظ. لو AGW بيسخن جدا او لمبة MOST OUT مش بتطلع ضوء احمر في الضلمة يبقى تالف داخليا ويتغير. نصيحة حرجة: ممنوع تتني كابل الفايبر البرتقالي MOST - اقل تنية بتبوظه، ولازم بعد تركيب وحدة جديدة تتعرف على الحلقة بجهاز متخصص. افضل الانواع: وحدة اصلية Becker BE 7000 / BE 7100 او مرسيدس OE، او بديل مجرب من اقرب موزع معتمد. [phrasings: MOST ring open circuit W245 | AGW not reachable | الكاسيت منور ومفيش صوت] [aliases: كاسيت, صوت, MOST, radio, amplifier]', '{"category":"راديو وصوت - MOST","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('زجاج باب بيعلق وسنتر باب واحد مش شغال — عيب مشهور في W245: ضفيرة الباب بين الباب والقائم السلك النحاس العادي بينشف ويتكسر من كتر الفتح والقفل. الاعراض: زجاج باب واحد يعلق ويشتغل مع حركة الباب، سنتر لوك باب واحد مش بيستجيب، سماعة بتقطع، لمبة ايرباج او باب مفتوح بتنور متقطع. امتى تصلح وامتى تغير؟ لو سلك او اتنين مقطوعين والعزل طري تتعمل وصلة اصلاح. لو اكتر من 3 اسلاك مقطوعة والعزل ناشف ومشقق لازم ضفيرة باب كاملة. نصيحة حرجة: افصل البطارية وفك فيشة الباب الرئيسية، ممنوع شريط لحام بلدي - الصح قص السلك لمكان مفيهوش انثناء ولحام بقصدير بسلك سيليكون مرن رفيع الشعيرات نفس المقاس وتغطية بـ Heat Shrink بصمغ داخلي، ومكان اللحام يكون خارج منطقة الانثناء المتحركة داخل الباب او داخل القائم، وسيب Loop بسيط جوه الجراب المطاطي. افضل الانواع: طقم اصلاح اصلي مرسيدس او VEMO / Febi Bilstein المخصص Kabelbaum-Reparatursatz بسلك سيليكون مجدول مقاوم حرارة. [phrasings: Kabelbruch Tür W245 | ضفيرة باب مقطوعة | زجاج بيشتغل ويفصل مع فتح الباب] [aliases: زجاج, سنتر, باب, ضفيرة, window, wiring, door, زجاج الباب, سنتر الباب, ضفيرة الباب, door harness, window not working]', '{"category":"ضفاير - باب","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('نور النمرة والمساحات الخلفية بتعلق مع فتح الشنطة — ضفيرة الشنطة الخلفية في المفصلة بتتكسر بنفس فكرة ضفيرة الباب. الاعراض: نور النمرة بيفصل، مساحة خلفية بتعلق، سنتر الشنطة مش شغال، لمبة الشنطة مفتوحة بتنور متقطع. الحل نفس طريقة ضفيرة الباب: وصلة اصلاح بسلك سيليكون مرن خارج منطقة الانثناء، ولو الضفيرة ناشفة تتغير كاملة. توجه لاقرب مركز صيانة متخصص مرسيدس. [aliases: شنطة, نور نمرة, مساحات, tailgate, wiring]', '{"category":"ضفاير - شنطة خلفية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('زجاج باب واحد مش شغال والسنتر والمراية فاصلة — وحدة تحكم الباب الامامي N69/1 شمال و N69/2 يمين - بوردة راكبة على ماكينة الزجاج. الاعراض: زجاج باب واحد لا يرفع ولا ينزل نهائي والسنتر والمراية من نفس الباب فاصلة، رسالة FRONT LEFT/RIGHT MALFUNCTION، سماعة الباب تقطع. الاسباب: دخول مياه من جلدة الزجاج للوحدة، اكسدة في فيشة 20 بن بين الباب والقائم، انقطاع LIN BUS بين وحدة الباب و SAM، فيوز Door Module ضارب بسبب موتور زجاج بيسحب امبير عالي. امتى تصلح وامتى تغير؟ لو اكسدة او لحام بارد يتنضف ويتلحم ويتعزل. لو احتراق في المعالج او مياه اكلت البوردة يتغير. نصيحة حرجة: لا تركب وحدة مستعملة بدون مطابقة Hardware/Software - وحدات W169 تشتغل بس تختلف في الطي والاضاءة وتعمل فقدان LIN. افحص الضفيرة المطاطية بين الباب والهيكل الاول 90% من اعطال الاتصال منها. افضل الانواع: اصلي مرسيدس OE او Continental / Bosch / Hella. [phrasings: DCM failure W245 | FRONT MALFUNCTION | وحدة تحكم الباب A1699000700] [aliases: باب, سنتر, زجاج, مراية, door, control unit, وحدة الباب, door module, مراية كهربا]', '{"category":"ابواب - كنترول باب","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"B1850"}'),
('صوت طحن في الباب والزجاج بيميل وبيقع جوه — ماكينة رفع الزجاج في W245 البكرة البلاستيك البيضا بتتكسر مع الحرارة. الاعراض: صوت طحن وطقطقة جوه الباب والزجاج ثابت، الزجاج بيميل على جنب وينزل بصعوبة ثم يقع جوه الباب. السبب بكرة وسلك الماكينة. امتى تصلح وامتى تغير؟ لو البكرة بس مكسورة ممكن طقم اصلاح بكرة وسلك، لو السكة معوجة او الموتور ضعيف غير ماكينة كاملة. نصيحة: وانت بتركب شحم السكة بشحم سيليكون مش شحم عادي، وظبط الزجاج في المجرة قبل الربط. افضل الانواع: اصلي مرسيدس او Brose / Valeo / Magneti Marelli. [aliases: زجاج, ماكينة زجاج, باب, window, regulator, ماكينة الزجاج, زجاج واقع, زجاج بيميل, window regulator, window stuck]', '{"category":"ابواب - ماكينة زجاج","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('زرار الزجاج شغال في اتجاه واحد او لازم تدوس جامد — لوحة مفاتيح باب السائق A1698206410 - زر واحد او اكتر محتاج ضغط قوي او شغال اتجاه واحد بس او فاقد خاصية اللمسة الواحدة Auto. الاسباب: تآكل الطلاء المطاطي المشهور في W169/W245، اكسدة نقاط التلامس من غبار، كسر لحام داخلي، سوائل مسكوبة على مسند الذراع، مياه من جلدة الزجاج. امتى تصلح وامتى تغير؟ لو زر بلاستيك مكسور بس يتغير غطاء الزر وتنضيف بمنظف الكترونيات Contact Cleaner. لو فشل اتصال داخلي ولا يلتقط موديول الباب اشارة المفتاح في Data Stream يتغير كامل. نصيحة حرجة: لا تفك الازرار بمفك وهي راكبة - فك غطاء الباب وفك توركس لوحة المفاتيح وفصل الفيشة بالضغط على اللسان واختبر الاشارة بجهاز قبل الحكم. افضل الانواع: اصلي مرسيدس A1698206410 / A2518200510 او VDO / Valeo / Bosch. [phrasings: مفتاح زجاج باب السائق بيعلق | A1698206410 switch failure | فقدان Auto Up/Down] [aliases: زرار زجاج, مفتاح زجاج, باب, switch, window]', '{"category":"لوحة تحكم الابواب","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":"B1056"}'),
('المفتاح مش بيلف الصبح في البرد — اشهر عطل كونتاكت في W245/W169: الصبح والبرد المفتاح لا يدور نهائي وبعد 5-15 دقيقة يفك فجأة. او المفتاح يدور بدون اي استجابة لا طبلون ولا سلف. السبب تآكل لحامات داخلية في بوردة EZS وضعف مكونات من حرارة واهتزاز، او بطارية ضعيفة او جمب ستارت والمفتاح جوه الكونتاكت مسح الذاكرة. الاكواد: B1703 تراسسوندر المفتاح، B2100، B1760، 9031 عطل داخلي EZS، 9006. امتى تصلح وامتى تغير؟ 95% من الحالات قابلة للتصليح على مستوى البوردة مع الاحتفاظ بنفس المفاتيح بدون برمجة STAR بعد التركيب - ده الحل المفضل. الاستبدال فقط لو الذاكرة فقدت نهائي بسبب Surge. نصيحة حرجة: لا تجرب المفتاح التاني باستمرار في EZS شاك به عطل - EZS المعطوب ممكن يخرب المفتاح نفسه وتخسر المفتاحين مع بعض. افحص البطارية اولا وتوجه لاقرب مركز صيانة متخصص مرسيدس عنده STAR XENTRY لقراءة EZS. افضل الانواع: اصلي مرسيدس A1695451908 / A1695451108 او تصليح الكتروني احترافي مع تقوية نقاط الضعف، بديل VDO / Continental. [phrasings: EZS لا يدور في البرد W245 | المفتاح قاسي | لا يوجد طبلون ولا سلف] [aliases: مفتاح, كونتاكت, بارد, مش بيدور, ignition, key, EZS]', '{"category":"كونتاكت EZS/EIS","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"B1703"}'),
('Key Not Recognized والطارة مقفولة — المفتاح غير معروف والطارة مقفولة ولمبة سكان مضاءة والسنتر بيلخبط - السيارة تشتغل بعد عدة محاولات. السبب فقدان مزامنة بين EZS و SAM و TCU بسبب بطارية ضعيفة او رطوبة. الحل تصليح ذاكرة EZS واعادة مزامنة المفاتيح بجهاز متخصص. ممنوع فك Steering Lock بدون تحرير كهربائي هتكسره. توجه لاقرب مركز صيانة متخصص مرسيدس. [aliases: مفتاح, كونتاكت, طارة مقفولة, key, EZS, steering lock]', '{"category":"كونتاكت - فقدان ذاكرة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('لوحة التكييف فاصلة او المراوح شغالة على طول — لوحة تحكم المناخ في W245: لو فصلت او المراوح شغالة سرعة واحدة او اتجاهات الهواء مش بتتغير. الاسباب: فيشة خلف اللوحة مهزوزة، مقاومة بلاور Blower Regulator تحت الطابلوه بايظة، موتور توزيع هواء صغير بايظ. الحل: فحص فيوز 40 و 41، فك اللوحة وتنظيف الفيشة، تغيير مقاومة البلاور افضل نوع Behr / Valeo / Bosch. نصيحة: لو غيرت مقاومة البلاور غير فلتر التكييف معاها عشان لو مسدود بيسخن المقاومة تاني. [aliases: تكييف, لوحة التكييف, مراوح, بلاور, blower, climate, مراوح التكييف, blower resistor, climate panel, مروحة سرعة واحدة]', '{"category":"مناخ - لوحة التكييف","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('كنترولات العربية - امتى نصلح وامتى نبرمج — W245 فيها كنترولات: ECU موتور، TCU فتيس CVT 722.8 داخل الجيربكس Y3/9n1، SAM امامي وخلفي، ESM عصا فتيس N15/5، EZS كونتاكت، DCM ابواب، SRS ايرباج. الاعراض العامة: لمبة اعطال ثابتة، دخول Limp Mode، رسالة Visit Workshop، توقف وظائف متعددة مع بعض. الاكواد المشهورة: P0657 تغذية بلوف فتيس، P0730 نسبة تعشيق، P0722 حساس سرعة، P240C اشارة CAN من عصا الفتيس غير معقولة، P1856 وضع عصا غير منطقي، P1872 انقطاع CAN من TCU. امتى تصلح وامتى تغير؟ لو كود حساس واحد Y3/9b4 / Y3/9b5 ممكن اصلاح لحام او تغيير حساس واعادة برمجة. لو اكواد كتير مع بعض مع زيت محروق اسود داخل فيشة الكنترول يفضل استبدال. نصيحة حرجة: ممنوع تركيب كنترول مستعمل 722.8 برقم A1695451032 بدون عمل Virgin وبرمجة SCN Online بجهاز Xentry - اي لوحة غير مبرمجة هتدي نفس الاكواد. لازم تغيير زيت CVT اصلي وفلتر وتجفيف فيشة الفتيس قبل البرمجة. افضل الانواع: Continental / Bosch اصلي، حساسات VDO Siemens، زيت اصلي مرسيدس A001 989 46 03. [aliases: كنترول, برمجة, ECU, TCU, SAM]', '{"category":"كنترولات وبرمجة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"P0657"}'),
('قائمة كاملة باكواد اعطال W245 — تم تجميع 58 كود عطل مؤكد لـ W245 من كتالوج مرسيدس الاصلي وورش متخصصة - مقسمة محرك وفتيس وبودي وشاسيه. كل كود فيه وصف عربي وانجليزي ونصيحة وافضل نوع قطعة. راجع ملف الاكواد المنفصل للتفاصيل الكاملة. [aliases: اكواد, قائمة الاكواد, codes, fault code list]', '{"category":"قائمة اكواد اعطال شاملة - 60 كود","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('النور الواطي ضعيف جدا بالليل حتى لو لمبة جديدة — عيب مشهور W245: العاكس الداخلي Reflector بيقشر ويسود من الحرارة والعدسة بتصفر. الاعراض: نور واطي ميت حتى مع لمبة جديدة، رسالة Abblendlicht defekt، فيشة اللمبة سايحة. امتى تصلح وامتى تغير؟ لو العدسة بس مغيمة تلميع وطبقة UV وحماية. لو العاكس مقشر او مسود من جوه لازم تغير بروجكتور كامل بكت ترميم او فانوس كامل - شراء فانوس استيراد قديم نفس العيب هيرجع. نصيحة حرجة: وانت بتفك الفانوس فك وش الاكصدام جزئيا متشدش عافية، ممنوع تلمس زجاج اللمبة بايدك الدهون بتحرقها، نضف الارضي تحت الفانوس وحط شحم سيليكون خفيف على جوان الفانوس عشان ما يدخلش بخار، ولازم رجلاش بعد التركيب. افضل الانواع: فانوس Automotive Lighting / Hella اصلي، لمبات Osram Night Breaker Laser او Philips Xtreme Vision او Bosch Gigalight، للزينون Bi-LED بكت Canbus. [phrasings: فانوس امامي ضعيف W245 | العدسة مصفرة | Abblendlicht defekt] [aliases: نور, فانوس, ضعيف, headlight, lens]', '{"category":"مصابيح - امامي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":"B1703"}'),
('الفانوس الخلفي بيدخل مياه ولمبة الاستوب بتعلق — الفانوس الخلفي W245 بيدخل مياه بسبب جوان ناشف وفيشة مملحة بتمليح. الاعراض: مياه جوه الفانوس، لمبة استوب بتعلق او رسالة Bremslicht defekt، اشارة سريعة. الحل فك الفانوس نضف الجوان وغيره، نضف الفيشة بسبراي الكترونيات وعزلها بشحم سيليكون، لو البوردة مصدية غير الفانوس. لمبات داخلية فاصلة شيك فيوز 14 و 28. افضل الانواع: فانوس Hella / Magneti Marelli، لمبات Osram / Philips. [aliases: فانوس خلفي, مياه, استوب, tail light, فانوس خلفي مياه, tail light water, استوب بيعلق]', '{"category":"مصابيح - خلفي وداخلي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('العربية بتغيب دوارة الصبح وبتقطع على السرعة — طرمبة بنزين W245 Fuel Pump Module جوه التانك - مفهاش طبة تحت الكنبة لازم تنزيل تانك كامل. الاعراض: تغيب دوارة الصبح، تنتيش على السرعات، تبطل فجأة وترجع بعد تبريد، مفيش زنة مع فتح كونتاكت، كود P0087 ضغط ضعيف و P0230 دائرة طرمبة. الاسباب: عمر فوق 150 الف، بنزين فيه رواسب، مشي كتير تانك فاضي الطرمبة تبريدها من البنزين فبتسخن. امتى تصلح وامتى تغير؟ الطرمبة وحدة كاملة مش بتتصلح لو الضغط اقل من الطبيعي لازم تتغير كاملة بجوان جديد عشان ريحة بنزين. نصيحة حرجة: التانك لازم يكون فاضي تقريبا قبل الفك، جوان جديد اصلي، بعد التركيب افتح كونتاكت 3 مرات 10 ثواني بدون دوارة عشان تحضر ضغط. افضل الانواع: Bosch هو OE مرسيدس M266، بديل Pierburg / VDO Continental. [phrasings: طرمبة بنزين W245 | P0087 ضغط بنزين ضعيف | مفيش زنة طرمبة مع الكونتاكت] [aliases: طرمبة, بنزين, بتقطع, بتغيب, fuel, pump, P0087]', '{"category":"بنزين - طرمبة بنزين","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":"P0230"}'),
('العربية قاطعة بنزين فجأة بعد مطب — ريليه طرمبة بنزين وفيوزها - العربية قاطعة مرة واحدة ولا صوت زنة. شيك فيوز طرمبة وريليه في علبة SAM امامي. فلتر بنزين مدمج في الطرمبة في W245 لو مسدود يحمل على الطرمبة. الحل تغيير ريليه او فيوز او طرمبة كاملة مع فلتر. افضل نوع فلتر Mahle / Mann. [aliases: ريلاي, فلتر بنزين, بنزين, fuel, relay, filter]', '{"category":"بنزين - ريليه وفلتر","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('انواع زجاج W245 وامتى يتصلح وامتى يتغير — زجاج W245: امامي Windschutzscheibe Laminated طبقتين بينهم PVB - فيه 3 انواع: Grün عادي، Grün + Solar Control يقلل حرارة، Solar + قاعدة حساس مطر/ضوء Rain/Light Sensor رقم A1696700400. جانبي Seitenscheibe Tempered طبقة واحدة بتتكسر حبيبات - Grün Solar ارقام A1697350410. خلفي Tempered بسخان Defogger. امتى يتصلح وامتى يتغير؟ نقرة قد حبة عدس اقل من 2 سم بعيدة عن الحواف ومجال نظر السائق تتصلح ريزن. شرخ نجمي واصل للحرف او في مجال الرؤية او طبقتين مفكوكين لازم تغيير كامل. نصيحة حرجة: قبل لزق الامامي نضف الشاسية وسيب 1-2 مم يوريثان قديم وادهن Primer اسود للصاج والزجاج واستنى 10 دقايق وركب بكاسات شفط على العلامات، ممنوع تحريك العربية قبل ساعتين، الجوان الاصلي بدون سيليكون رخيص عشان هوا. افضل الانواع: Mercedes OE، Saint-Gobain Sekurit، Pilkington، AGC Automotive، Guardian - حساس مطر Bosch / Hella. [aliases: زجاج, glass, windshield]', '{"category":"زجاج - انواع الزجاج","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('فتحة السقف بتفتح حتة وتقف وبتطقطق — سقف W245 تصنيع Webasto كود 416/417 Panorama Lamellendach - العيب الاشهر كليبسات سكة اللاميلا والسبويلر البلاستيك بتنشف وتتكسر. الاعراض: بتفتح حتة وتقف وتطقطق، ترجع تفتح لوحدها، جنب يفتح وجنب لا، سبويلر هوا مش بيقوم. امتى تصلح وامتى تغير؟ لو كليبسات ومنزلقات بس تتصلح بطقم اصلاح A1697800244، لو شاسيه المونيوم معوج او موتور محروق او لاميلا مكسورة غير وحدة كاملة. نصيحة حرجة: مكتوب على الكتالوج Rollo nicht vor Einbau ausziehen ممنوع تشد ستارة الرولو قبل التركيب هتبوظ السوستة، نزل السقف كامل بره نضف المجاري واستخدم شحم Webasto Spezial Paste الابيض بس مش شحم عادي، طقم الاصلاح فيه 4 حتت T صغيرة لازم يباتوا صح وجرب يدوي قبل الرفع. افضل الانواع: طقم اصلي Mercedes A1697800244، Webasto، Vaico، Febi، موتور Bosch. [phrasings: بانوراما W245 بتعلق | Lamellendach clips broken | B154354 No basic setting] [aliases: بانوراما, فتحة سقف, sunroof, panorama]', '{"category":"فتحة سقف - بانوراما","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"B154354"}'),
('مياه نازلة من لمبة الصالون بعد الغسيل — 4 خراطيم تصريف بانوراما مسدودة بطين وورق شجر - مياه تنزل من لمبة الصالون والقوايم وصوت هوا بعد 80 وستارة قماش بتقف في النص ولاميلا مجيرة. الحل تسليك 4 خراطيم بهواء مضغوط وسلك رفيع وتنظيف مجاري وتشحيم، وتغيير جوان لو ناشف. افضل نوع شحم Webasto. [aliases: مياه, فتحة سقف, تسريب, sunroof, leak, مياه من السقف, تصريف السقف, sunroof leak, فتحة السقف]', '{"category":"فتحة سقف - تسريب مياه","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('مقاسات كاوتش وجنط W245 المسموح بيها — مقاسات فابريكا W245: 195/65 R15 على 6Jx15 ET45 و 205/55 R16 على 6Jx16 ET50. تعديل مسموح: 225/40 R18 على 8Jx18 ET40. تعديل Tuning امامي 225/40 R18 خلفي 245/35 R18 على 8J ET40 / 9.5J ET40. مواصفات ثابتة: PCD 5x112 / DIA 66.6mm / مسمار M12x1.5. الاعراض بعد تعديل غلط: رجة بعد 90-100، دركسيون بيرعش، جنط بيحك في الرفرف مع مطب او تحميل، ونة على الاسفلت الخشن. الاسباب: ET غلط فابريكا 45-50 وانت مركب 35، مفيش رينجات سنتر Hub Centric Rings 66.6، عرض جنط كبير. امتى تصلح وامتى تغير؟ لو رجة بسبب ترصيص او رينجات يركب رينجات المونيوم 66.6 وترصيص Hunter. لو ET اقل من 35 او جنط تقيل صيني لازم ترجع لمقاس معتمد 7.5Jx17 ET47 او 8Jx18 ET40. نصيحة حرجة: نضف مكان تلامس الجنط مع الصرة من صدأ، شبط مسامير يدوي واربط 110 نيوتن بنظام نجمة X مش داير، امشي 100 كم وقرط تاني، جرب لفة كاملة على الونش قبل ما تنزل. افضل الانواع: جنوط مرسيدس اصلية او BBS / OZ / AEZ ET45-47، كاوتش Continental / Michelin / Bridgestone / Dunlop. [aliases: كاوتش, جنط, مقاس, tyre, tire, wheel]', '{"category":"اطارات - مقاسات وتعديلات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('العربية بتحدف والدركسيون مايل بعد مطب — بتحدف يمين/شمال والدركسيون مايل عشان تمشي عدل وبتعوم في الملفات وبتروح لجنب مع فرامل. الاسباب: خبطة رصيف، مطب بوظ بيضة مقص او بارة دركسيون، جلب مقصات ناشفة، في W245 لو اتفكت علبة دركسيون او قنطرة امامية ومحدش ظبط Vorspurkurve منحنى التوافق هتحدف مع تسارع وفرامل. امتى تصلح وامتى تغير؟ لو زوايا خارجة 1-2 مم وبيض سليم ظبط 3D فقط، لو فيه بوش بيضة مقص او طرف دركسيون او جلبة مشققة غير الاول وبعدين ظبط. نصيحة حرجة: W245 لازم تتظبط وهي محملة وزن قياسي ولازم تربط مسامير مقصات والعربية واقفة على الارض على ارتفاع الركوب مش مرفوعة عشان جلب متتقطعش، الدركسيون يتثبت في النص بالمسطرة قبل الجهاز، ولازم رفع 60مم لقياس Vorspurkurve لو اتفك جزء امامي. افضل الانواع: Lemforder / TRW / Meyle HD. كود ESP C1140 Steering angle implausible. [aliases: حدف, دركسيون, زوايا, alignment, pull]', '{"category":"ظبط زوايا - امامي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"C1140"}'),
('الكاوتش اللي ورا بيتاكل من جوه وونة ورا — كاوتش ورا بيتاكل من الحرف الداخلي وونة بتزيد مع سرعة وورا سايبة وظبط كل شوية يبوظ. الاسباب: دونجل خلفي على جلب كبيرة بتتاكل، بلي عجل خلفي بايظ بيعمل تآكل غير منتظم. الحل غير جلب دونجل وبلي لو مبوش وبعدين ظبط خلفي - شوف اقرب مركز صيانة متخصص عنده جهاز 3D. [aliases: كاوتش, تآكل, زوايا, ورا, alignment, tyre wear]', '{"category":"ظبط زوايا - خلفي وتآكل","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('الطارة تقلت مرة واحدة ورسالة Power Steering — علبة دركسيون W245 كهرباء بالكامل N68/1 مش زيت - موتور كهربا راكب على العلبة. الاعراض: الطارة تتقل مرة واحدة وانت ماشي هادي او سلانسيه رسالة Problem with Power Steering، زنة او خروشة وانت واقف، طارة بتلف لوحدها سنة، بوش وتحسها سايبة. الاسباب: موتور كهربا ضارب، كنترول دخله زيت من خرطوم فايظ موتور بيسرح على فيشة ويعمل شورت، تغذية 125 امبير ضعيفة او ارضي مهرب. امتى تصلح وامتى تغير؟ لو فيشة او ضفيرة فيها زيت وملح تتنضف وتتغير ضفيرة، لو موتور محروق او كنترول Internal Fault لازم علبة كاملة. نصيحة حرجة: قبل تركيب جديدة نضف مكان فيشة وحط شحم عازل Dielectric Grease وبعد ضفيرة عن خرطوم فايظ، بعد التركيب لازم معايرة سنسور عزم وطارة بجهاز STAR XENTRY - رقم A1694602100 / A1694602200 بتطلب تعليم اجباري. افضل الانواع: KOYO هو OE، بدائل Bosch / ZF Lenksysteme / TRW. [phrasings: EPS Failure W245 | علبة دركسيون كهربا W245 بتفصل | C15AD29] [aliases: دركسيون, طارة, تقلت, باور, EPS, steering, heavy, power steering]', '{"category":"علبة دركسيون - كهرباء","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":"C15AD29"}'),
('طقة في الطارة مع هز الدركسيون على الواقف — خبط وطقطقة وبوش في العلبة من جوه Thrust Bush. الاعراض: طقة وانت بتهز دركسيون يمين شمال على الواقف، طقطقة مع مطبات صغيرة، طارة مبوشة فيها لاج، تعويم على سرعة. الاسباب: جلبة داخلية Thrust Bush او رولمان بنيون متاكل فوق 200 الف، بارات داخلية وخارجية مبوشة. الحل تغيير جلبة داخلية او بارات - افضل نوع Lemforder / TRW. [aliases: طقة, دركسيون, بوش, طارة, steering, knock, play]', '{"category":"علبة دركسيون - بوش وطقطقة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('لمبات ABS و ESP و BAS منورة والعداد بيخرف — عطل داخلي كنترول ABS/ESP N47-5 / N30/4 - لمبات ABS و ESP و BAS ومثلث اصفر منورة وعداد سرعة بيفصل وبنزين بيخرف والعربية تكتم متعديش 3000-3200 Limp Mode والرسالة تظهر بعد 15-20 كم. الاسباب: لحام بارد Cold Solder داخل كنترول مشهور W245، فيشة مملحة مياه، CAN-BUS مهرب، بطارية ضعيفة. امتى تصلح وامتى تغير؟ لو Interner Fehler وفصل CAN يتعمل اعادة لحام نقط باردة عند متخصص الكترونيات كنترولات مرسيدس بيحل 70%، لو IC باور محروق لازم تغيير كنترول كامل وبرمجة. نصيحة حرجة: ممنوع تفك فيشة كنترول والبطارية راكبة، بعد فك نضف فيشة بسبراي الكترونيات جاف مش W40، بعد تركيب لازم مسح اعطال وعمل Bleeding فرامل بجهاز STAR عشان يطرد هوا من بلوك ABS والا البدال يفضل اسفنجي. افضل الانواع: كنترول اصلي مرسيدس او Bosch / ATE نفس الرقم. [phrasings: ABS ESP ohne Funktion W245 | عداد سرعة بيفصل مع لمبات فرامل | 5001 ESP Internal Fault] [aliases: ABS, ESP, لمبات فرامل, كنترول فرامل, control unit]', '{"category":"فرامل - ABS/ESP كنترول داخلي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":"5001"}'),
('لمبة ABS منورة ومثبت سرعة بيفصل — حساس سرعة عجلة امامي L6/1 L6/2 والـ Tone Ring مصدي - اشهر عيب W245. الاعراض: لمبة ABS ثابتة بعد ما تطلع، ESP تنور وتفصل، رجة ABS بيشتغل لوحده على سرعة هادية، مثبت سرعة بيفصل. الاسباب: حساس عليه برادة حديد من تيل، سلك مقطوع من مطب، حلقة مغناطيسية على بلية العجل مصدية متاكلة. الحل نضف حساس او غيره وغير بلية لو حلقة مصدية - افضل نوع بلية FAG / SKF / Bosch، حساس Bosch / ATE. [aliases: ABS, حساس عجلة, مثبت سرعة, عداد سرعة, speed sensor, wheel speed, لمبة]', '{"category":"فرامل - حساس سرعة عجلة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('صفارة مع الفرامل ورجة مع دوسة فرامل — تيل وطنابير: صفارة - تيل خلص، رجة مع فرملة - طنابير معوجة من حرارة ومياه، بدال اسفنجي - هوا في الدائرة او خرطوم منفخ، بدال ناشف - سيرفو او بلف. امتى تغير تيل بس وامتى طنابير؟ لو طنابير سمكها فوق الحد الادنى ومفيش ريجة عميقة غير تيل بس، لو ريجة عميقة او معوجة او سمك اقل من الحد غير طنابير مع تيل جديد. نصيحة حرجة: بعد تغيير تيل وطنابير لازم تليين 200 كم بدون فرامل مفاجئة، نضف بستم الكاليبر وشحمه بشحم سيراميك مش شحم عادي، وغير زيت باكم DOT4 كل سنتين بجهاز شفط - افضل انواع تيل وطنابير ATE / Brembo / TRW / Bosch. [aliases: تيل, طنابير, صفارة, رجة, فرامل, brake, pads, discs, squeal]', '{"category":"فرامل - تيل وطنابير","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('حطيت R سمعت صفارة طويلة والشاشة نورت احمر وطفت — نظام Parktronic OFF اول ما تجيب R - صفارة 3 ثواني وشاشة السقف ورا تنور احمر وتطفي. السبب ضفيرة اكصدام امامي او خلفي ورا الكارتيرات اتلوت بعد سمكرة ومياه دخلت فيش وعملت جنزرة فالفولت نزل من 8 لـ 0 فالكنترول فصل حماية. امتى تصلح وامتى تغير؟ لو فيشة مملحة وسلك سليم تتنضف بمنظف الكترونيات وتتقفل بشحم عازل Dielectric Grease وترجع مسارها. لو سلك مقشر او معجون لازم حتة ضفيرة جديدة ولو اتساب السنسورات تبوظ معاها. نصيحة حرجة: اوعى تغير سنسورات قبل ما تقيس الفولت على الفيشة 90% العيب ضفيرة مش سنسور، ولازم كشف بجهاز STAR XENTRY مش OBD عادي. افضل الانواع: ضفيرة خلفية A1695407205 وامامية A1695401705، سنسور A2125420018 هو Bosch OE 0263003509 / 0263003867 امامي وخلفي واحد. [aliases: سنسور, بارك, صفارة, parktronic, sensor]', '{"category":"سنسور بارك - نظام كامل فاصل","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":"A12500"}'),
('سنسور واحد ورا ميت والعربية بتخبط — سنسور واحد خلفي ميت - العربية بتخبط ورا وسنسور واحد مش بيزن. السبب سنسور نفسه او فيشته. الحل فك اكصدام وتنضيف او تغيير سنسور واحد نفس النوع واللون. نصيحة: اختبر باللمس والزنة - السليم بيزن خفيف لما تحط ايدك، الميت ساكت. افضل نوع Bosch. [aliases: سنسور, بارك, صفارة, parktronic, sensor]', '{"category":"سنسور بارك - سنسور واحد","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('بوش في الدركسيون وطقطقة في الملفات وتآكل كاوتش — رؤوس البارات الخارجية Tie Rod Ends اشهر عيب W245 - بوش في الدركسيون بيلعب يمين شمال والعجل مش بيستجيب، طقطقة في ملفات ومطبات، رعشة على سرعة، تآكل كاوتش حروف. السبب كاوتشة جلد نشفت شحم هرب تراب ومياه دخلت بيضة بوشت - عمر 80-100 الف. مبيتصلحش يتغير على طول ولازم الاتنين يمين شمال مع بعض. نصيحة حرجة: بعد تغيير لازم ظبط زوايا 3D فورا ومتخليش صنايعي يعد لفات قديم بالنظر لازم قياس بوكليز. افضل الانواع: Lemforder / TRW هما OE مرسيدس، ارقام A1693300503 شمال A1693300603 يمين MS10618/MS10619. [aliases: بارات, دركسيون, بوش, tie rod, steering, play]', '{"category":"اسكترا - بارات خارجية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('تكة من نص الاسكترا تحت رجلي وكاوتشة تراب مشققة — بارة داخلية Inner Tie Rod وكاوتشة تراب - تكة معدنية من نص الاسكترا تحت رجلك وخلوص في النص وتلف سنة ميستجبش وكاوتشة تراب مشققة مرشحة شحم اسود. السبب كاوتشة تراب اتقطعت مياه ورمل دخل الاسكترا. لو اتسابت الاسكترا تصدي. الحل تغيير بارة داخلية وكاوتشة جديدة وشحم. نصيحة: لو كاوتشة مقطوعة غيرها فورا قبل ما تبوظ الاسكترا كلها. افضل نوع Lemforder / TRW / Meyle HD.', '{"category":"اسكترا - بارة داخلية وكاوتشة تراب","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":null,"code":null}'),
('امتى اغير زيت محرك وفلتر ونوعه ايه — زيت محرك M266 كتالوج مرسيدس كل 15000 كم / 12 شهر كمية 5.8 لتر مواصفة MB 229.5 و MB 229.51 للبنزين العادي و 229.51 لو فيها علبة بيئة. في مصر الصح كل 10000 كم او 12 شهر بحد اقصى بسبب حر وزحمة. الاعراض لو اتاخرت: نقص نص كيلو كل 2000 كم، لمبة زيت بتنور متاخر الصبح، صوت كستبانات عالي اول دوارة، ريحة زيت محروق. فلتر زيت ورقي لازم مع كل غيارة اجباري مفيش غيار وغيار - غير اورينج كوعة فلتر. نصيحة حرجة: طبة كارتير 28 نيوتن وغطا فلتر 25 نيوتن لو قرطت جامد الفارغة الالمونيوم هتفوت، طبة بجوان نحاس جديد. افضل الانواع: زيت 5W-40 MB 229.5، فلتر Mann HU 718/5 x / Bosch 0451103336 / Mahle OX 149D / Hengst E55H D18. [aliases: زيت موتور, زيت, oil, engine oil]', '{"category":"زيوت - محرك M266","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('امتى اغير زيت فتيس CVT ونوعه — فتيس CVT 722.8 Autotronic زيت مخصوص لونه اصفر فاتح مش ATF احمر. كتالوج كل 50000 كم، مواصفة A001 989 46 03، كمية مع فلتر حوالي 5-6 لتر. الاعراض لو اتاخرت: نتشة بين D و R، طلعة متاخرة ثانيتين وتنط، RPM يعلى بدون سحب، كود P0896. ممنوع زيت ATF عادي يدمر جنزير CVT في اسبوع. لازم قياس مستوى على حرارة 40 درجة بجهاز STAR فقط. افضل الانواع: زيت اصلي مرسيدس CVT او Febi Bilstein CVT، فلتر Febi. [aliases: زيت الفتيس, زيت CVT, CVT oil]', '{"category":"زيوت - فتيس CVT 722.8","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":"P0896"}'),
('امتى اغير زيت باكم فرامل — زيت فرامل DOT4 بيمتص رطوبة - كتالوج كل سنتين بجهاز شفط. الاعراض لو اتاخرت: بدال اسفنجي، فرامل بتهرب في الحر، تآكل ABS من جوه. لازم Bleeding بجهاز STAR عشان يطرد هوا من بلوك ABS. افضل نوع ATE / Bosch DOT4. [aliases: زيت فرامل, DOT4, brake fluid]', '{"category":"زيوت - فرامل DOT4","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('فلاتر W245 كلها وامتى تتغير — فلاتر W245: فلتر زيت مع كل غيار 10000 كم Mann HU 718/5 x، فلتر هواء كل 20000-30000 كم Mann C 3210، فلتر بنزين مدمج في طرمبة داخل تانك بيتغير مع طرمبة، فلتر تكييف كل 10000-15000 كم Mann CU 2742 / Bosch، فلتر فتيس CVT مع كل غيار زيت 50000 كم. نصيحة: فلتر هواء مش اصلي بيدخل تراب يبوظ MAF. [aliases: فلتر, فلاتر, filter, filters]', '{"category":"فلاتر - كل فلاتر W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('سحب ضعيف وCheck واستهلاك عالي كود P0100 — حساس MAF Luftmassenmesser رقم Bosch 0280217515 / A2660940048 مدمج فيه IAT. الاعراض: لمبة Check، سحب ضعيف مخنوق، RPM بيلعب سلانسيه ورعشة وتقطيع بارد، استهلاك عالي دخنة سودا، Safe Mode مش بيعدي 3000. الاسباب: فلتر هواء مكتوم او مش اصلي، تسريب هواء بعد حساس خرطوم مشقق، زيت من حساس كامة بيمشي جوه الضفيرة يوصل لفيشة MAF يبوظ قراءة - مشهور W245. امتى تنضف وامتى تغير؟ تنضيف باسبراي مخصص MAF فقط بدون لمس كحل مؤقت، لو رجع P0101 او Live Data قليلة ثابتة او فيلم محروق لازم تغيير كل 80-120 الف. نصيحة حرجة: اوعى منظف كربراتير او بنزين يحرق فورا، اكشف على ضفيرة موتور فيها زيت ولا لأ قبل ما تركب جديد والا يبوظ في اسبوعين، افصل بطارية قبل فك. افضل نوع Bosch OE 0280217515 / VDO Continental. [aliases: MAF, حساس هوا, سحب, P0100, air flow]', '{"category":"حساسات هواء - MAF","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"P0100"}'),
('استهلاك بنزين عالي وريحة بنزين ني كود P0130 — حساس اوكسجين امامي وخلفي Lambdasonde - اكواد P0130-P0135 هيتر و P0420 كفاءة علبة. الاعراض: استهلاك عالي ريحة بنزين ني، تفتفة، كود P0420 حتى لو علبة سليمة بسبب حساس خلفي بايظ. السبب بنزين وحش، زيت بيدخل علبة، فيشة مقطوعة. الحل قيس Fuel Trim وقارن امامي/خلفي بجهاز، غير حساس لو قراءته ثابتة. افضل نوع Bosch OE هو اللي نازل. [aliases: اكسجين, شكمان, استهلاك, P0130, lambda, oxygen]', '{"category":"حساسات - اوكسجين شكمان","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"P0130"}'),
('حرارة بتعلى وتنزل ومروحة مش شغالة صح — حساس حرارة مياه B11/4 وحساس حرارة هواء IAT مدمج في MAF وحساس حرارة ثلاجة B10/6. الاعراض: عداد حرارة بيرقص، مروحة شغالة على طول او مش شغالة، تكييف بيفصل، استهلاك عالي. الاسباب فيشة مملحة او حساس بايظ. الحل فحص Live Data - حرارة مياه 85-95 طبيعي. افضل نوع Bosch / Behr. [aliases: حرارة, حساس حرارة, مروحة, temperature, sensor]', '{"category":"حساسات - حرارة محرك وهواء","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('ريحة بنزين قوية ومسدس بيفصل وانا بفول كود P0455 — علبة فحم EVAP تحت جنب تانك يمين - ريحة بنزين قوية الصبح ومسدس بيفصل كل شوية ومش عارف تفول للاخر ولمبة Check P0455 تسريب كبير P0442 صغير وبتغيب دوارة بعد تفويل. الاسباب: تفويل لحد الزور بعد اول تكة المسدس بنزين سائل يدخل يبوظ فحم، بنزين سيء، ركنة طويلة فحم شرب رطوبة، خبطة مطب، خراطيم مشققة. امتى تصلح وامتى تغير؟ خرطوم مفكوك يتصلح، لو علبة تقيلة مكتومة بتسرب بودرة فحم سودا في خراطيم لازم تتغير كل 120-150 الف. نصيحة حرجة: اوعى تفول بعد اول فصلة نهائي في W245، ولو غيرت علبة لازم تنظيف هواء لكل مواسير EVAP عشان بودرة قديمة ما تبوظ بلف جديد. افضل الانواع: اصلي A1694700193 / A1694701293 او Pierburg 7.07042.32.0 / Bosch. [aliases: علبة فحم, EVAP, P0455, ريحة بنزين, canister]', '{"category":"علبة فحم EVAP","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":"P0455"}'),
('بعد التفويل العربية بترجل وRPM بيلعب كود P0441 — بلف تبخير Purge Valve معلق - كود P0441 Throughput و P0443 و P0455، بعد تفويل تبرجل وRPM يلعب وممكن تبطل وسحب ضعيف وصوت تكتكة. السبب بلف معلق مفتوح او مقفول. الحل تغيير بلف وتنظيف خراطيم. افضل نوع Bosch / Pierburg. [aliases: بلف تبخير, P0441, purge, EVAP]', '{"category":"علبة فحم - بلف تبخير","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":"P0441"}'),
('تفتفة ورعشة سلانسيه واستهلاك بنزين P0300 — بوجيهات M266 ميعاد رسمي Service 12 كل 50000-70000 كم / 4 سنين للعادي و 90000-110000 للتربو. الاعراض: رعشة سلانسيه الصبح، مفيش سحب، لمبة تشيك بتنور وتطفي P0300 Random Misfire، استهلاك زاد. الاسباب بوجيهات خلصت وكابل ضغط عالي A2661501118 نشف وشقق من حرارة M266 مكان ضيق بيهرب شرارة. مفيش تصليح بوجيه يتغير طقم 4 مع بعض والكابل لو مشقق. نصيحة حرجة: متغيرش واحد وتسيب 3 حساس لفرق مقاومة، بعد تغيير اعمل Reset Service 12، كابل يركب في مجرته بعيد عن فرن وتسمع تكة ترملة. افضل الانواع وارقام: اصلي A0041593603 / A0041593003، Bosch FR7KI33S 0242240665 Double Iridium، NGK PLKR7A / BKR6EKE، كابلات A2661501118 طقم كامل او A2661500718 خلفي و A2661500618 امامي. [aliases: بوجيهات, تفتفة, رعشة, تقطيع, سلانسيه, misfire, plugs, P0300]', '{"category":"بوجيهات - M266","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"P0300"}'),
('تقطيع تحت حمل ولمبة تشيك بتبربش — مباين M266 رقم A0001587303 / A0001587803 مكافئ Bosch 0221503012 / 0221503035 / 0221503036. الاعراض: تقطيع تحت حمل وطلعة مطلع، لمبة تشيك بتبربش وتثبت، P0301 سلندر محدد، ريحة بنزين ني من شكمان، سحب ضعيف مع تكييف. السبب حرارة عالية، مياه غسيل، عمر. امتى تغير؟ لو كود سلندر محدد بدل موبينة مع سلندر تاني لو كود اتنقل يبقى موبينة بايظة. غير طقم لو ماشي كتير. نصيحة: غير بوجيهات مع مباين لو قديمة، نضف مكان موبينة من تراب قبل فك. افضل نوع Bosch OE / Beru / NGK. [aliases: مباين, كويل, تقطيع, coil, misfire, ignition]', '{"category":"مباين - M266","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('الحرارة بتعلى فجأة والقربة فاضية الصبح — غطا قربة / غطا ضغط 1.4 بار 140kPa رقم A0005016515 - سوستة بلف ضعفت ميحافظش على ضغط فمياه تغلي عند 100 بدل 120، جوان ناشف مشقق ضغط يهرب من زور، غطا مش اصلي 0.9 بار. الاعراض: حرارة تعلى فجأة مراوح شغالة وعداد يطلع ينزل، مياه ناشفة حوالين غطا وخطوط بيضا تبخير وقربة فاضية الصبح، خرطوم علوي منفوخ جامد سخن او شافط على بعضه بارد، فوران وبقبقة في قربة بعد تبطيل. مبيتصلحش يتغير فورا كل 4-5 سنين او 80 الف او اول ما يسقط اختبار ضغط 5 دقايق. نصيحة حرجة: اوعى تفتح غطا وموتور سخن خطر حرق مياه هتضرب في وشك - فتح بارد تماما ونضف زور قربة من صدا قبل تركيب جديد. افضل نوع اصلي A0005016515 1.4 Bar او Febi 22085 / 29607 او Mahle / Behr. [aliases: غطا القربة, حرارة, مياه, cap, coolant]', '{"category":"مبرد مياه - غطا قربة ضغط","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('نقص مياه بطيء ومفيش بقعة تحت العربية وبتسخن في الزحمة — قربة بلاستيك بتشقق من حرارة وعمر وضغط زايد ينفس من لحامات ومياه تتبخر، ريداتير مسدود من صدا. الاعراض: نقص بطيء مفيش بقعة بس قربة مبقعة وتمليح، بتسخن في زحمة وتكييف ولما تمشي بسرعة تنزل، مراوح على عالي كتير، مياه معكرة صدا. الحل تغيير قربة وريداتير لو مسدود وتغيير مياه كل سنتين. نوع مياه: Glysantin G48 ازرق او G05 اصفر مواصفة MB 325.0 تركيز 50/50 - ممنوع مياه حنفية بتعمل صدا وتسد. ضغط دائرة 1.4 بار. صيانة: كل سنتين غيار مياه وتنظيف دائرة واختبار كبس 1.4 بار 10 دقايق. [aliases: قربة, ريداتير, حرارة, مياه, بتسخن, radiator, coolant]', '{"category":"مبرد مياه - قربة وريداتير","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('التكييف جاب هوا سخن مرة واحدة والمروحة بتزعق على الاخر — كباس W245 Denso 6SEU16C فريون R134a زيت PAG 46 150ml 5 مجاري قطر 110. الاعراض: هوا سخن مرة واحدة طنبورة كباس مش بتلف ومروحة ريداتير شغالة على اعلى سرعة حتى بارد. السبب مشهور: فريون ناقص 10% سويتش ضغط على سربنتينة بيفصل كباس حماية - صنايعية تفسر غلط كباس بايظ. السبب ممكن نقص فريون، بلف تحكم كهربا داخلي 6SEU16C معلق، فيوز، حساس ضغط/حرارة، SAM امامي بيدي كود Kältemittel-Druck Kurzschluss. امتى تصلح وامتى تغير؟ لو لما تديه 12 فولت مباشر او جهاز CLT1 Hella لقط ولف يبقى سليم والعيب كهربا او بلف - بلف يتغير لوحده، ملف كلاتش محروق غير طقم كلاتش بس، تغيير كامل فقط لو قافش او مطلع رايش. نصيحة حرجة: اوعى تغير كباس قبل ما تقيس ضغط فريون بعداد وتقرا اعطال SAM امامي مش وحدة تكييف بس وجرب تشغيل مباشر بجهاز اختبار 90% تشخيص كباس بايظ يطلع حساس ضغط. لازم مع كباس جديد تغيير مجفف Dryer وعمل فلاش للدائرة. كمية فريون W245 775g R134a بالظبط. افضل الانواع: Denso OE 6SEU16C، Nissens، Valeo، Denso. [aliases: تكييف, كمبريسور, فريون, مش ببرد, compressor, refrigerant, cold]', '{"category":"تكييف - فريون وكباس","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":"Kältemittel Druck Sensor"}'),
('عندي خبطة في مؤخرة العربية من تحت، إيه اللي بيعمل كده؟ — الخبطة اللي جاية من تحت ورا في W245 بتيجي من خمس حاجات معروفة، والترتيب من الأرخص للأغلى:
1- وصلات المثبت (droplinks) وجلده: بتخبط على المطبات الصغيرة والحفر، صوت خبطة قصيرة مش معدنية. أكتر حاجة بتتغير في العفشة.
2- الجلبة اللي ماسكة ذراع العجلة الخلفية في القنطرة: بتخبط مع المطبات والفرملة، وساعات العربية بتعوم من ورا. تتأكد منها إنك تشد الذراع بإيدك، لو اتحرك وطلع صوت يبقى هي.
3- المساعدين: لو واحد خلص، العربية بتنط وتخبط جامد على المطبات الصغيرة، وهتلاقي أثر زيت على جسم المساعد. الفحص بالعين لوحده مش كفاية، المساعد ممكن يبان ناشف وهو ميت.
4- السوستة: سوستة مكسورة أو قاعدتها متآكلة بتخلي العربية واطية من ناحية وبتخبط.
5- قواعد القنطرة الخلفية: لو فيها بارومة أو شرخ، الخبطة بتبقى قوية مع الفرملة والعربية بتحدف من ورا، ودي حالة ما تمشيش بيها.
الخطوات: ارفع العربية، شيك على المساعدين وأثر الزيت والسوستة، شد الوصلات والجلد بإيدك، شيك بارومة القنطرة، ولو الصوت لسه مش معروف خلي حد يسمعه من تحت والعربية بتتحرك على مطب صناعي أو رملة. [phrasings: خبطة في المؤخرة من تحت | خبطه في مؤخره السياره من الاسفل | دبدبة ورا في المطبات | حاجة بتخبط من تحت ورا | صوت خبط من الشنطة كأن فيها حاجة سايبة | knocking under the rear of the car | rear end clunk over bumps W245] [aliases: خبطة, خبطه, خبط, دبدبة, دبدبه, دقة, طقطقة, مؤخرة, مؤخره, ورا, خلفي, تحت, اسفل, مطبات, حفرة, knock, knocking, clunk, rear, under]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('في طقة معدنية حادة من ورا مع المطبات والحفر — الطقة المعدنية الحادة ليها أسباب محددة، والفرق بينها وبين الخبطة العادية إن الصوت حديد في حديد:
- وصلة المثبت (droplink) مفكوكة أو كاوتشها اتقطع: الصوت بيجي مع كل مطب صغير.
- فرامل خلفية: الكاليبر بيتحرك في القاعدة أو التيل مش مربوط صح، والصوت بيزيد مع الفرملة الخفيفة.
- الشكمان أو واقي الحرارة (heat shield) لامس الجسم: الصوت بيبان أكتر مع الطلعة أو الدوران أو السلانسيه.
- حاجة سايبة في الشنطة أو مكان الاستبن: العدة والكوريك.
الخطوات: 1- شيل أي حاجة سايبة من الشنطة وجرب. 2- ارفع العربية وحرّك الشكمان وواقي الحرارة بإيدك. 3- حرّك الكاليبر الخلفي وشوف لو فيه بوش. 4- ارفع العجلة ولفها وشيك على الجلبة والوصلات. [phrasings: صوت حديد في حديد من ورا | خبطة معدنية في المطبات | طقة من العجل الخلفي على الحفر | sharp metal clunk from rear over bumps | metallic knock rear W245] [aliases: طقة, معدنية, حديد, مطب, حفرة, عجل, ورا, clunk, metal, metallic, bump]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('العربية بتنط من ورا والخبطة جامدة على المطبات الصغيرة — لو الخبطة جامدة على المطبات الصغيرة والعربية حاسة ناشفة من ورا، أول المشتبهين المساعدين الخلفيين. المساعد اللي خلص بيمر جزء من مشواره بسهولة وبعدها يخبط، وده اللي بيبان في إيدك وانت بتضغطه بعد ما تفك العجلة. العلامة التانية أثر زيت على جسم المساعد أو على الغطا. الفحص اليدوي والعربية على الأرض مضلل: ممكن المساعد يبان ناشف وهو ميت.
الخطوات: 1- ارفع العربية من ناحية ورا وشيل العجلة. 2- شيك على أثر زيت حوالين المساعد. 3- غيّر المساعدين الاتنين مع بعض، ومتعتمدش على واحد جديد وواحد قديم. 4- وقت التركيب نضف قواعد السوستة من الصدأ وشيك على الكاوتش اللي فوق وتحت السوستة. لو الصوت فضل بعد المساعدين، ابقى شيك على جلبة الذراع وقواعد القنطرة. [phrasings: المساعدين الخلفيين خلصوا | العربية حاسة ناشفة من ورا | خبطة قوية على المطبات الصغيرة ورا | rear shock absorbers worn W245 | hard knock over small bumps rear] [aliases: مساعدين, مساعد, نشفة, تنط, مطبات, ورا, shock, shocks, absorber, damper, hard]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('العربية واطية من ورا وصوت طقطقة مع المطبات — سوستة خلفية مكسورة أو قاعدتها متآكلة بتخلي العربية واطية من ناحية وبتخبط. في W245 قاعدة السوستة بتصدأ من تحت، والصدأ لوحده كفاية إن السوستة تتكسر من غير ما تحس. السوستة المكسورة خطر: العربية بتفقد ثباتها من ورا والكاوتش ممكن يحك في الرفرف.
الخطوات: 1- قيس ارتفاع العربية من ناحية ورا ورا في الناحيتين، فرق واضح يبقى فيه سوستة. 2- ارفع العربية وشيك على السوستة كاملة مش جزء منها، والصدأ في القاعدة. 3- السوستتين بيتغيروا مع بعض دايماً. 4- نضف قواعد السوستة من الصدأ قبل التركيب. لو ماشي بالعربية والسوستة مكسورة، خفف السرعة وروح على أقرب ورشة، متستناش. [phrasings: سوستة مكسورة | السوستة الخلفية اتكسرت | العربية مايلة من ناحية ورا | العربية بتنزل من ورا لما تحمّل | broken rear coil spring W245 | rear sits low one side] [aliases: سوستة, سوسته, ياي, سوست, واطية, مايلة, طقطقة, spring, springs, broken, low]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('خبطة ورا من ناحية واحدة لما العربية تتحمل في الملف أو على مطب — خبطة من ناحية واحدة بس وبتزيد مع تحميل العربية في الملف أو على مطب غالباً من الجلبة اللي ماسكة ذراع العجلة الخلفية في القنطرة. الطريقة اللي بتأكد التشخيص: ارفع العربية من الناحية دي وشد الذراع بإيدك، لو اتحرك وطلع نفس صوت الخبطة يبقى الجلبة بايظة، وقارنها بالناحية التانية، المفروض تبقى ثابتة. لو الذراع نفسه معوج أو فيه بارومة أو مكان الجلبة موسّع، غيّر الذراع كامل مش الجلبة بس. بعد أي شغل في الذراع أو الجلبة لازم العربية تتظبط زوايا، وإلا الكاوتش هيتآكل من جوه. [phrasings: خبطة من ناحية الراكب ورا | صوت من العجلة الخلفية في الملفات | دبدبة ورا على ناحية واحدة بس | rear knock one side turning | rear arm silent block worn W245] [aliases: خبطة, ناحية, واحدة, الملف, ملفات, تحمل, جلبة, بوش, rear, arm, bush, silent block]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('في رجة أو خبط من تحت العربية مع الطلعة أو على السلانسيه — الصوت اللي جاي من تحت العربية ومش من العفشة ليه أربع مصادر شائعة:
- واقي حرارة الشكمان (heat shield) لما مساميره تصدي وتفك، بيرن مع الطلعة والسلانسيه.
- الشكمان نفسه لامس الجسم أو حاجة في العفشة.
- علبة البيئة لو المادة الداخلية اتكسرت، الصوت بيبقى رنة معدنية.
- علبة فلتر الهوا البلاستيك لامسة الشاسيه وبتترج مع الموتور.
الخطوات: 1- والعربية واقفة شغل الموتور وحد يسمع من تحت وحد يزود بنزين. 2- حرّك الشكمان وواقي الحرارة بإيدك. 3- شيك مسامير الواقي، لو مفكوكة ربطها أو غيّر الواقي. 4- لو الصوت جاي من علبة البيئة نفسها يبقى تغيير. [phrasings: صوت من تحت العربية مش عارف منين | رجة مع الطلعة | صوت في الشكمان | حاجة بتخبط تحت العربية وهي واقفة | rattle under the car W245 | exhaust heat shield rattle] [aliases: رجة, رجه, خبط, تحت, شكمان, عادم, حرارة, heat, shield, exhaust, rattle, underbody]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('خبطة قدام على المطبات — الخبطة اللي قدام في W245 ليها أربع مصادر معروفة، وكل واحدة ليها علامة:
- كرسي المساعد العلوي (strut mount): خبطة جافة على المطبات، وساعات صوت مع لف الطارة والعربية واقفة.
- وصلة المثبت الأمامي وجلده: خبطة قصيرة على المطبات الصغيرة.
- بوش الكاليبر: طقطقة خفيفة مع الفرملة الخفيفة أو مع الحفر الصغيرة.
- كرة المقص أو البيضة: طقطقة مع المطبات ومع لف الدركسيون.
الخطوات: 1- والعربية واقفة لف الطارة يمين وشمال وحد يسمع من قدام. 2- ارفع العربية وحرّك العجلة من فوق لتحت ومن يمين لشمال وشوف البوش في أي وصلة. 3- شيك كرسي المساعد من فوق تحت الكبوت. أي بوش في وصلة توجيه أو مقص ما ينفعش يتأجل، لأنه بيأثر على الدركسيون. [phrasings: خبطة في العفشة الأمامية | صوت في المطبات من قدام | طقطقة قدام مع الفرملة الخفيفة | front suspension clunk W245 | front end knock over bumps] [aliases: خبطة, قدام, امامي, مطبات, طقطقة, فرملة, front, clunk, knock, strut, mount]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('الدركسيون مش دقيق وبيلفش شوية مع السرعة — الدقة في الدركسيون بتقل في W245 مع العمر، وغالباً مش عيب واحد:
- علبة الدركسيون الكهربائية نفسها بتفقد دقتها مع الكيلومترات العالية.
- بارات الدركسيون الخارجية والداخلية بتاخد بوش، وده اللي بيبان مع المطبات.
- زوايا العربية لو مش مظبوطة بتخلي الطارة مش في النص.
الخطوات: 1- ارفع العربية وحرّك العجلة يمين وشمال بإيدك وشوف البوش في البارة الخارجية قبل الداخلية. 2- شيك كاوتشة التراب على البارة الداخلية، لو مشققة يبقى البارة محتاجة تغيير. 3- بعد أي تغيير في البارات لازم ظبط زوايا. 4- لو البوش مش في البارات والطارة بقت خفيفة جداً أو بتفصل، يبقى الشيك على علبة الدركسيون الكهربائية. [phrasings: الطارة بقت خفيفة ومش حاسة بالطريق | الدركسيون فيه بوش خفيف | steering feels loose W245 | EPS imprecise high mileage] [aliases: دركسيون, طارة, بوش, دقيق, بيلفش, steering, loose, imprecise, play]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('زيت على الموتور من فوق وريحة زيت محروق — تسريب الزيت من جوان غطاء الصباب من المشاكل المعروفة في M266 مع العمر. الزيت بينزل على الشكمان وبيطلع ريحة زيت محروق في الكابينة، وبيتجمع حوالين البوجيهات، ولو دخل جوه بيبوظ الموبينة.
الخطوات: 1- نضف الموتور من فوق وسيبه يوم وشوف منين الزيت بيرجع. 2- شيك على الزيت في بيوت البوجيهات، لو فيه زيت يبقى الجوان بايظ. 3- غيّر الجوان (والغطا لو مشوه) ونضف مكانه كويس قبل التركيب. 4- بعد التغيير تابع مستوى الزيت أسبوعين، لأن التسريب لو كان كبير ممكن يكون معاه استهلاك زيت من الموتور نفسه. [phrasings: تسريب زيت من غطاء الصباب | ريحة زيت في الكابينة | زيت حوالين البوجيهات | oil leak valve cover M266 | burning oil smell W245] [aliases: زيت, تسريب, بيهرب, غطاء, صباب, ريحة, oil, leak, valve cover, gasket, smell]', '{"category":"أسئلة شائعة - موتور M266","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('صفارة مع السحب في B200 Turbo وضعف في العزم — صفارة مع ضعف سحب في B200 Turbo بتيجي من التوربو نفسه أو من دايرة الضغط حواليه. التوربو في M266.980 معروف إنه بيحتاج متابعة بعد الكيلومترات العالية، وخصوصاً لو الزيت مش بيتغير في وقته.
الخطوات: 1- شيك على خراطيم التوربو ومبرد الهوا (intercooler) الأول، أي خرطوم مشقوق أو مشدود بيعمل صفارة وضعف سحب. 2- شيك فلتر الهوا. 3- اكشف بالجهاز على أكواد ضغط التوربو قبل ما تفك أي حاجة. 4- لو الخراطيم سليمة والصوت من التوربو نفسه، يبقى الشيك عند ورشة متخصصة على بوش عمود التوربو وتغذية الزيت، مش تصليح في البيت. [phrasings: التوربو بيصفّر | السحب قل بعد 130 ألف كم | صوت صفارة مع الدوسة | turbo whistle low power M266.980 | B200 Turbo loss of boost] [aliases: توربو, صفارة, سحب, عزم, boost, turbo, whistle, power]', '{"category":"أسئلة شائعة - موتور M266","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('ريحة عادم في الكابينة وصوت تك تك من ناحية الرشاشات في الديزل — ده أشهر عيب في OM640: جلدة الرشاش النحاس بتسريب، وغازات الحريق بتطلع من جنب الرشاش لفوق وتعمل رواسب سودة زي القطران حوالين بيت الرشاش. العلامات: صوت تك تك أو صفير ضعيف مع الموتور شغال، ريحة عادم جوه الكابينة والعربية واقفة والتكييف على الهوا الخارجي، رواسب سودة حوالين الرشاش، وتقطيع أو صعوبة دوارة.
ما ينفعش يتأجل: الرواسب بتزود مع الوقت والرشاش بيلزق في وش السلندر، وساعتها الفك محتاج أدوات خاصة.
الخطوات: 1- شيل غطا الموتور وشيك على بيوت الرشاشات، الرواسب السودة علامة واضحة. 2- رش شوية مياه على بيت الرشاش والموتور شغال، لو الصوت اتغير يبقى فيه تسريب. 3- الإصلاح في ورشة: تنظيف بيت الرشاش وقص القاعدة وجلدة نحاس ومسمار جديد. 4- في الغالب بيتغيروا مع بعض، اسأل الورشة تكشف على الأربعة. [phrasings: بلاك ديث في الرشاشات | رشاشات الديزل بتنفخ | ريحة شكمان جوه العربية وهي واقفة | رواسب سودة حوالين الرشاش | injector seal leak OM640 black death | diesel smell in cabin at standstill] [aliases: رشاشات, رشاش, بلاك ديث, ديزل, ريحة, عادم, شكمان, injector, seal, black death, diesel]', '{"category":"أسئلة شائعة - ديزل OM640","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('سحب ضعيف ودخان أسود واستهلاك بنزين عالي في الديزل — بلف الـ EGR في OM640 بيتسد بالكربون، وخصوصاً في العربيات اللي شغلها كله مشاوير قصيرة وجوه البلد. البلف المسدود بيخنق الموتور: سحب ضعيف، دخان أسود مع الدوسة، استهلاك بنزين أعلى، رعشة سلانسيه، وساعات لمبة الموتور.
الخطوات: 1- اكشف بالجهاز الأول، كود تدفق الـ EGR بيأكد التشخيص. 2- التنظيف ممكن، بس البلف المسدود من زمان بيتغير أضمن. 3- بعد التنظيف اعمل مشوار طويل على سرعة عالية، المشاوير القصيرة هي اللي بترجع السدادة. 4- لو الدخان الأسود فضل بعد الـ EGR، الشيك على الرشاشات وفلتر الهوا وضغط التوربو. [phrasings: EGR مسدود | دخان أسود من الشكمان | ضعف سحب في B200 CDI | العربية بتتعب في الطلعة | EGR valve coked OM640 | black smoke diesel W245] [aliases: EGR, دخان, اسود, سحب, استهلاك, ديزل, soot, black smoke, clogged, valve]', '{"category":"أسئلة شائعة - ديزل OM640","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('لمبة الفلتر منورة والموتور مش بيسحب بعد مشاوير قصيرة في الديزل — فلتر الجزيئات في OM640 محتاج حرارة وسرعة عشان ينضف نفسه، والمشاوير القصيرة في البلد مش بتوصله لده، فالفلتر بيتسد والعربية بتدخل وضع الطوارئ.
الخطوات: 1- لو اللمبة نورت ومش معاها رسالة إن العربية هتقف، اطلع مشوار 20-30 دقيقة على سرعة ثابتة عالية شوية عشان الفلتر يعمل دورة تنضيف. 2- لو رجعت تاني بسرعة، يبقى فيه عيب تاني بيمنع التنضيف، اكشف على الـ EGR والرشاشات وحساس الحرارة. 3- زيت الموتور لازم يكون Low SAPS بمواصفة MB 229.31 أو 229.51، الزيت الغلط بيسد الفلتر. 4- التنضيف الجبري أو التغيير في ورشة متخصصة، ومتحاولش تفك الفلتر بنفسك. [phrasings: DPF مسدود | فلتر الجزيئات | العربية بتدخل limp بعد مشاوير قصيرة | DPF regeneration short trips OM640 | diesel particulate filter warning W245] [aliases: DPF, فلتر, جزيئات, دخان, limp, regeneration, particulate, diesel]', '{"category":"أسئلة شائعة - ديزل OM640","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('العربية الديزل بتغيب في الدوارة في البرد — الدوارة الطويلة في الديزل على البارد غالباً شمعات التسخين أو الكنترول بتاعها. في OM640 الشمعات بتميل تلزق في وش السلندر، ولو اتكسرت وانت بتفكها الفك بيبقى عملية كبيرة. عشان كده بتتفك والعربية سخنة وبسبراي تخليص، وده شغل ورشة مش شغل بيت.
الخطوات: 1- اكشف بالجهاز على دايرة التسخين الأول، الكنترول أرخص من الشمعات. 2- لو الشمعات هي المشكلة، غيّرها كلها مع بعض. 3- لو شمعة اتكسرت أثناء الفك، متحاولش تخرجها بنفسك. 4- في الشتا الطويلة استنى لمبة التسخين تنطفى قبل الدوارة. [phrasings: بوجيهات التسخين | شمعات التسخين | الدوارة طويلة الصبح في الشتا | glow plugs W245 diesel | hard cold start diesel W245] [aliases: بوجيهات, تسخين, شمعات, دوارة, بارد, شتا, glow, plug, plugs, cold start, diesel]', '{"category":"أسئلة شائعة - ديزل OM640","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('خشخشة معدنية أول ما أدور العربية الديزل — خشخشة معدنية في أول ثواني الدوارة في الديزل وبتخف لما تسخن معناها شداد الجنزير بقى ضعيف. في OM640 الجنزير نفسه قوي، بس الشداد بيتأثر بإهمال تغيير الزيت.
الخطوات: 1- سجل الصوت من الكبوت والعربية باردة، الفرق بين ثانية وثلاث ثواني مهم. 2- اكشف بالجهاز على أكواد توافق الكامة والكرنك. 3- غيّر الزيت والفلتر بمواصفة MB 229.31 أو 229.51 في وقته، الزيت الغلط أو المتأخر بيزيد المشكلة. 4- لو الخشخشة بتطول أو معاها ضعف سحب، وقف الشيك عند ورشة متخصصة: تغيير الجنزير في الموتور ده شغل كبير لأن الموتور مايل في أرضية العربية، وممكن يحتاج تنزيل الشاسيه الأمامي. [phrasings: جنزير الكاتينة في الديزل | صوت خشخشة على البارد ديزل | صوت معدني بيخف لما تسخن | OM640 timing chain rattle cold start | diesel chain tensioner noise] [aliases: جنزير, كاتينة, خشخشة, معدني, بارد, ديزل, chain, tensioner, rattle, timing]', '{"category":"أسئلة شائعة - ديزل OM640","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('زيت بينقط من ناحية فلتر الزيت في الديزل — تسريب الزيت من ناحية بيت فلتر الزيت في OM640 غالباً جوان مبرد الزيت (oil cooler gasket) أو جوان بيت الفلتر نفسه. التسريب هنا بيبان أكتر والعربية واقفة بعد مشوار، وبيتجمع على الكارتير.
الخطوات: 1- نضف المكان من تحت وسيبه ليلة وشوف نقطة الزيت منين بالظبط. 2- غيّر الجوان مع فلتر الزيت في نفس الوقت. 3- تابع مستوى الزيت بعد الإصلاح، لأن التسريب الصغير لو اتساب بيقلل الزيت ويضر التوربو. 4- لو الزيت بينقط على الشكمان فيه ريحة زيت محروق، ما تتأجلش. [phrasings: تسريب زيت حوالين فلتر الزيت | نقطة زيت تحت العربية من ناحية الفلتر | oil leak at filter housing OM640 | oil cooler gasket leak W245 diesel] [aliases: زيت, تسريب, فلتر, نقطة, oil, leak, cooler, gasket, filter]', '{"category":"أسئلة شائعة - ديزل OM640","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('التكييف بيطلع هوا سخن أو مش مبرد خالص — التكييف السخن ليه أربع أسباب، والترتيب من الأرخص:
1- نقص فريون بسبب تسريب. أشهر نقطة تسريب في W245 هي السربنتينة الأمامية (condenser) اللي راكبة ورا الشبكة ومكشوفة للزلط.
2- الكمبريسور مش بيلقط: شيك الفيوز والريلاي الأول، وبعدين الكهربا الواصلة للكمبريسور.
3- المروحة أو مقاومة البلاور: الهوا نفسه ضعيف.
4- لوحة التكييف أو موتور توزيع الهوا: الهوا ساقع في اتجاه غلط أو التبريد شغال والسخن مفتوح.
الخطوات: 1- شغل التكييف على أبرد درجة وحدد: الهوا ضعيف ولا قوي بس سخن. 2- شيك الفيوزات والريلاي. 3- اكشف على ضغط الفريون، لو ناقص يبقى لازم كشف تسريب قبل التعبئة، مش تعبئة بس. 4- الفريون اللي بينقص كل شهرين معناه تسريب حقيقي، والكشف بالصبغة أو الجهاز. [phrasings: التكييف مش ببرد | هوا التكييف سخن | التكييف بيفصل ويشتغل | AC not cold W245 | air conditioning blows warm air] [aliases: تكييف, مكيف, سخن, مش ببرد, فريون, AC, cold, warm, refrigerant, compressor]', '{"category":"أسئلة شائعة - تكييف","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('مياه في الشنطة أو في بيت الاستبن بعد المطر — المياه في الشنطة أو بيت الاستبن في W245 بتيجي من جلدة الفانوس الخلفي أو من جلدة الباب الخلفي أو من خرطوم تصريف فتحة السقف لو العربية فيها بانوراما.
الخطوات: 1- نشف الشنطة كويس وحدد منين المياه بتدخل: رش مياه على الفانوس الخلفي والباب بخرطوم وحد يبص من جوه. 2- جلدة الفانوس الخلفي من أشهر الأسباب، بتتغير أو بتتعالج بسيليكون مخصص. 3- شيك خراطيم تصريف فتحة السقف لو موجودة. 4- نضف بيت الاستبن وجففه، المياه الراكدة هناك بتوصل للضفاير والوحدات الكهربائية وبعدها تبدأ مشاكل أكبر. [phrasings: الشنطة فيها مياه | تسريب مياه من الفوانيس الخلفية | ريحة رطوبة في الشنطة | water in boot W245 | tail light seal leak W245] [aliases: مياه, ميه, الشنطة, استبن, تسريب, رطوبة, water, boot, trunk, leak, tail light]', '{"category":"أسئلة شائعة - كهرباء ولمبات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('رجة وتكتكة في الطلعة في العربية الفتيس العادة — الرجة والتكتكة في الطلعة في النسخة الفتيس العادة بتيجي من الحدافة الثنائية (dual mass flywheel)، ودي من نقاط الضعف المعروفة في W245 الفتيس العادة. العلامات: رجة مع أول حركة، تكتكة أو رعشة مع تغيير النقلات، وساعات صوت مع إطفاء الموتور.
الخطوات: 1- جرب الطلعة على الأول والتاني بهدوء وراقب الرجة. 2- اكشف على الحدافة والكلتش عند ورشة، الشغل بيحتاج تنزيل الفتيس فمش شغل بيت. 3- في الغالب الحدافة والكلتش بيتغيروا مع بعض. 4- الرجة ممكن كمان تكون من كرسي موتور أو كرسي فتيس، فخلي الورشة تشيك عليهم قبل الفك. [phrasings: الحدافة الثنائية | رجة مع الطلعة في الفتيس العادة | صوت تكتكة مع تغيير النقلات | dual mass flywheel W245 manual | judder pulling away manual gearbox] [aliases: حدافة, رجة, تكتكة, طلعة, نقلات, فتيس, flywheel, DMF, judder, manual]', '{"category":"أسئلة شائعة - فتيس CVT","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('لمبة منورة في الطابلوه ومش عارف أعمل إيه — قاعدة بسيطة قبل أي حاجة: اللمبة الحمرا (زيت، حرارة، فرامل، بطارية) معناها وقف العربية في أمان، واللمبة الصفرا معناها اكشف قريب ومتسافرش عليها.
اللمبات اللي بتظهر مع بعض في W245 ليها قصة:
- ABS و ESP و BAS مع بعض: أشهر سبب مفتاح الفرامل (stop light switch)، وبعده البطارية القديمة، وبعده حساس سرعة عجلة. لو معاهم عداد السرعة فصل، يبقى حساس العجلة.
- لو اللمبات دي نورت بعد تغيير بطارية أو فصلها، جرب تدور العربية وتلف الطارة لآخر اليمين ولآخر الشمال وترجع للنص، وتطفي وتدور تاني، قبل ما تفترض إن فيه عيب.
الخطوات: 1- اقرأ الكود بالجهاز أو من قائمة الأكواد في التطبيق. 2- متطفيش اللمبة قبل ما تعرف السبب. 3- لمبة الزيت أو الحرارة لو نورت والعربية ماشية، وقف على جنب على طول. [phrasings: لمبة حمرا في الطابلوه | لمبة صفرا منورة ومش عارف معناها | لمبة منورة ومش عارف السبب | warning light on dashboard W245 | dashboard light came on what to do] [aliases: لمبة, لمبه, لمبات, طابلوه, منورة, تحذير, warning, light, dash, dashboard]', '{"category":"أسئلة شائعة - كهرباء ولمبات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('لمبات بتنور مع بعض والعربية بتدور بصعوبة — بطارية قديمة أو جهد واطي بيعمل لمبات كتير مع بعض من غير أي عيب حقيقي، لأن الوحدات الإلكترونية بتحتاج جهد ثابت. لو العربية قعدت فترة أو البطارية عدت خمس سنين، ابدأ بالبطارية قبل أي كشف تاني.
الخطوات: 1- قيس الجهد والعربية واقفة والعربية دايرة: أقل من 12.2 فولت وهي واقفة أو أقل من 13.5 وهي دايرة معناه بطارية أو دينامو. 2- لو البطارية اتغيرت، لف الطارة لآخر اليمين ولآخر الشمال والعربية دايرة، وبعدين اطفي ودور تاني، اللمبات في الغالب هتطفي. 3- لو اللمبات رجعت تاني بعد يومين، يبقى فيه استهلاك أو عيب في الشحن، وده موضوع تاني. [phrasings: البطارية القديمة بتعمل لمبات | الدوارة تقيلة واللمبات بتنور | لمبات ABS و ESP مع بعض بعد ما العربية قعدت | old battery causes warning lights Mercedes | multiple warning lights after flat battery] [aliases: بطارية, بطاريه, لمبات, دوارة, تقيلة, battery, voltage, undervoltage, warning]', '{"category":"أسئلة شائعة - كهرباء ولمبات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('في صرير أو كركرة في العفشة على المطبات — الصرير أو الكركرة على المطبات بتيجي من جلد العفشة الناشفة أو المتآكلة، مش من حديد:
- جلد المثبت (anti-roll bar bushes) بتجف وتنشف مع العمر وبتزيق مع كل مطب.
- جلد المقصات وذراع العجلة الخلفية.
- كرسي المساعد العلوي (strut mount) لو الصوت من فوق العجلة.
- قواعد السوستة لو الصوت من ناحية السوستة.
الخطوات: 1- والعربية واقفة اضغط على كل ركن من فوق والعربية بتنط، وحد يسمع الصوت جاي منين. 2- رش سبراي سيليكون مخصص للجلد على الجلد واحدة واحدة وجرب بعد كل واحدة، الجلبة اللي صوتها راح هي المشكلة. 3- ارفع العربية وشيك على الجلد المشققة أو المقطوعة. 4- الجلبة المتآكلة بتتغير، والصرير اللي بيرجع بعد أسبوع معناه الجلبة خلصت مش إنها محتاجة تشحيم. [phrasings: العفشة بتزيق على المطبات | صوت كركرة من تحت العربية | صرير في العجل لما العربية تتحرك | suspension creaking over bumps | squeaking suspension W245] [aliases: صرير, كركرة, صرصرة, زيق, مطبات, جلد, بوش, creak, squeak, squeaking]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('العربية حاسة ناشفة وأي مطب صغير بيتحس جوه العربية — الإحساس إن كل مطب صغير بيوصل لجوه العربية ليه سببين أساسيين: مساعدين خلصانين أو سوستة تعبت. المساعد اللي خلص بيمر جزء من مشواره بسهولة وبعدين يخبط، وده اللي بيخلي المطب الصغير إحساسه كبير. كمان كرسي المساعد العلوي لو بايظ بيزود الإحساس ده.
الخطوات: 1- ارفع العربية وشيك على أثر زيت على المساعدين. 2- اضغط على كل ركن وحد يبص على المساعد وهو بيتحرك، الحركة اللي مش منتظمة علامة. 3- شيك على كرسي المساعد من فوق. 4- المساعدين بيتغيروا مع بعض على نفس المحور. لو العربية بتنزل من ناحية ورا يبقى السوستة كمان. [phrasings: العفشة ناشفة وبتخبط على أي مطب | العربية مش بتمتص المطبات | firm ride clunk over small bumps W245 | harsh suspension noise] [aliases: ناشفة, نشفه, مطب, مطبات, بتمتص, firm, harsh, ride]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('فيه ونة أو دوشة بتزيد مع السرعة من ناحية عجلة — الونة اللي بتزيد مع السرعة غالباً بلية عجل، والعلامة اللي بتفرقها عن أي صوت تاني إنها بتتبع سرعة العربية مش سرعة الموتور:
- جرب تحط الفتيس على الفاضي والعربية ماشية على نفس السرعة، لو الصوت زي ما هو يبقى مش من الموتور.
- الصوت بيتغير لما تحمل ناحية في الملف، الناحية اللي الصوت بيزيد فيها هي البلية البايظة.
- جرب تعجل وتفرمل بهدوء، لو الصوت اختفى أو اتغير يبقى الشيك على الفرامل الأول.
الخطوات: 1- ارفع العجلة المشتبه فيها ولفها بإيدك واسمع. 2- حرك العجلة من فوق لتحت ومن يمين لشمال، أي بوش يبقى البلية أو الذراع. 3- البلية في W245 بتتغير كوحدة كاملة مش بتتصلح. 4- بلية مزعجة ما تسافرش عليها، لأنها في الآخر بتقفش. [phrasings: صوت ونة من العجل بيزيد مع السرعة | زنة من ناحية ورا بتزيد كل ما أسرع | صوت دوشة في العجل مش من الموتور | wheel bearing noise humming W245 | hum from one wheel at speed] [aliases: ونة, ونه, زنة, زنه, دوشة, عجل, بلية, hum, humming, bearing, wheel]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('الكاوتش بيتآكل من ناحية واحدة أو من جوه — شكل التآكل بيقولك العيب فين:
- أكل من جوه (ناحية العربية): ميل العجلة (camber) أو زوايا مش مظبوطة، وفي W245 العجل الخلفي بيتآكل من جوه لما الجلبة أو الذراع يتعبوا.
- أكل من بره: زوايا أو مطب جامع أخد الذراع.
- أكل متعرج أو متفاوت على السطح: مساعدين خلصانين أو جلد مقصات.
- أكل في نص الكاوتش: ضغط هوا عالي، وعلى الجانبين: ضغط واطي.
الخطوات: 1- قيس ضغط الكاوتش على البارد. 2- شيك على بوش العجل بإيدك. 3- ظبط الزوايا بعد أي شغل في العفشة أو بعد مطب جامد. 4- الكاوتش اللي اتآكل خلاص ما بينفعش يتظبط عليه زوايا، غيره الأول. [phrasings: الكاوتش بياكل من جوه | العجل بياكل من بره | الكاوتش بيخلص بسرعة من ناحية | uneven tyre wear W245 | inner edge tyre wear] [aliases: كاوتش, تآكل, بياكل, جوه, بره, زوايا, tyre, tire, wear, alignment]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('العربية بتحدف على ناحية وأنا ماشي — الحدف ليه أسباب بتترتب من الأرخص:
1- ضغط كاوتش مختلف بين الناحيتين، أو كاوتش مستهلك من ناحية.
2- زوايا اتلخبطت بعد مطب أو رصيف.
3- فرامل بتسحب: لو العجلة ناحية الحدف سخنة أكتر من التانية بعد مشوار، يبقى الكاليبر قافش وده خطر.
4- بوش في البارة أو كرة المقص.
الخطوات: 1- قيس الضغط في الأربع عجلات. 2- بدل العجل الأمامي يمين وشمال وشوف الحدف اتحول ولا لأ. 3- حس على سخونة الجنوط بعد مشوار قصير. 4- ظبط زوايا، ولو الحدف رجع يبقى فيه بوش في العفشة لازم يتصلح قبل الزوايا. [phrasings: العربية بتحدف يمين | العربية بتحدف شمال | الدركسيون مايل والعربية ماشية عدل | car pulls to one side W245 | steering pulls right] [aliases: حدف, بتحدف, بيحدف, مايل, ناحية, pull, pulls, alignment]', '{"category":"أسئلة شائعة - عفشة وخبطات","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('قفل الباب بيعمل صوت تك تك سريع والزرار بيرعش — الصوت اللي شبه الرشاش في أبواب W245 معناه إن سوستة الأكتور جوه القفل كسرت أو تعبت، فالمسمار بيفضل يرتد. الأول جرّب الحل الرخيص: نضف عمود الأكتور وشحمه بسبراي سيليكون، ده حل ناس كتير وقف عندهم الصوت، بس مش دايماً بيعيش. لو الصوت رجع، الأكتور بيتفك والسوستة بتتغير أو الأكتور كامل بيتغير. فك كارت الباب محتاج برشام 5 مم، وممكن الباب ما يقفلش كويس لو البرشام مش مربوط صح، فالأفضل شغل ورشة. [phrasings: القفل بيفضل يفتح ويقفل لوحده | زرار الباب بيرعش | صوت رشاش من الباب لما أقفل | door lock bouncing machine gun W245 | central locking keeps locking unlocking] [aliases: قفل, سنتر, زرار, بيرعش, تك تك, باب, lock, bouncing, central locking]', '{"category":"أسئلة شائعة - أبواب وقفل مركزي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('السنتر بيقفل كل الأبواب ما عدا باب واحد — لما السنتر يشتغل على كل الأبواب إلا باب واحد، العيب في أكتور القفل في الباب ده نفسه مش في الريموت. في W245 بيتقال كتير إن الكشف بالجهاز بيطلع سليم لأن العيب ميكانيكي جوه القفل، وممكن بابين يبوظوا في نفس الفترة.
الخطوات: 1- اسمع الباب وهو بيقفل، لو مفيش صوت خالص يبقى مفيش كهربا واصلة، لو فيه صوت وترعش يبقى الأكتور. 2- جرب تقفل الباب بالمفتاح من الكالون، لو قفل يبقى الميكانيكا سليمة. 3- شيك فيشة ضفيرة الباب قبل ما تغير الأكتور. 4- الأكتور الجديد أضمن من المستعمل، ولو هتجيب مستعمل اتأكد إنه نفس رقم القطعة. [phrasings: باب واحد مش بيقفل بالريموت | باب الراكب مش بيقفل | السنتر بيعمل صوت والقفل مش بيتم | one door will not lock W245 | central locking clicks but door stays unlocked] [aliases: سنتر, قفل, باب, مش بيقفل, ريموت, lock, locking, door]', '{"category":"أسئلة شائعة - أبواب وقفل مركزي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('الباب بيحتفظ بمياه وبتنقط لما أفتحه — المياه اللي بتتنقط من الباب لما تفتحه معناها إن المياه داخلة الباب ومش لاقية مخرج:
- فتات تصريف الباب (drain holes) تحت الباب مسدودة بالطين أو الأوراق.
- جلدة الإزاز مش قافلة كويس فبتدخل مياه للباب.
- جلدة بين الباب والباب اللي جنبه مش راكبة في مكانها.
الخطوات: 1- افتح الباب وشوف فتات التصريف تحت، نضفها بسلك رفيع. 2- رش مياه على الإزاز وحد يبص من جوه الباب. 3- شيك الجلد كلها راكبة في مجراها. 4- لو المياه وصلت للموكيت جوه، يبقى الموضوع أكبر من الباب وشوف عنصر المياه في الصالون. [phrasings: مياه بتنزل من تحت الباب | الباب فيه مياه من جوه | جلدة الباب بتشرب مياه | water trapped in door W245 | water drips from door when opened] [aliases: باب, مياه, ميه, جلدة, تنقط, water, door, seal, drain]', '{"category":"أسئلة شائعة - أبواب وقفل مركزي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('العربية بتدور تقيل كأنها هتفصل — الدوارة البطيئة سببها الأول البطارية أو وصلاتها، وبعدها المارش:
- بطارية قديمة أو مشحونة ناقص، وده أشهر سبب.
- أطراف البطارية متأكسدة أو مش مربوطة، والكابل الأرضي مرتخي.
- المارش نفسه بيسحب زيادة.
- في الديزل شمعات التسخين بتطول الدوارة.
الخطوات: 1- قيس الجهد: أقل من 12.2 فولت والعربية واقفة يبقى البطارية ناقصة. 2- نضف أطراف البطارية واربطها كويس. 3- لو البطارية جديدة والدوارة لسه تقيلة، يبقى الشيك على المارش والكابل الأرضي. 4- الدوارة البطيئة المتكررة بتضر المارش، ما تسيبهاش. [phrasings: الدوارة بقت بطيئة | المارش بيلف بالعافية | العربية بتدور بصعوبة الصبح | slow crank W245 | engine cranks slowly] [aliases: دوارة, بطيئة, مارش, بتدور, صعوبة, crank, slow, starter, battery]', '{"category":"أسئلة شائعة - دوارة وبطارية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('تك تك سريع والعربية مش بتدور — التك تك السريع معناه إن فيه كهربا كفاية تشغل الكونتاكتور بس مش كفاية تدير المارش. أشهر سبب بطارية ضعيفة، حتى لو اللمبات والكاسيت شغالين، لأن المارش بيسحب تيار كبير. كمان أطراف بطارية متأكسدة أو كابل أرضي مرتخي أو مارش بايظ.
الخطوات: 1- شوف اللمبات في الطابلوه بترعش مع التك تك؟ ده تأكيد على ضعف البطارية. 2- نضف أطراف البطارية واربطها. 3- جرب تشحن البطارية أو تدور بكابل من عربية تانية، لو دارت يبقى البطارية أو الشحن. 4- لو البطارية قوية وفيه كليك واحد قوي ومفيش لف، يبقى الشيك على المارش. [phrasings: العربية مش بتدور وفيها تك تك | صوت كليك والعربية واقفة | اللمبات بترعش والعربية مش بتدور | clicking noise no start W245 | rapid clicking when starting] [aliases: تك تك, كليك, مش بتدور, لمبات, بترعش, click, clicking, start, starter]', '{"category":"أسئلة شائعة - دوارة وبطارية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('الريموت مش بيفتح ولا بيقفل العربية — لو المفتاح بيدور العربية بس الريموت مش بيفتح، المشكلة في الريموت نفسه أو في استقبال العربية مش في الإيموبليزر:
1- غير بطارية الريموت (CR2025) الأول.
2- اضغط أي زرار وبص على الليد الأحمر في المفتاح، لو مش بينور يبقى الريموت بايظ.
3- جرب المفتاح الاحتياطي، لو شغال يبقى المشكلة في المفتاح الأول.
4- لو الاتنين مش شغالين، يبقى الشيك على هوائي الاستقبال أو وحدة الاستقبال في العربية.
5- الريموت اللي بيسقط كتير أو دخل مياه بيتصلح بمفتاح جديد مبرمج، مش بلحام. [phrasings: المفتاح مش بيفتح السنتر | الريموت بيشتغل ساعات وبيقطع | المفتاح بيدور العربية بس الريموت مش شغال | key fob not working W245 | remote does not lock unlock] [aliases: ريموت, مفتاح, بيقطع, سنتر, key, fob, remote, battery]', '{"category":"أسئلة شائعة - دوارة وبطارية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('في رفة أو طقطقة في الطابلوه على المطبات — الرفة اللي جاية من الطابلوه على المطبات غالباً حاجة بلاستيك مش مربوطة أو حاجة سايبة ورا الطابلوه، مش عيب ميكانيكي:
- شبكة التهوية أو علبة التابلوه (الدرج) مش قافلة كويس.
- كليبس بلاستيك مكسور في الطابلوه.
- حاجة سايبة ورا الطابلوه زي ضفيرة أو جزء مش مربوط.
- سنادات الموتور لو الصوت بيزيد مع السلانسيه.
الخطوات: 1- والعربية ماشية على مطب، اضغط على أجزاء الطابلوه بإيدك جزء جزء، الجزء اللي الصوت بيروح لما تضغطه هو المشكلة. 2- افتح الدرج وشوف فيه حاجة سايبة. 3- فك شبكة التهوية والدرج وشوف بكاميرا أو بكشاف لو فيه حاجة ملامسة. 4- الحل غالباً تبطين لباد أو ربط، مش تغيير قطعة. [phrasings: الطابلوه بيرف | صوت في الطابلوه من ناحية الراكب | طقطقة جوه العربية على الحفر | dashboard rattle W245 | rattle from dashboard over bumps] [aliases: رفة, رفيف, طقطقة, طابلوه, صالون, rattle, dashboard, trim]', '{"category":"أسئلة شائعة - صالون وداخلية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('ريحة عفن أو رطوبة جوه العربية — ريحة العفن بتيجي من حاجة مبلولة، ومش من التكييف بس:
- فلتر التكييف (pollen filter) مبلول ومليان ورق شجر، وده أشهر سبب. الفلتر نفسه بيتحط تحت فتحة تصريف الشاسيه اللي بتتسد بورق الشجر.
- مياه راكدة في الموكيت أو اللباد اللي تحته، وممكن الموكيت يبان ناشف وفوق اللباد مبلول.
- تصريف التكييف مسدود فالمياه بتتجمع جوه.
- فتات تصريف الأبواب مسدودة.
الخطوات: 1- شيل فلتر التكييف وشوف حالته، لو مبلول غيره ونضف الفتحة اللي حواليه. 2- نضف فتحات تصريف الشاسيه من ورق الشجر. 3- حس على الموكيت واللباد تحت الكراسي. 4- جفف العربية بتهوية حقيقية، متغطيهاش وهي مبلولة. [phrasings: ريحة وحشة في التكييف | ريحة رطوبة في الصالون | ريحة عفن الصبح | musty smell in cabin W245 | damp smell air conditioning] [aliases: ريحة, عفن, رطوبة, وحشة, تكييف, smell, musty, damp, mildew]', '{"category":"أسئلة شائعة - صالون وداخلية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('الموكيت تحت الكراسي مبلول والمياه بتظهر في الشنطة — المياه تحت الموكيت في W245 خطيرة على الكهربا، لأن وحدة الهاتف تحت كرسي السواق ووحدات الكهربا تحت الأرضية. المصادر المعروفة:
- جلد الأبواب والإزاز، والمياه بتدخل من الباب للموكيت.
- فتات (grommets) في أرضية العربية: اتنين تحت الموكيت ناحية الشمال ورا، واتنين في أرضية الراكب قدام، والمطاط بيتقصف مع العمر.
- تصريف الشاسيه تحت فلتر التكييف بيتسد بورق الشجر والمياه بتدخل من فتحة الهوا.
- تصريف فتحة السقف (البانوراما) لو موجودة.
- السواقة في مياه عالية بتدخل من الفتات.
الخطوات: 1- شيل الموكيت ونشف اللباد كويس، متجففهوش بالغطا. 2- رش مياه بخرطوم وحد يبص من جوه. 3- شيك الفتات والجلد والتصريفات. 4- لو وحدة تحت الكرسي اتغطست، افصل البطارية وشيك عليها. [phrasings: مياه تحت كرسي السواق | الموكيت مبلول من تحت | مياه في بيت الاستبن | wet carpet W245 | water under seats and in spare wheel well] [aliases: موكيت, مبلول, مياه, ميه, استبن, شنطة, carpet, wet, water, leak]', '{"category":"أسئلة شائعة - صالون وداخلية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('كنبة ورا مش بتتني والذراع مش بيفتحها — الكنبة الخلفية في W245 بتتفك بكابل (Bowden cable) واصل من الذراع للقفل. لو الذراع بيتحرك والكنبة مش بتفتح، يبقى الكابل اتقطع أو القفل لزق.
الخطوات: 1- جرب الذراع التاني لو موجود، وشوف الفرق. 2- حرك الكنبة لقدام ولورا وهي بتفتح، ساعات القفل بيفك بالحركة. 3- شيل لباد الكنبة من ورا وشوف الكابل واصل ولا مقطوع. 4- تغيير الكابل إجراء موثق عند مرسيدس وفيه خطوات فك اللباد والقفل، والأفضل ورشة أو حد فاهم، لأن القفل ممكن يتكسر لو اتعامل بالعافية. [phrasings: الكنبة ورا قافلة ومش بتتني | كرسي ورا مش بيتطبق | الذراع اللي جنب الكنبة مش بيفتح | rear seat backrest will not release W245 | rear seat folding stuck] [aliases: كنبة, كرسي, ورا, بتتني, ذراع, قافل, seat, backrest, release, fold]', '{"category":"أسئلة شائعة - صالون وداخلية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('نور الصالون مش بينور أو بينور ساعات — نور الصالون في W245 بيتحكم فيه من لوحة السقف ومعاه حساس ضوء، فقبل ما تفترض إن فيه عيب:
1- شيك على وضع المفتاح: نور دائم، نور مع فتح الباب، أو مقفول.
2- النور مش بينور في النهار وده طبيعي لو الحساس شغال، جرب في مكان ضلمة.
3- شيك اللمبة نفسها، ولمبة الصالون من الفيوز 8 (لوحة تحكم السقف والإضاءة العلوية).
4- لو لمبة واحدة بس مش شغالة، المشكلة في اللمبة أو الفيشة. لو كل النور مش شغال، يبقى لوحة السقف أو الفيوز.
5- فيوزات W245 تحت أرضية الراكب قدام، وشيك على الفيوز بنفس الأمبير. [phrasings: لمبة الصالون مش شغالة | نور العربية من جوه مش بينور | لمبة السقف بتشتغل وتطفي | interior light not working W245 | dome light intermittent] [aliases: نور, لمبة, صالون, سقف, داخلي, light, interior, dome]', '{"category":"أسئلة شائعة - صالون وداخلية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('صوت صفارة أو زعيق من مروحة التكييف — صفارة المروحة غالباً مش عيب في المروحة نفسها، دي نتيجة إن مياه وصلت للمروحة وبوظت البلية. في W245 المياه اللي بتعدي على المروحة بتروح لحوض البطارية، وبتضر مقاومة المروحة والضفيرة كمان.
الخطوات: 1- شيك حوض البطارية والفيوزات على أي أثر مياه أو صدأ. 2- نضف فلتر التكييف وفتحة التصريف اللي حواليه، لأنها مصدر المياه. 3- لو الصوت مستمر، المروحة بتتغير، ومش بتنشحم. 4- لو سرعة واحدة بس من المروحة شغالة، يبقى مقاومة المروحة كمان بايظة.
ما تسيبش المياه في حوض البطارية، لأنها بتوصل لوحدات الكهربا. [phrasings: المروحة بتزعق لما ألف | صوت من المروحة مع الملفات | المروحة بتطلع صوت صفارة | blower motor squeal W245 | fan squealing when turning] [aliases: مروحة, بلاور, زعيق, صفارة, تكييف, fan, blower, squeal, squeak]', '{"category":"أسئلة شائعة - صالون وداخلية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('غطا التانك مش بيفتح — غطا التانك في W245 بيتقفل بموتور صغير (أكتور) مع السنتر، فلو مش بيفتح:
1- جرب تقفل وتفتح السنتر والعربية واقفة واسمع صوت الأكتور في ناحية التانك.
2- شيك فيوز السنتر، ولو السنتر شغال على الأبواب بس التانك مش بيفتح يبقى الأكتور أو الضفيرة.
3- من جوه الشنطة فيه طريق لفك الغطا يدوياً، وده اللي بيستخدمه الناس لما الأكتور يبوظ.
4- لو الأكتور بايظ، بيتغير، وده إجراء موثق عند مرسيدس، ومحتاج فك بطانة الشنطة من الناحية دي. [phrasings: غطا البنزين قافل ومش بيفتح | مش عارف أفتح التانك | غطا التانك بيقفل بالسنتر ومش بيفتح | fuel filler flap will not open W245 | fuel door stuck] [aliases: تانك, بنزين, غطا, بيفتح, قافل, fuel, flap, cap, filler]', '{"category":"أسئلة شائعة - بودي وإكسسوار","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('المساحات بتنط أو بتزيق على الزجاج — تنطيط المساحات ليه ترتيب واضح، ومش دايماً الكاوتش هو السبب:
1- نضف الزجاج كويس من بره، الترسبات والشمع اللي على الزجاج بيخلي الكاوتش ينط حتى لو جديد.
2- غير الكاوتش لو عمره سنة أو أكتر أو حالته مش كويسة.
3- لو لسه بتنط، زاوية ذراع المساحة (attack angle) على الزجاج مش مضبوطة، وده بيتظبط بورشة أو بحنية بسيطة للذراع.
4- نضف الزجاج بجيل أو clay bar لو الترسبات قديمة، ده حل ناس كتير.
5- متشغّلش المساحات على زجاج ناشف، ده بيبوظ الكاوتش بسرعة. [phrasings: المساحات بتعمل صوت على الزجاج | المساحة بتسيب خطوط | المساحات بتتهز | wipers judder W245 | windscreen wipers smear] [aliases: مساحات, مساحة, زجاج, بتزيق, بتنط, wiper, wipers, judder, smear]', '{"category":"أسئلة شائعة - بودي وإكسسوار","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('المراية الكهربا مش بتتظبط والإشارة فيها مش شغالة — أعطال المراية في W245 بتيجي من الضفيرة اللي جوه المراية نفسها. الفتح والقفل المتكرر بيشد الأسلاك اللي بتغذي التظبيط والإشارة والتدفئة، والسلك بيتقطع عند نقطة الانحناء، فالمراية تبدأ تقطع وبعدها توقف خالص. القفل الكهربائي للمرايا نادراً اللي بيتأثر.
الخطوات: 1- جرب المراية التانية، لو شغالة يبقى العيب في المراية دي. 2- شيك فيشة المراية الأول قبل الفك. 3- الفك واللحام ممكن، بس الأسلاك كلها سودة، فالأفضل تتبع السلك المقطوع بالجهاز أو تسلمها لكهربائي. 4- بعد الإصلاح قلل استخدام قفل المرايا لو مش محتاجه، لأن ده اللي بيقطع الأسلاك. [phrasings: المراية مش بتتحرك بالزرار | إشارة المراية مش شغالة | المراية بتتظبط ساعات وبتقطع | mirror adjustment not working W245 | mirror indicator dead] [aliases: مراية, مرايا, بتتظبط, إشارة, بتقطع, mirror, indicator, adjust]', '{"category":"أسئلة شائعة - بودي وإكسسوار","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('التدفئة مش بتنفخ هوا سخن — التدفئة في W245 بتيجي من مياه الموتور عن طريق بلف يخلط الهوا (blend air flap) وموتور صغير بيفتحه ويقفله. لو الهوا بارد على وضع السخن:
1- شوف مؤشر حرارة الموتور بيوصل للنص ولا لأ، لو الحرارة واطية يبقى الثرموستات أو نقص مياه.
2- اسمع لو موتور خلط الهوا بيتحرك لما تغير من بارد لسخن.
3- لو الهوا ساخن على ناحية وبارد على التانية، يبقى موتور الخلط أو الكابل.
4- موتور الخلط (M2/6) بيتغير من ناحية الدواسة الشمال بعد فك الغطا، وده إجراء موثق عند مرسيدس ومحتاج مزامنة الموتور بعد التركيب.
5- لو مفيش سخن خالص ومستوى المياه مظبوط، يبقى الشيك على ردياتير التدفئة (heater matrix) المسدود. [phrasings: الدفاية مش بتسخن | التكييف بيسخن ساعات ومش بيسخن ساعات | الهوا خارج بارد على وضع السخن | heater not blowing hot W245 | no heat from vents] [aliases: تدفئة, دفاية, سخن, بارد, تكييف, heater, heat, blend, flap]', '{"category":"أسئلة شائعة - تكييف وتدفئة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('سخان الكرسي مش بيسخن — سخان الكرسي في W245 بيتحكم فيه من زرار في لوحة التكييف، والفيوز بتاعه في علبة الفيوزات الداخلية. لو مش بيسخن:
1- شوف لمبة الزرار: لو بتبربش أو بتطفي، النظام فصل نفسه بسبب جهد بطارية واطي، شيل أحمال زي نور القراية وجرب تاني.
2- شيك الفيوز بتاع سخان الكرسي في علبة الفيوزات الداخلية، بنفس الأمبير.
3- لو ناحية واحدة بس مش شغالة، غالباً الزرار أو الضفيرة تحت الكرسي مش الفيوز.
4- لو الزرار بينور ومفيش سخن خالص، يبقى الشيك على الضفيرة تحت الكرسي أو سخان الكرسي نفسه، وده شغل ورشة. [phrasings: الكرسي مش بيسخن | سخان الكرسي شغال ناحية واحدة بس | لمبة زرار السخان بتبربش | heated seat not working W245 | seat heating dead] [aliases: سخان, كرسي, بيسخن, زرار, heated, seat, heating]', '{"category":"أسئلة شائعة - تكييف وتدفئة","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('مقبض الباب من بره مش بيفتح الباب — المقبض الخارجي في W245 فيه قاعدة بلاستيك جواها سستة ومعدن، ومع الاستعمال القاعدة دي بتفك وبتوقع، فالمقبض بيتحرك من غير ما يفتح الباب. العربية بتفضل تتفتح من جوه عادي.
الخطوات: 1- جرب تفتح من جوه، لو فتح يبقى القفل سليم والمشكلة في المقبض. 2- المقبض بيتفك، وكارت الباب بيتفك، وفيه قاعدة معدنية مربوطة ببرشام لازم تتشال للوصول للقاعدة البلاستيك. 3- القطعة البلاستيك الداخلية بتتباع لوحدها أو مع المقبض كامل حسب الباب، فاسأل على القاعدة الأول. 4- الشغل مش صعب بس محتاج برشام ومسمار صح، ولو مش مرتاح سلمها لورشة. [phrasings: الأكرة من بره مش بتفتح | مقبض الباب مكسور | الباب بيتفتح من جوه بس | door handle will not open from outside W245 | outer door handle broken] [aliases: مقبض, أكرة, اكره, باب, مكسور, handle, door, outer]', '{"category":"أسئلة شائعة - أبواب وقفل مركزي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('الباب وقع شوية وبقى بيحتاج دفع جامد عشان يقفل — الباب اللي بيحتاج دفع جامد أو نازل شوية على القايم معناه إن ضبط الباب اتغير، وغالباً المفصلات أو قفل الباب (locking eye) محتاجة ضبط. الباب المايل بيسحب معاه جلدة الباب فبيزود صوت الهوا كمان.
الخطوات: 1- بص على فرق الباب حوالين من فوق ومن تحت، الفرق اللي مش متساوي بيقولك ناحية الضبط. 2- شيك على مسامير المفصلات، لو مرتخية اربطها. 3- الضبط نفسه بيتم بفك قفل الباب (locking eye) على القايم وتحريكه، ومسمار القايم الأمامي لضبط الفرق، وده إجراء موثق عند مرسيدس ومحتاج حساسية عشان الدهان. 4- لو الباب واقع من نفسه ومش ثابت بعد الضبط، يبقى المفصلة تعبت وبتتغير. [phrasings: الباب بيحتاج خبط جامد عشان يقفل | الباب نازل وبيحك في القايم | فرق الباب مش مظبوط | door dropped hard to close W245 | door needs slamming] [aliases: باب, وقع, بيقفل, خبط, فرق, قايم, door, dropped, sagging, close]', '{"category":"أسئلة شائعة - أبواب وقفل مركزي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('صوت هوا أو صفارة من باب على السرعات العالية — صوت الهوا من باب على السرعة ليه ترتيب:
1- الإزاز نفسه مش قافل لآخره. في W245 الإزاز اليدوي في الخلف بيتنزل شوية لوحده مع الوقت، ومش باين بالعين، وده بيعمل صوت هوا واضح.
2- جلدة الباب مش راكبة في مجراها أو متشققة أو ناشفة.
3- الباب محتاج ضبط، فرق الباب مش مظبوط فبيزود الصوت.
4- جلدة الإزاز الخارجية تعبانة.
الخطوات: 1- ارفع الإزاز لآخره بالزرار واسمع تاني. 2- شيك الجلد كلها في مجراها ومفيش حتة مقطوعة. 3- جرب تلزق شريط لاصق على فرق الباب وتجرب، لو الصوت راح يبقى الفرق. 4- الضبط أو تغيير الجلدة، مش شرط تغيير الباب. [phrasings: صفارة هوا من باب العربية | صوت هوا من ناحية الباب ورا | الباب بيسرب هوا على السرعة | wind noise from door W245 | whistling noise at speed] [aliases: هوا, صفارة, باب, سرعات, wind, noise, whistle, door]', '{"category":"أسئلة شائعة - أبواب وقفل مركزي","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('ذراع رفع الكرسي مش بيعلى الكرسي — ذراع رفع الكرسي في W245 ميكانيكي، ولو قافل والكرسي واقف على أوطى وضع، فالمشكلة في آلية الذراع نفسها أو في حاجة في مسار الحركة:
1- جرب تحرك الكرسي لقدام ولورا الأول، ساعات الحركة بتفك الآلية.
2- شوف لو فيه حاجة تحت الكرسي (شنطة، حاجة واقعة) بتمنع الحركة.
3- لو الذراع بيتحرك ومفيش نتيجة، يبقى الآلية جوه الكرسي أو السوستة.
4- فك الكرسي وتصليح الآلية شغل ورشة، ومتحاولش تفكها بعافية لأن الكرسي جزء من السلامة. [phrasings: الكرسي واقف على أوطى وضع | ذراع الكرسي قافل | الكرسي مش بيتحرك لفوق | seat height lever stuck W245 | driver seat will not raise] [aliases: كرسي, ذراع, بيتعلى, قافل, seat, height, lever, raise]', '{"category":"أسئلة شائعة - صالون وداخلية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('حزام الأمان مش بيرجع مكانه — الحزام اللي مش بيرجع أو مش بيشد عيب سلامة، ما ينفعش يتساب:
1- اسحب الحزام لآخره وشوف فيه قطع في الألياف أو آثار حك، أي قطع يبقى الحزام بيتغير مش بيتصلح.
2- شوف الحزام ملفوف على نفسه (تويتس) جوه البلاستيك، وده بيمنع الرجوع.
3- لو الحزام سليم ومش بيرجع، يبقى اللفاف (retractor) تعبان.
4- الحزام جزء من نظام السلامة ومرسيدس بتوصي بتغييره لو فيه أي تلف، ومينفعش يترقع.
5- لو اللمبة أو رسالة الحزام منورة على طول، شوف عنصر SRS. [phrasings: الحزام مرتخي ومش بيشد | الحزام مش بيلف تاني | حزام الأمان بايظ | seat belt will not retract W245 | seat belt loose] [aliases: حزام, أمان, امان, بيرجع, مرتخي, seatbelt, belt, retract]', '{"category":"أسئلة شائعة - صالون وداخلية","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('باب الشنطة مش بيفتح — باب الشنطة اللي بيعلق في W245 بيعمل كده عادةً بسبب قفل الباب أو ضبطه، والفتح اليدوي من جوه هو المخرج الأول:
1- افتح من جوه العربية: الكنبة بتتني وفيه طريق يدوي لفتح الشنطة من جوه، استخدمه.
2- بعد ما تفتح، شوف القفل بيرجع لفوق وهو بيقفل ولا بيلزق.
3- شيك على زراعة الباب والجلدة، لو الباب واقع على القفل بيعلق.
4- لو القفل بيرجع يعلق كل مرة، يبقى القفل أو الأكتور محتاج تغيير، وده أبسط من محاولة فتح الباب بالعافية من بره. [phrasings: الشنطة قافلة ومش بتفتح | باب الشنطة عالق | الشنطة مش بتقفل كويس | tailgate will not open W245 | boot stuck closed] [aliases: شنطة, باب, قافل, بتفتح, tailgate, boot, trunk, locked]', '{"category":"أسئلة شائعة - بودي وإكسسوار","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('لمبة النور الواطي محروقة وعايز أغيرها — النور الواطي في W245 لمبة H7، وتتغير من ورا الفانوس من ناحية الكبوت من غير فك الفانوس:
1- افتح الكبوت وشيل الغطا البلاستيك اللي ورا الفانوس بالكليبس.
2- افصل الفيشة، وبعدين افتح السلك الحامي (safety clamp) بدفعه لقدام ولتحت.
3- شيل اللمبة القديمة، وركب الجديدة بنفس وضع القطع (الجزء المقطوع) بين الجزئين المعدنين.
4- متلمسش زجاج اللمبة بإيدك، الزيت اللي في إيدك بيقصّر عمرها. استخدم جوانتي.
5- ركب الفيشة والغطا، وجرب النور، وشوف اتجاه النور مش عالي على العربيات اللي قدامك. [phrasings: النور الواطي مش شغال | لمبة الفانوس محروقة | عايز أغير لمبة الفانوس الأمامي | low beam bulb replacement W245 | headlight bulb H7] [aliases: لمبة, نور, فانوس, محروقة, H7, bulb, headlight, low beam]', '{"category":"أسئلة شائعة - بودي وإكسسوار","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('البانوراما بتسرب مياه وبقع مياه في السقف — سقف البانوراما في W245 (lamella roof) مش زجاج واحد، هو شرائح مربوطة بجلد على الأطراف، ومفيش جلدة على أركان الشرائح. المياه اللي بتعدي من الأركان دي المفروض تنزل في مجرى (gutter) على الجنبين وتمشي لحد قدام وتنزل تحت العربية من ناحية قايم A. عشان كده التسريب ليه سببين:
1- المجرى مسدود، فالمياه بتطلع على الفرش بدل ما تنزل.
2- الجلد نشفت واتشققت من الشمس والعمر، فالمياه بتعدي أكتر من قدر المجرى.
الخطوات: 1- شوف بقع المياه فين بالظبط، فوق من ناحية القايمين ولا في النص. 2- جرب تسقي العربية بمياه بخرطوم والسقف مقفول وحد يبص من جوه. 3- نضف المجاري، وده أهم خطوة. 4- نضف الجلد وشحمها بكريم سيليكون مخصص للجلد عشان تفضل طرية. 5- لو الفرش اتغطس، نشفه كويس، لأن المياه في السقف بتوصل للضفاير والوحدات.
ملاحظة من الملاك: ركن العربية بميل بسيط (القدام أعلى من الورا) بيخفف التسريب لحد ما تظبط المجاري. [phrasings: فتحة السقف البانوراما بتدخل مياه | بقع مياه على فرش السقف | الموكيت مبلول من ناحية السقف | panorama roof leaking W245 | water stains on headliner lamella roof] [aliases: بانوراما, سقف, تسريب, مياه, بقع, فرش, panorama, roof, leak, headliner]', '{"category":"أسئلة شائعة - أعطال شائعة W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('البانوراما مش بتفتح أو بتفتح حتة وتقف — البانوراما في W245 نظام شرائح بمجرى وموجهات (guides) ومفصلات صغيرة. لما شريحة متطلعش من ناحية واحدة أو السقف يقف في نص الطريق، المشكلة غالباً في موجه أو مفصل مكسور، ومش في الموتور.
الخطوات: 1- جرب حركة الفتح والقفل كاملة مرة، وشوف أنهي شريحة مش بتتحرك أو بتتحرك من ناحية واحدة. 2- اسمع صوت كسر أو طقة وقت الحركة، ده معناه مفصل.
3- متكررش المحاولة بالقوة، الموتور بيلف على الفاضي وممكن يكسر ترس.
4- الحل فك الشريحة أو المجموعة وتغيير المفصل/الموجه، وده شغل متخصص لأن ضبط الشريحة حساس وبيسرب لو مش مظبوط.
5- بعد أي فك وتركيب، جرب تسقي العربية على السقف قبل ما ترجع الفرش. [phrasings: سقف البانوراما عالق | البانوراما بتفتح جزء وتقف | البانوراما مش بتقفل | panorama roof will not open W245 | lamella roof stuck half open] [aliases: بانوراما, سقف, بتفتح, عالق, بتقف, panorama, roof, stuck, guide, hinge]', '{"category":"أسئلة شائعة - أعطال شائعة W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('العربية بتدور ساعات وساعات لأ والبطارية والدنامو سليمين — لو البطارية جديدة والدنامو بيشحن واللمبات مش بترعش، والعربية ساعات بتدور وساعات لأ من غير أي صوت مارش، فالمشتبه الأول المارش نفسه. ده عيب معروف في W245، ولما بيبدأ بيبان متقطع الأول وبعدها بيقف خالص.
الخطوات: 1- اكشف بالجهاز وشوف عدد محاولات الدوارة الفاشلة، الكشف بيقولك المارش.
2- قيس جهد البطارية والعربية واقفة ووقت الدوارة، وضعف الجهد بيفرق.
3- المارش في W245 راكب فوق علبة الفتيس تحت أرضية العربية، وتغييره محتاج تنزيل الموتور والفتيس وفك عمود الدفع، فالشغل مصنعية كبيرة مش مسمارين. اسأل على المصنعية قبل ما توافق، وده أهم من تمن القطعة.
4- لو العربية وقفت في مكان ضيق، جرب تدور وهي باردة ولو دارت يبقى المارش بيسخن.
5- سعر الإصلاح بيتفاوت بالسوق والورشة، فخده كمؤشر من ورشة متخصصة مش كرقم مؤكد. [phrasings: العربية مش بتدور وأنا بره ومفيش صوت مارش | المارش بيفصل ويشتغل | دوارة متقطعة والبطارية جديدة | intermittent no crank W245 | starter motor intermittent failure] [aliases: مارش, دوارة, متقطعة, بطارية, starter, crank, intermittent, solenoid]', '{"category":"أسئلة شائعة - أعطال شائعة W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('لمبة البطارية منورة والكهربا بتضعف — لمبة البطارية الحمرا معناها دايرة الشحن مش شغالة، والعربية ماشية على البطارية بس، فممكن تقف في أي لحظة.
الخطوات: 1- قيس الجهد على أطراف البطارية والعربية دايرة: المفروض يبقى حوالي 13.5-14.5 فولت. لو أقل من كده، الشحن مش شغال.
2- بص على سير الدينامو، لو بيزيق أو مرتخي أو متشقق يبقى السير بيزحلق والدنامو مش بيشحن، وده أرخص سبب.
3- لو السير سليم والجهد واطي، يبقى الشيك على الدنامو نفسه أو الضفيرة.
4- لو العربية لسه بتفضى بعد دنمو وبطارية جداد، يبقى فيه استهلاك أو سلك متعصر في التركيب، مش الدنامو. ده حصل مع ملاك كتير، ومحتاج قياس استهلاك بالجهاز.
5- متسافرش على العربية ولمبة البطارية منورة، ولو نورت أثناء السواقة اقرب على أول ورشة. [phrasings: لمبة البطارية الحمرا منورة | العربية بتفصل الكهربا وهي ماشية | الدنامو مش بيشحن | battery warning light on W245 | alternator not charging] [aliases: بطارية, دنامو, شحن, لمبة, battery, alternator, charging, light]', '{"category":"أسئلة شائعة - أعطال شائعة W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('سير الدينامو بيتقطع كذا مرة وبيزيق — أول حاجة مهمة: موتور W245 (M266 بنزين و OM640 ديزل) بيستخدم جنزير كاتينة، مش سير. السير اللي بيتقطع وبيزيق هو سير الملحقات (الكيلريبينريمن) اللي بيلف الدينامو والتكييف والباور، وتغييره لوحده مش حل لو السبب في البكر.
الخطوات: 1- لو السير اتقطع أكتر من مرة، متغيروش لوحده تاني. السبب في بكرة شداد أو بكرة تحويل قافشة أو بوش الدينامو (بكرة الدينامو اللي بتلف في اتجاه واحد).
2- الصوت اللي بيسبق القطع (صفير مع الدوارة أو مع الأحمال) علامة إن السير بيزحلق.
3- اكشف على شداد السير والبكرات كلها، ولفها بإيدك، أي بكرة تقيلة أو فيها خشونة تتغير.
4- غير طقم الشداد والبكرات مع السير مرة واحدة، بدل ما تغير السير كل شهرين.
5- لو السير اتقطع وأنت ماشي، العربية بتفقد الباور والشحن والتكييف، فوقف على جنب فوراً. [phrasings: سير الموتور بيتقطع باستمرار | السير بيزيق الصبح | سير الكاتينة بيتقطع | accessory belt keeps tearing W245 | belt squeal and repeated failure] [aliases: سير, دينامو, بيزيق, بيتقطع, بكرة, belt, squeal, tensioner, idler, pulley]', '{"category":"أسئلة شائعة - أعطال شائعة W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('مروحة التكييف شغالة على أعلى سرعة بس — لو المروحة مش شغالة غير على أعلى سرعة، أو السرعات الهادية ميتة، فده مقاومة المروحة (blower resistor) اللي بتحكم في السرعات. في W245 المقاومة دي بتقع بسبب مياه، مش بسبب العمر لوحدها:
- تصريف الشاسيه تحت فلتر التكييف بيتسد بورق الشجر، والمياه بتعلى وتعدي على صندوق التكييف وتغرق المروحة والمقاومة.
الخطوات: 1- افتح الكبوت وشيل الغطا اللي على فلتر التكييف ونضف الفتحة والتصريف من ورق الشجر والطين.
2- شيك على حوض البطارية والفيوزات على أثر مياه أو صدأ.
3- لو المقاومة اتغيرت والمياه لسه بتدخل، هتبوظ تاني في أسابيع، فابدأ بالتصريف.
4- لو المروحة نفسها بتزعق أو بتهتز، يبقى البلية اتأثرت كمان والمروحة محتاجة تغيير مع المقاومة. [phrasings: المروحة مش شغالة غير على 5 | سرعات المروحة مش شغالة | هوا التكييف ضعيف والمروحة صوتها عالي | blower only works on highest speed W245 | fan resistor failure] [aliases: مروحة, بلاور, سرعة, تكييف, blower, fan, resistor, speed]', '{"category":"أسئلة شائعة - أعطال شائعة W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('كشف الفتيس طلع P0793 أو P0722 والفتيس بيدخل وضع الطوارئ — الأكواد دي بتيجي من وحدة التحكم في فتيس الـ CVT (722.8) وهي بتقول إن إشارة حساس سرعة مش واصلة:
- P0722: إشارة دوران الخرج من الحساس Y3/9b5 مش موجودة.
- P0793: دايرة حساس سرعة العمود الوسيط بدون إشارة.
- P0794: إشارة حساس عمود الدخل.
الحساسين Y3/9b4 و Y3/9b5 جوه الفتيس وبيتحكموا من البوردة الرئيسية، وعشان كده تغيير الحساس لوحده غالباً مش بيحل المشكلة، والصح إصلاح أو استبدال وحدة التحكم/البوردة.
الاعراض مع الأكواد دي: الفتيس بيدخل وضع الطوارئ، العربية مش بتسحب أو مش بتتحرك، نتشة أو تعليق في النقلات، ولمبة الفتيس بتنور.
الخطوات: 1- اكشف بالجهاز واقرأ الأكواد كلها، الكود لوحده مش تشخيص. 2- شيك مستوى زيت الفتيس وحالته، ومتى اتغير آخر مرة. 3- لو الأكواد دي موجودة، الحل في ورشة متخصصة في 722.8، مش تصليح في البيت.
4- متسافرش بالعربية وهي داخلة وضع الطوارئ. [phrasings: كود P0722 في الفتيس | كود P0793 حساس سرعة الفتيس | الفتيس بيفصل والعربية مش بتسحب | P0722 P0793 P0794 CVT W245 | transmission speed sensor fault limp mode] [aliases: P0793, P0722, P0794, P0896, P0720, فتيس, حساس, طوارئ, CVT, transmission, limp]', '{"category":"أسئلة شائعة - أعطال شائعة W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"HIGH","code":null}'),
('رسالة إن نور ورا مش شغال وهو بيشتغل لما أحرك الفيشة — لو رسالة النور الخلفي بتظهر في الطابلوه واللمبة بترجع تشتغل لما تحرك الفيشة عند الفانوس، فالمشكلة في التلامس الكهربائي مش في اللمبة. اللمبة وحاملها بيبانوا سليمين، والفانوس نفسه مش مرشوش، لكن الفيشة بتفقد التلامس مع الاهتزاز أو مع رطوبة أو بعد خبطة بسيطة في الرفرف.
الخطوات: 1- فك الفانوس وشوف الفيشة وحامل اللمبة، نضفهم بسبراي تلامس وشوف الأطراف مرتخية ولا لأ.
2- لو التلامس رجع يقطع بعد يومين، الفيشة أو حامل اللمبة بيتغير، مش اللمبة.
3- شيك على أرضي الفانوس، الأرضي الوحش بيعمل نفس الأعراض.
4- لو مع النور في مشاكل تانية في الكهربا (إشارات بتنور لوحدها، كلاكس، تكييف بيفصل)، شوف لو فيه مياه في الشنطة أو في الفتحات الخلفية، لأن المياه في الشنطة بتوصل لوحدات وضفاير خلفية. [phrasings: الفانوس الخلفي بينور ويطفي | رسالة لمبة خلفية في الطابلوه | نور ورا مش ثابت | rear light intermittent W245 | tail light warning message] [aliases: فانوس, خلفي, نور, فيشة, رسالة, tail, light, rear, connector]', '{"category":"أسئلة شائعة - أعطال شائعة W245","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('زيت الموتور المناسب لـ W245 مواصفته إيه؟ — كتالوج W245 بيحدد مواصفة الزيت حسب الموتور (رقم مواصفة مرسيدس المدون على العلبة):
- البنزين (B150 · B170 · B200 · B200 Turbo): 229.3 أو 229.31، وكذلك 229.5 أو 229.51.
- الديزل بفلتر جزيئات (DPF): 228.51 أو 229.31 أو 229.51. الزيت اللي مش Low SAPS بيسد الفلتر.
- الديزل بدون فلتر جزيئات: 228.3 أو 228.5 أو 228.51، وكذلك 229.3 أو 229.31 أو 229.5 أو 229.51.
قاعدة عملية: للبنزين استخدم 229.5 (أعلى مستوى)، وللديزل بفلتر استخدم 229.51. والزيت الغلط في الديزل بيفتح مشكلة فلتر الجزيئات، مش مشكلة أداء بس. [phrasings: مواصفة زيت الموتور W245 | زيت 229.5 ولا 229.51 | أحط زيت إيه في B200 | engine oil specification W245 | MB 229.5 or 229.51] [aliases: زيت, موتور, مواصفة, 229.5, 229.51, 229.31, oil, specification]', '{"category":"أسئلة شائعة - شراء مستعمل","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"LOW","code":null}'),
('ناوي أشتري W245 مستعملة، أفحص إيه في البودي والفرش؟ — الفحص بيبدأ من الحاجات اللي بتتكلف كتير لو مش موجودة:
1- البانوراما: شوف بقع مياه أو خطوط على فرش السقف، وجرب تفتح وتقفل السقف كامل، واسأل عن تسريب. سقف البانوراما اللي بيسرب مشكلة متكررة.
2- المياه: شوف بيت الاستبن والموكيت تحت الكراسي، وحس على اللباد من تحت. المياه في W245 بتوصل لوحدات كهربا تحت الكراسي.
3- البارومة: داير الرفارف، أسفل الأبواب، قوايم الأبواب الخلفية، وأسفل العربية. بص على القنطرة الخلفية والمقصات، بارومة القنطرة مشكلة معروفة في الموديل ده ومكلفة.
4- الجلد: جلدة الأبواب والإزاز، وهل فيه صوت هوا أو مياه.
5- الإكسسوار: المساحات، المرايا، زرار الزجاج، السنتر، الكلاكس، وفتحة التانك.
6- الفرش: الرفة في الطابلوه، الكنبة بتتني ولا لأ، وأحزمة الأمان بترجع ولا لأ.
اسأل البايع عن أي رشة أو إصلاح في البودي، وخد معاك كشاف ومغناطيس صغير، وافحص العربية في النهار. [phrasings: افحص ايه قبل ما اشتري عربية مستعملة | علامات على العربية المستعملة W245 | أشتري B-Class مستعملة أعرف منها إيه | used W245 pre purchase body checks | what to inspect before buying a B-Class] [aliases: مستعملة, مستعمله, شراء, افحص, بودي, بارومة, used, buy, inspect, body]', '{"category":"أسئلة شائعة - شراء مستعمل","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('أفحص إيه في الموتور والفتيس قبل ما أشتري W245؟ — الفحص الميكانيكي أهم من الشكل، وترتيبه:
1- الدوارة: دور العربية وهي باردة تماماً. دوارة بطيئة أو صوت مارش متقطع علامة.
2- الفتيس: جرب الطلعة الهادية والقوية، وشوف نتشة أو رجة أو ارتفاع لفة من غير تسارع. الفتيس الـ CVT أغلى عيب في W245، واسأل عن زيت الفتيس وفواتيره.
3- الأكواد: اكشف بالجهاز قبل الشراء، وخصوصاً أكواد الفتيس والمحرك. الكشف أرخص من أي مفاجأة.
4- السير والبكرات: بص على سير الملحقات، واسمع صفير مع الدوارة أو مع الأحمال.
5- التكييف: شغله على أبرد درجة، وجرب كل سرعات المروحة، وجرب التدفئة كمان.
6- العفشة: مطبات صغيرة بسرعة هادية، صوت خبط أو طقطقة، وحدف في الفرملة.
7- الفرامل والدركسيون: بوش، صفارة، رجة.
8- الكهربا: قيس جهد البطارية والعربية دايرة (13.5-14.5 فولت)، وجرب كل اللمبات والزجاج والسنتر.
9- لو العربية بنزين، اسأل عن أي كود أو شكوى متعلقة ببلف مجرى الهوا في مدخل السحب (زي P2004)، وشيك على خراطيم الهوا.
10- لو فيها ECO start/stop، جرب إن الموتور بيفصل ويرجع في الزحمة، واسأل عن البطارية الإضافية لو موجودة.
11- مشوار طويل شوية على سرعة ثابتة، لأن عيوب الفتيس والكهربا بتبان بعد التسخين. [phrasings: اختبار قيادة عربية مستعملة W245 | أعرف إزاي إن الفتيس الـ CVT تعبان | فحص الموتور قبل الشراء W245 | used W245 mechanical inspection test drive | CVT judder check before buying] [aliases: فحص, موتور, فتيس, تجربة, قيادة, مستعملة, inspection, test drive, CVT]', '{"category":"أسئلة شائعة - شراء مستعمل","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}'),
('إيه الورق وسجل الصيانة اللي أسأل عليه في W245 مستعملة؟ — الورق بيقولك العربية اتخدمت ولا لأ، وده بيفرق أكتر من الكيلومترات:
1- سجل الخدمة (ASSYST PLUS) وفواتير الخدمة، والأهم فواتير الزيت والفلتر.
2- فاتورة زيت الفتيس الـ CVT، لأن زيت الفتيس المهمل هو اللي بيكسر الفتيس.
3- فواتير أي شغل في العفشة أو القنطرة أو الكهربا، والشغل اللي متكرر بيقولك فيه مشكلة مستمرة.
4- مواصفة الزيت المستخدمة، لأن الديزل بفلتر جزيئات لازم زيت 229.51 أو ما يعادله، والزيت الغلط بيسد الفلتر.
5- عدد المفاتيح، ومفتاح احتياطي موجود ولا لأ، لأن المفتاح الجديد مكلف.
6- شهادة الفحص الفني وتاريخ آخر فحص، وسجل الحوادث لو متاح.
7- لو مفيش سجل خالص، اعتبر العربية بلا تاريخ واعمل حسابك في السعر، وافحصها أكتر.
سؤال بسيط بيكشف كتير: اسأل صاحب العربية عن آخر مرة غير زيت الفتيس ومتى، وشوف رد الفعل. [phrasings: سجل صيانة العربية المستعملة | أشوف فواتير إيه قبل الشراء | العربية المستعملة مفيهاش سجل صيانة | used W245 service history checklist | what paperwork to ask for] [aliases: سجل, صيانة, فواتير, ورق, مستعملة, service, history, invoices, records]', '{"category":"أسئلة شائعة - شراء مستعمل","make":"mercedes-benz","model_scope":"W245","type":"knowledge","severity":"MEDIUM","code":null}');

-- >>> end knowledge-base supplement <<<
