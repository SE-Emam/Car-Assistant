/* ============================================================
   Car Assistance — demo logic
   Uses the same-origin serverless API when served over HTTP;
   falls back to bundled seed silently when opened as a file.
   ============================================================ */

const API_BASE = ((window.API_BASE || localStorage.getItem('api_base') || (location.protocol.startsWith('http') ? location.origin : '')) + '').replace(/\/+$/, '');

async function apiSearch(q, severity) {
  if (!API_BASE) return null;
  try {
    const u = new URL(API_BASE + '/api/codes');
    if (q) u.searchParams.set('q', q);
    if (severity && severity !== 'ALL') u.searchParams.set('severity', severity);
    const r = await fetch(u);
    if (!r.ok) return null;
    const data = await r.json();
    return Array.isArray(data.items) ? data.items : null;
  } catch { return null; }   /* offline → bundled seed */
}

/* ---------- shared helpers ---------- */
function getParam(key) {
  return new URLSearchParams(window.location.search).get(key) || '';
}

function byCode(code) {
  return FAULT_CODES.find(c => c.code.toUpperCase() === code.toUpperCase()) || null;
}

function haversine(lat1, lng1, lat2, lng2) {
  const R = 6371, dLat = (lat2 - lat1) * Math.PI / 180, dLng = (lng2 - lng1) * Math.PI / 180;
  const a = Math.sin(dLat / 2) ** 2 +
    Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) * Math.sin(dLng / 2) ** 2;
  return R * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
}

/* A search term matches the code, or the name/system in either language,
   so the same query works whichever language the interface is in. */
function matchesTerm(c, term) {
  const hay = [c.code, c.name, c.system, codeName(c), codeSystem(c)].join(' ').toLowerCase();
  return hay.includes(term);
}

function esc(s) {
  return s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
}

/* ---------- shared row template ---------- */
function codeRow(c) {
  return `
    <a class="row" href="code.html?code=${c.code}">
      <div class="r-body">
        <div class="r-title ltr" dir="ltr">${c.code}</div>
        <div class="r-sub">${esc(codeName(c))}</div>
      </div>
      <span class="sev sev-${c.severity === 'HIGH' ? 'high' : c.severity === 'MEDIUM' ? 'med' : 'low'}"><span class="dot"></span>${sevLabel(c.severity)}</span>
      <svg class="chev" viewBox="0 0 24 24" fill="none" stroke-width="1.5"><path d="M9 6l6 6-6 6"/></svg>
    </a>`;
}

/* ---------- index.html: quick search under the hero ---------- */
function initHomeSearch() {
  const q = document.getElementById('home-search');
  if (!q) return;
  const res = document.getElementById('home-results');
  const hint = document.getElementById('home-hint');

  function render() {
    const term = q.value.trim().toLowerCase();
    if (!term) {
      res.classList.add('hidden');
      res.innerHTML = '';
      if (hint) hint.classList.remove('hidden');
      return;
    }
    if (hint) hint.classList.add('hidden');
    const items = FAULT_CODES.filter(c => matchesTerm(c, term)).slice(0, 6);
    res.classList.remove('hidden');
    res.innerHTML = items.map(codeRow).join('') ||
      `<div class="row" style="pointer-events:none"><div class="r-body"><div class="r-sub">${t('codes.empty', { term: esc(term) })}</div></div></div>`;

    /* live API overrides the local mirror when configured */
    apiSearch(term).then(apiItems => {
      if (apiItems && q.value.trim().toLowerCase() === term) {
        res.innerHTML = apiItems.map(codeRow).join('') ||
          `<div class="row" style="pointer-events:none"><div class="r-body"><div class="r-sub">${t('codes.empty', { term: esc(term) })}</div></div></div>`;
      }
    });
  }

  q.addEventListener('input', render);

  /* the first entry row scrolls to the search and focuses it */
  const entry = document.getElementById('entry-search');
  if (entry) entry.addEventListener('click', () => {
    setTimeout(() => q.focus(), 60);
  });
}

/* ---------- codes.html: list + search + filter ---------- */
function initCodes() {
  const list = document.getElementById('code-list');
  if (!list) return;
  const q = document.getElementById('code-search');
  const filters = document.querySelectorAll('.chip-btn[data-sev]');
  const filtersSec = document.getElementById('code-filters');
  const listSec = document.getElementById('code-list-section');
  const hint = document.getElementById('code-hint');
  let sev = 'ALL';

  function render() {
    const term = (q.value || '').trim().toLowerCase();

    /* idle state: search only — nothing else visible */
    if (!term) {
      listSec.classList.add('hidden');
      filtersSec.classList.add('hidden');
      if (hint) hint.classList.remove('hidden');
      list.innerHTML = '';
      return;
    }

    listSec.classList.remove('hidden');
    filtersSec.classList.remove('hidden');
    if (hint) hint.classList.add('hidden');

    const items = FAULT_CODES.filter(c => {
      if (sev !== 'ALL' && c.severity !== sev) return false;
      return matchesTerm(c, term);
    });
    list.innerHTML = items.map(codeRow).join('') ||
      `<div class="block mut small">${t('codes.empty', { term: esc(term) })}</div>`;

    /* live API overrides the local mirror when configured */
    apiSearch(term, sev).then(apiItems => {
      if (apiItems && q.value.trim().toLowerCase() === term) {
        list.innerHTML = apiItems.map(codeRow).join('') ||
          `<div class="block mut small">${t('codes.empty', { term: esc(term) })}</div>`;
      }
    });
  }

  if (q) q.addEventListener('input', render);
  filters.forEach(btn => btn.addEventListener('click', () => {
    sev = btn.dataset.sev;
    filters.forEach(b => b.classList.toggle('is-on', b === btn));
    render();
  }));
  render();
}

/* ---------- code.html: detail page ---------- */
function initCodeDetail() {
  const root = document.getElementById('code-detail');
  if (!root) return;
  const c = byCode(getParam('code'));
  if (!c) {
    root.innerHTML = `<div class="block"><div class="micro">${t('code.notfound.label')}</div>
      <p class="mt8">${t('code.notfound.body')}</p></div>`;
    return;
  }

  document.getElementById('code-title').textContent = c.code;
  const crit = c.severity === 'HIGH';

  const sevBadge = `<span class="sev ${c.severity === 'HIGH' ? 'sev-high' : c.severity === 'MEDIUM' ? 'sev-med' : 'sev-low'}"><span class="dot"></span>${sevLabel(c.severity)}</span>`;
  const banner = c.severity === 'HIGH' ? t('code.banner.high')
    : c.severity === 'MEDIUM' ? t('code.banner.medium') : t('code.banner.low');
  const body = codeDetail(c);

  root.innerHTML = `
    <div class="band code-hero">
      <div class="micro ice">${t('code.hero.label')} · <span dir="auto">${esc(codeSystem(c))}</span></div>
      <div class="numeral ltr" dir="ltr">${c.code}</div>
      <div class="name">${esc(codeName(c))}</div>
    </div>
    <div class="sev-banner ${crit ? 'crit' : ''}">
      <span class="dot" style="background:${crit ? 'var(--danger)' : c.severity === 'MEDIUM' ? 'var(--ink)' : 'var(--mut)'}"></span>
      <p>${banner}</p>
    </div>
    <div class="block"><div class="micro">${t('code.symptoms')}</div>
      ${body.symptoms.map(s => `<p class="small"><span class="bul" aria-hidden="true">·</span><span dir="auto">${esc(s)}</span></p>`).join('')}
    </div>
    <div class="block"><div class="micro">${t('code.causes')}</div>
      ${body.causes.map(x => `<p class="small"><span class="bul" aria-hidden="true">·</span><span dir="auto">${esc(x)}</span></p>`).join('')}
    </div>
    <div class="block"><div class="micro">${sevBadge} · ${t('code.steps')}</div>
      <ol class="steps">${body.steps.map(s => `<li><span dir="auto">${esc(s)}</span></li>`).join('')}</ol>
      <div class="source"><span dir="auto">${esc(body.source)}</span> ${t('code.source.note')}</div>
    </div>
    ${crit ? `
    <div class="sheet-danger">
      <div class="sd-head"><svg viewBox="0 0 24 24"><path d="M12 3L2 21h20L12 3z"/><path d="M12 10v5"/><circle cx="12" cy="18" r="0.5" fill="#fff"/></svg>${t('code.danger.head')}</div>
      <div class="sd-body">
        <p>${t('code.danger.body', { name: esc(codeName(c)), model: esc(vehicleModel()) })}</p>
        <div class="btn-stack">
          <a class="btn btn-danger" href="tel:${MAYDAY.callNumber}"><svg viewBox="0 0 24 24"><path d="M5 4h4l2 5-3 2a13 13 0 005 5l2-3 5 2v4a2 2 0 01-2 2A17 17 0 013 6a2 2 0 012-2z"/></svg>${t('code.call')}</a>
          <a class="btn btn-ghost" href="https://wa.me/${MAYDAY.waNumber.replace('+','')}" target="_blank" rel="noopener"><svg viewBox="0 0 24 24"><path d="M4 4h16v13H8l-4 4V4z"/></svg>${t('code.whatsapp')}</a>
        </div>
      </div>
    </div>` : ''}
    <div class="section btn-stack px16">
      <a class="btn btn-ghost" href="locator.html?code=${c.code}">${t('code.workshop')}</a>
      <a class="btn btn-primary" href="codes.html">${t('code.back')}</a>
    </div>`;
}

/* ---------- chat.html: scripted flow ---------- */
function initChat() {
  const scroll = document.getElementById('chat-scroll');
  if (!scroll) return;

  function bubble(cls, html, cite) {
    const d = document.createElement('div');
    d.className = 'bubble ' + cls;
    d.innerHTML = html + (cite ? `<span class="cite">${esc(cite)}</span>` : '');
    scroll.appendChild(d);
    scroll.scrollTop = scroll.scrollHeight;
  }

  /* The entries the search returned, shown as they are stored when the model is
     unavailable — the fallback reply displays knowledge, it does not invent it. */
  function sources(list, withLead) {
    const d = document.createElement('div');
    d.className = 'bubble bot src';
    d.innerHTML = (withLead ? `<p class="src-lead">${esc(t('chat.sources.lead'))}</p>` : '') +
      `<div class="src-label">${esc(t('chat.sources'))}</div>` +
      list.map(e => `
        <div class="src-item">
          ${e.code ? `<b>${esc(e.code)}</b>${e.severity ? ` · ${esc(sevLabel(e.severity))}` : ''}` : ''}
          <p>${esc(e.text)}</p>
        </div>`).join('');
    scroll.appendChild(d);
    scroll.scrollTop = scroll.scrollHeight;
  }

  bubble('bot', esc(chatText('greeting')));

  const typing = document.createElement('div');
  typing.className = 'typing';
  typing.innerHTML = '<span></span><span></span><span></span>';
  scroll.appendChild(typing);

  let busy = false;
  const history = [];

  function answer(text, ruleIndex) {
    if (busy) return;
    busy = true;
    bubble('user', esc(text));
    const quick = document.getElementById('chat-quick');
    if (quick) quick.classList.add('hidden');
    scroll.appendChild(typing);
    const render = (reply, cite, code, dangerous, excerpts, matched) => {
      scroll.removeChild(typing);
      const refusalOnly = matched === false && !!(excerpts && excerpts.length);
      if (!refusalOnly) bubble('bot', esc(reply).replace(/\*\*(.+?)\*\*/g, '<b>$1</b>').replace(/\n/g, '<br>'), cite);
      if (dangerous) {
        bubble('bot crit', t('chat.danger'));
      }
      if (excerpts && excerpts.length) sources(excerpts, refusalOnly);
      window.CHAT_CODE = code || '';
      showChips(code ? ['diagnosis', 'workshop', 'emergency'] : ['again']);
      busy = false;
    };
    fetch(API_BASE + '/api/chat', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ message: text, history: history.slice(-10) })
    })
      .then(r => { if (!r.ok) throw new Error('chat_api_' + r.status); return r.json(); })
      .then(d => {
        history.push({ role: 'user', content: text }, { role: 'assistant', content: d.reply });
        render(d.reply, d.cite, d.code, d.dangerous, d.excerpts, d.matched);
      })
      .catch(() => {
        /* offline fallback: documented scripted flow bundled with the demo */
        const idx = ruleIndex !== undefined && ruleIndex !== -1 ? ruleIndex : chatRule(text);
        if (idx !== -1) {
          const r = chatReply(idx);
          const c = r.code ? byCode(r.code) : null;
          render(r.reply, r.cite, r.code, c && c.severity === 'HIGH');
        } else {
          render(chatText('fallback'), null, null, false);
        }
      });
  }

  function showChips(list) {
    const bar = document.getElementById('chat-chips');
    const hrefs = {
      diagnosis: () => 'code.html?code=' + window.CHAT_CODE,
      workshop: () => 'locator.html',
      emergency: () => 'mayday.html'
    };
    bar.innerHTML = list.map(key => {
      if (key === 'again') return `<button class="chip-btn" onclick="resetChat()">${t('chat.action.again')}</button>`;
      return `<button class="chip-btn" onclick="location.href='${hrefs[key]()}'">${t('chat.action.' + key)}</button>`;
    }).join('');
    bar.classList.remove('hidden');
  }

  window.CHAT_CODE = '';

  window.resetChat = function () {
    document.getElementById('chat-chips').classList.add('hidden');
    bubble('bot', esc(chatText('greeting')));
  };

  document.getElementById('chat-ask').addEventListener('click', () => {
    const inp = document.getElementById('chat-input');
    const v = inp.value.trim();
    if (!v) return;
    inp.value = '';
    const idx = chatRule(v);
    const rule = CHAT_SCRIPT.rules[idx];
    window.CHAT_CODE = rule && rule.code ? rule.code : '';
    answer(v, idx);
  });
  document.getElementById('chat-input').addEventListener('keydown', e => {
    if (e.key === 'Enter') document.getElementById('chat-ask').click();
  });

  document.querySelectorAll('.chip-btn[data-q]').forEach(b =>
    b.addEventListener('click', () => {
      const idx = chatRule(b.dataset.q);
      const rule = CHAT_SCRIPT.rules[idx];
      window.CHAT_CODE = rule && rule.code ? rule.code : '';
      answer(b.textContent.trim(), idx);
    }));

  /* a card on the faults page can arrive with the symptom already written */
  const opening = getParam('q');
  if (opening) {
    const idx = chatRule(opening);
    const rule = CHAT_SCRIPT.rules[idx];
    window.CHAT_CODE = rule && rule.code ? rule.code : '';
    answer(opening, idx);
  }

  /* ----- image attachment (mock VLM pipeline) ----- */
  const fileInput = document.getElementById('chat-file');
  document.getElementById('chat-attach').addEventListener('click', () => fileInput.click());
  fileInput.addEventListener('change', () => {
    const f = fileInput.files[0];
    if (!f) return;
    const url = URL.createObjectURL(f);

    /* user bubble with the attachment */
    const att = document.createElement('div');
    att.className = 'bubble user';
    att.innerHTML = `<img src="${url}" alt="${t('chat.attach.alt')}"><div class="att-name">${esc(t('chat.attach.name', { file: f.name }))}</div>`;
    scroll.appendChild(att);
    const quick = document.getElementById('chat-quick');
    if (quick) quick.classList.add('hidden');
    scroll.appendChild(typing);
    scroll.scrollTop = scroll.scrollHeight;

    setTimeout(() => {
      scroll.removeChild(typing);
      bubble('bot', t('chat.demo.first'));
      bubble('bot',
        t('chat.demo.second', { name: esc(codeName(byCode('P0300'))), sev: sevLabel('HIGH') }),
        t('chat.demo.cite'));
      bubble('bot crit', t('chat.danger'));
      window.CHAT_CODE = 'P0300';
      showChips(['diagnosis', 'workshop', 'emergency']);
      fileInput.value = '';
    }, 1400);
  });
}

/* ---------- photo.html: mock VLM ---------- */
function initPhoto() {
  const drop = document.getElementById('drop');
  if (!drop) return;
  const linked = document.getElementById('photo-code-name');
  if (linked) linked.textContent = codeName(byCode('P0300'));
  const step2 = document.getElementById('photo-step2');
  const analysis = document.getElementById('photo-analysis');
  const results = document.getElementById('photo-results');

  function detect() {
    drop.classList.add('has-photo');
    drop.innerHTML = `<div class="mock"><svg viewBox="0 0 24 24" fill="none" stroke-width="1.5" stroke-linecap="round"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 3" stroke="#C53030"/></svg></div>`;
    analysis.classList.remove('hidden');
    setTimeout(() => {
      analysis.classList.add('hidden');
      step2.classList.remove('hidden');
      results.classList.remove('hidden');
    }, 1400);
  }

  drop.addEventListener('click', () => detect());
  document.getElementById('retake').addEventListener('click', () => detect());
}

/* ---------- locator.html: haversine sorting ---------- */
function initLocator() {
  const list = document.getElementById('ws-list');
  if (!list) return;
  document.getElementById('me-label').textContent = t('locator.position');
  const code = getParam('code');

  const sorted = WORKSHOPS
    .map(w => ({ ...w, km: haversine(ME.lat, ME.lng, w.lat, w.lng) }))
    .sort((a, b) => a.km - b.km);

  list.innerHTML = sorted.map(w => {
    const tx = workshopText(w);
    return `
    <a class="row" href="https://wa.me/${w.wa.replace('+','')}" target="_blank" rel="noopener">
      <div class="chip"><svg viewBox="0 0 24 24"><path d="M14.7 6.3a4.2 4.2 0 01-5.8 5.4L4.6 16a1.9 1.9 0 002.7 2.7l4.3-4.3a4.2 4.2 0 015.4-5.8l-2.3 2.3 1.6 1.6 2.3-2.3a4.2 4.2 0 01-3.9-3.9z"/></svg></div>
      <div class="r-body">
        <div class="r-title">${esc(tx.name)}</div>
        <div class="r-sub">${esc(tx.area)} · ★ ${w.rating} · ${esc(tx.specialty)}</div>
      </div>
      <span class="dist ltr" dir="ltr">${t('locator.km', { km: w.km.toFixed(1) })}</span>
    </a>`;
  }).join('');

  if (code) document.getElementById('ws-note').textContent = t('locator.note', { code });
}

/* ---------- index.html: dynamic bits ---------- */
function initHome() {
  const grid = document.getElementById('engine-facts');
  if (!grid) return;
  const facts = [
    [t('index.fact.model'), t('index.fact.model.value')],
    [t('index.fact.production'), VEHICLE.years],
    [t('index.fact.engines'), t('index.fact.engines.value', { n: VEHICLE.engines.length })],
    [t('index.fact.platform'), t('index.fact.platform.value')]
  ];
  grid.innerHTML = facts.map(([k, v]) => `<div><div class="micro ice">${k}</div><b dir="auto">${esc(v)}</b></div>`).join('');
}

/* ---------- faults.html: the most common faults, read from the knowledge base ---------- */
const FAULT_GROUPS = ['engine', 'transmission', 'suspension', 'electrical', 'body', 'comfort'];

function faultLabel(f) {
  return currentLang() === 'ar'
    ? (f.title_ar || f.title_en || '')
    : (f.title_en || f.title_ar || '');
}

function faultSymptom(f) {
  return currentLang() === 'ar'
    ? (f.symptom_ar || f.symptom_en || '')
    : (f.symptom_en || f.symptom_ar || '');
}

/* Where a card leads: the documented code when the entry carries one,
   otherwise the assistant with the symptom already written in. */
function faultHref(f) {
  if (f.code) return 'code.html?code=' + encodeURIComponent(f.code);
  const text = currentLang() === 'ar'
    ? (f.q || f.symptom_ar || f.title_ar || '')
    : (f.title_en || f.symptom_en || '');
  return 'chat.html?q=' + encodeURIComponent(text);
}

function faultRow(f) {
  const sev = f.severity === 'HIGH' ? 'high' : f.severity === 'MEDIUM' ? 'med' : 'low';
  return `
    <a class="row" href="${faultHref(f)}">
      <div class="r-body">
        <div class="r-title">${esc(faultLabel(f))}</div>
        <div class="r-sub">${esc(faultSymptom(f))}</div>
      </div>
      <span class="sev sev-${sev}"><span class="dot"></span>${sevLabel(f.severity)}</span>
      <svg class="chev" viewBox="0 0 24 24" fill="none" stroke-width="1.5"><path d="M9 6l6 6-6 6"/></svg>
    </a>`;
}

/* Arabic counts take a plural from three to ten and a singular above that. */
function faultCount(n) {
  if (n === 1) return t('faults.count.one');
  if (currentLang() === 'ar' && n >= 3 && n <= 10) return t('faults.count.few', { n });
  return t('faults.count', { n });
}

function initFaults() {
  const host = document.getElementById('fault-sections');
  if (!host) return;
  const items = (window.KNOWLEDGE_FAULTS || []).filter(f => f && f.common !== false);
  const chips = document.getElementById('fault-groups');
  const count = document.getElementById('fault-count');
  let active = 'ALL';

  const groups = FAULT_GROUPS.filter(g => items.some(f => f.group === g));

  function paintChips() {
    chips.innerHTML = ['ALL'].concat(groups).map(g =>
      `<button class="chip-btn${g === active ? ' is-on' : ''}" data-group="${g}">${g === 'ALL' ? t('faults.filter.all') : t('faults.group.' + g)}</button>`
    ).join('');
    chips.querySelectorAll('.chip-btn').forEach(b => b.addEventListener('click', () => {
      active = b.dataset.group;
      paintChips();
      render();
    }));
  }

  function render() {
    const shown = items.filter(f => active === 'ALL' || f.group === active);
    if (!shown.length) {
      host.innerHTML = `<div class="section"><div class="block small mut">${t('faults.empty')}</div></div>`;
      if (count) count.textContent = '';
      return;
    }
    host.innerHTML = groups
      .filter(g => active === 'ALL' || g === active)
      .map(g => {
        const rows = shown.filter(f => f.group === g);
        if (!rows.length) return '';
        return `<section class="section">
      <span class="micro">${t('faults.group.' + g)}</span>
      <div class="rows">${rows.map(faultRow).join('')}</div>
    </section>`;
      }).join('');
    if (count) count.textContent = faultCount(shown.length);
  }

  paintChips();
  render();
}

/* ---------- boot ---------- */
document.addEventListener('DOMContentLoaded', () => {
  initHome(); initHomeSearch(); initCodes(); initCodeDetail(); initChat(); initPhoto(); initLocator(); initFaults();
});
