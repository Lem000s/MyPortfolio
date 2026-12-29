#!/usr/bin/env bash
set -e

if [ -f "_config.yml" ]; then
  DIR="."
elif [ -d "lemostrash.github.io" ]; then
  DIR="lemostrash.github.io"
else
  echo "Erro: rode este script dentro ou ao lado da pasta lemostrash.github.io"
  exit 1
fi

echo "Instalando maleta interativa em: $DIR"
mkdir -p "$DIR/_data"

# 1. _data/inventory.yml (itens da maleta - edite aqui quando quiser)
cat << 'EOF' > "$DIR/_data/inventory.yml"
- id: "01"
  name: "Pentest & Recon"
  short: "OFFSEC"
  cols: 2
  rows: 2
  icon: "laptop"
  badge: "E"
  tags: "Kali · Nmap · Burp · HTB · DCPT"
  desc: "Enumeração de serviços, exploração web/rede, escalação de privilégios e laboratórios práticos no Hack The Box."
  link: "#posts"

- id: "02"
  name: "Redes & Firewalls"
  short: "NET"
  cols: 2
  rows: 1
  icon: "router"
  tags: "FortiGate · Cisco · VLANs · Wireshark"
  desc: "Administração de firewalls corporativos, switches gerenciáveis, segmentação de VLANs e análise de tráfego."
  link: "#about"

- id: "03"
  name: "Active Directory"
  short: "AD / WIN"
  cols: 2
  rows: 1
  icon: "shield"
  tags: "Windows Server · GPO · AD Security"
  desc: "Gestão de ambientes Windows Server, políticas de grupo e estudo de vetores de ataque e defesa em Active Directory."
  link: "#about"

- id: "04"
  name: "Linux & Homelab"
  short: "LAB"
  cols: 2
  rows: 1
  icon: "server"
  tags: "Ubuntu · Debian · Proxmox · Docker"
  desc: "Ambiente isolado em servidor próprio com containers e máquinas virtuais para testes de infra e simulações de ataque."
  link: "#projects"

- id: "05"
  name: "Bash"
  short: "SH"
  cols: 1
  rows: 1
  icon: "terminal"
  tags: "Bash · Linux CLI"
  desc: "Scripts em shell para automação de tarefas, coleta de dados e diagnósticos rápidos em servidores Linux."
  link: "#projects"

- id: "06"
  name: "Python"
  short: "PY"
  cols: 1
  rows: 1
  icon: "code"
  tags: "Python · Scripting"
  desc: "Desenvolvimento de pequenos utilitários e scripts de apoio para enumeração e automação de rotinas."
  link: "#projects"

- id: "07"
  name: "Monitoramento"
  short: "OBS"
  cols: 2
  rows: 1
  icon: "activity"
  tags: "Zabbix · Grafana · Logs"
  desc: "Observabilidade de infraestrutura, alertas de disponibilidade e criação de dashboards técnicos."
  link: "#about"

- id: "08"
  name: "PowerShell"
  short: "PS1"
  cols: 1
  rows: 1
  icon: "bolt"
  tags: "PowerShell · Windows"
  desc: "Automação administrativa, auditoria básica e rotinas operacionais em ambientes Windows."
  link: "#projects"

- id: "09"
  name: "Write-ups & Relatórios"
  short: "DOCS"
  cols: 3
  rows: 1
  icon: "book"
  tags: "Markdown · Metodologia · Mitigação"
  desc: "Documentação estruturada de máquinas e laboratórios resolvidos, do reconhecimento à recomendação de correção."
  link: "#posts"
EOF

# 2. index.html (substitui o terminal pela maleta CSS Grid)
cat << 'EOF' > "$DIR/index.html"
---
layout: default
---
<section class="hero">
  <div class="hero__left">
    <div class="prompt">
      <span class="accent">{{ site.author.handle }}</span> ~ $ whoami<span class="cursor"></span>
    </div>
    <h1 class="hero__title">{{ site.author.name }}</h1>
    <p class="hero__desc">
      Profissional de <strong>Infraestrutura e Redes</strong> em transição para <strong>Cibersegurança (Pentest)</strong>.
      Aqui documento laboratórios, scripts de automação e write-ups técnicos.
    </p>
    <div class="hero__actions">
      <a class="btn btn--primary" href="#projects">ls projects/</a>
      <a class="btn btn--secondary" href="#posts">cat writeups.txt</a>
    </div>
  </div>

  <div class="hero__right">
    <div class="attache">
      <div class="attache__bar">
        <span class="attache__title">ATTACHE CASE // LOADOUT</span>
        <span class="attache__cap">6x3 [18/18]</span>
      </div>

      <div class="attache__grid" id="attacheGrid">
        {% for item in site.data.inventory %}
        <button
          type="button"
          class="case-item{% if forloop.first %} active{% endif %}"
          style="--cols: {{ item.cols }}; --rows: {{ item.rows }};"
          data-id="{{ item.id }}"
          data-name="{{ item.name }}"
          data-size="{{ item.cols }}x{{ item.rows }}"
          data-tags="{{ item.tags }}"
          data-desc="{{ item.desc }}"
          data-link="{{ item.link }}"
        >
          {% if item.badge %}<span class="case-item__badge">{{ item.badge }}</span>{% endif %}
          <span class="case-item__icon">
            {% case item.icon %}
            {% when 'laptop' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><rect x="3" y="4" width="18" height="12" rx="1"/><path d="M2 20h20M8 10l2 2-2 2m4 0h3"/></svg>
            {% when 'router' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><rect x="3" y="13" width="18" height="7" rx="1"/><path d="M7 16.5h.01M11 16.5h.01M6 13V6m12 7V6M9 4a4 4 0 0 0-6 0m18 0a4 4 0 0 0-6 0"/></svg>
            {% when 'shield' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M12 3l8 4v5c0 5-3.5 8.5-8 9-4.5-.5-8-4-8-9V7l8-4z"/><path d="M9.5 12l2 2 3.5-4"/></svg>
            {% when 'server' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><rect x="3" y="4" width="18" height="6" rx="1"/><rect x="3" y="14" width="18" height="6" rx="1"/><path d="M7 7h.01M7 17h.01"/></svg>
            {% when 'terminal' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M4 17l6-6-6-6m8 14h8"/></svg>
            {% when 'code' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M8 7l-5 5 5 5m8-10l5 5-5 5M14 4l-4 16"/></svg>
            {% when 'activity' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M3 12h4l3-7 4 14 3-7h4"/></svg>
            {% when 'bolt' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M13 2L4 14h7l-1 8 9-12h-7l1-8z"/></svg>
            {% when 'book' %}
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M4 5a2 2 0 0 1 2-2h13v18H6a2 2 0 0 1-2-2V5z"/><path d="M8 7h7M8 11h7M8 15h4"/></svg>
            {% endcase %}
          </span>
          <span class="case-item__label">{{ item.short }}</span>
          <span class="case-item__size">{{ item.cols }}x{{ item.rows }}</span>
        </button>
        {% endfor %}
      </div>

      {% assign first_item = site.data.inventory[0] %}
      <div class="attache__inspect" id="attacheInspect">
        <div class="inspect__head">
          <span class="inspect__title" id="inspectTitle">[{{ first_item.id }}] {{ first_item.name }}</span>
          <a class="inspect__link" id="inspectLink" href="{{ first_item.link }}">abrir -&gt;</a>
        </div>
        <p class="inspect__desc" id="inspectDesc">{{ first_item.desc }}</p>
        <div class="inspect__tags" id="inspectTags">{{ first_item.tags }}</div>
      </div>
    </div>
  </div>
</section>

<section class="section" id="projects">
  <div class="section__head">
    <span class="tagline">ls projects/</span>
    <h2>Projetos &amp; Labs</h2>
  </div>
  <div class="grid">
    {% for project in site.projects %}
    <article class="card">
      {% if project.image %}
      <a class="card__media" href="{{ project.url | relative_url }}">
        <img src="{{ project.image | relative_url }}" alt="{{ project.title }}" loading="lazy">
      </a>
      {% endif %}
      <div class="card__body">
        <h3><a href="{{ project.url | relative_url }}">{{ project.title }}</a></h3>
        <p>{{ project.description }}</p>
        <div class="tags">
          {% for tag in project.tags %}<span class="tag">{{ tag }}</span>{% endfor %}
        </div>
      </div>
    </article>
    {% endfor %}
  </div>
</section>

<section class="section" id="posts">
  <div class="section__head">
    <span class="tagline">cat writeups.txt</span>
    <h2>Write-ups &amp; Estudos</h2>
  </div>
  <div class="grid">
    {% for post in site.posts %}
    <article class="card">
      {% if post.image %}
      <a class="card__media" href="{{ post.url | relative_url }}">
        <img src="{{ post.image | relative_url }}" alt="{{ post.title }}" loading="lazy">
      </a>
      {% endif %}
      <div class="card__body">
        <span class="card__date">{{ post.date | date: "%d/%m/%Y" }}</span>
        <h3><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h3>
        <p>{{ post.excerpt | strip_html | truncate: 120 }}</p>
        <div class="tags">
          {% for tag in post.tags %}<span class="tag">{{ tag }}</span>{% endfor %}
        </div>
      </div>
    </article>
    {% endfor %}
  </div>
</section>

<section class="section" id="about">
  <div class="section__head">
    <span class="tagline">whoami --about</span>
    <h2>Sobre &amp; Stack Técnica</h2>
  </div>
  <div class="about-grid">
    <div class="about-bio">
      <p>
        Atuo com infraestrutura corporativa, firewalls, switches gerenciáveis, servidores Windows/Linux e monitoramento em produção.
      </p>
      <p>
        Hoje direciono essa vivência prática para <strong>Cibersegurança</strong> — estudando segurança ofensiva (Pentest), enumeração de Active Directory, análise de vulnerabilidades e automação de rotinas.
      </p>
    </div>

    <div class="stack-box">
      <div class="stack-group">
        <span class="stack-label">Segurança &amp; Labs</span>
        <div class="tags">
          <span class="tag">Kali Linux</span>
          <span class="tag">Nmap</span>
          <span class="tag">Burp Suite</span>
          <span class="tag">Wireshark</span>
          <span class="tag">Hack The Box</span>
          <span class="tag">DCPT Prep</span>
        </div>
      </div>

      <div class="stack-group">
        <span class="stack-label">Infraestrutura &amp; Redes</span>
        <div class="tags">
          <span class="tag">Linux</span>
          <span class="tag">Windows Server / AD</span>
          <span class="tag">FortiGate</span>
          <span class="tag">Cisco</span>
          <span class="tag">Docker</span>
          <span class="tag">Proxmox</span>
          <span class="tag">Zabbix &amp; Grafana</span>
        </div>
      </div>

      <div class="stack-group">
        <span class="stack-label">Automação</span>
        <div class="tags">
          <span class="tag">Bash</span>
          <span class="tag">PowerShell</span>
          <span class="tag">Python</span>
        </div>
      </div>
    </div>
  </div>
</section>
EOF

# 3. assets/css/style.css (estilos da maleta integrados ao tema)
cat << 'EOF' > "$DIR/assets/css/style.css"
:root, [data-theme="matrix"] {
  --bg: #0b0e0c; --surface: #121714; --surface-2: #171e1a; --border: #232d26;
  --text: #e2e8e4; --dim: #829187; --accent: #39ff14;
}
[data-theme="cyan"] {
  --bg: #0c1017; --surface: #131924; --surface-2: #18202e; --border: #243044;
  --text: #e6edf3; --dim: #8b9bb4; --accent: #38bdf8;
}
[data-theme="amber"] {
  --bg: #110e0a; --surface: #1a1510; --surface-2: #221b14; --border: #382c1e;
  --text: #f3e8d8; --dim: #a89882; --accent: #f59e0b;
}
[data-theme="mono"] {
  --bg: #0e0e0e; --surface: #171717; --surface-2: #1f1f1f; --border: #2c2c2c;
  --text: #f0f0f0; --dim: #8c8c8c; --accent: #e5e5e5;
}

* { box-sizing: border-box; margin: 0; padding: 0; }
body {
  background: var(--bg);
  color: var(--text);
  font-family: 'IBM Plex Mono', monospace;
  line-height: 1.65;
  font-size: 14px;
}
a { color: inherit; text-decoration: none; }
.container { max-width: 1080px; margin: 0 auto; padding: 0 24px; }
.accent { color: var(--accent); }
.dim { color: var(--dim); }

.header { border-bottom: 1px solid var(--border); padding: 16px 0; position: sticky; top: 0; background: var(--bg); z-index: 10; }
.header__inner { display: flex; align-items: center; justify-content: space-between; gap: 16px; flex-wrap: wrap; }
.logo { font-family: 'Space Grotesk', sans-serif; font-weight: 700; font-size: 20px; color: var(--accent); }
.nav { display: flex; gap: 18px; font-size: 13px; color: var(--dim); }
.nav a:hover { color: var(--accent); }

.theme-switcher { display: flex; gap: 8px; align-items: center; }
.swatch {
  width: 13px; height: 13px; border-radius: 2px; border: 2px solid transparent;
  background: var(--c); cursor: pointer; transition: transform 0.15s;
}
.swatch:hover { transform: scale(1.15); }
.swatch.active { border-color: var(--text); transform: scale(1.15); }

.hero { display: grid; grid-template-columns: 0.9fr 1.15fr; gap: 40px; padding: 64px 0 52px; align-items: center; }
.hero__title { font-family: 'Space Grotesk', sans-serif; font-size: clamp(38px, 5.5vw, 58px); line-height: 1.05; margin: 14px 0; }
.hero__desc { color: var(--dim); margin-bottom: 24px; font-size: 15px; }
.hero__desc strong { color: var(--text); }
.hero__actions { display: flex; gap: 12px; flex-wrap: wrap; }

.btn { padding: 10px 18px; border: 1px solid var(--accent); font-size: 13px; transition: 0.2s; }
.btn--primary { background: var(--accent); color: #000; font-weight: 700; }
.btn--secondary { color: var(--accent); background: transparent; }
.btn:hover { opacity: 0.85; }

.cursor { display: inline-block; width: 8px; height: 15px; background: var(--accent); margin-left: 4px; animation: blink 1s infinite; vertical-align: middle; }
@keyframes blink { 50% { opacity: 0; } }

/* Attache Case (RE4 Grid) */
.attache {
  background: var(--surface);
  border: 2px solid var(--border);
  border-radius: 4px;
  box-shadow: inset 0 0 0 1px rgba(255,255,255,0.03);
}
.attache__bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px 14px;
  border-bottom: 1px solid var(--border);
  font-size: 11px;
  letter-spacing: 0.6px;
  color: var(--dim);
  background: var(--bg);
}
.attache__cap { color: var(--accent); }

.attache__grid {
  display: grid;
  grid-template-columns: repeat(6, 1fr);
  grid-auto-rows: 74px;
  gap: 5px;
  padding: 10px;
  background: var(--bg);
  background-image:
    linear-gradient(to right, rgba(255,255,255,0.03) 1px, transparent 1px),
    linear-gradient(to bottom, rgba(255,255,255,0.03) 1px, transparent 1px);
  background-size: 24px 24px;
}

.case-item {
  grid-column: span var(--cols);
  grid-row: span var(--rows);
  position: relative;
  background: var(--surface);
  border: 1px solid var(--border);
  color: var(--text);
  font-family: inherit;
  cursor: pointer;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 6px;
  padding: 8px;
  transition: border-color 0.15s, background 0.15s, box-shadow 0.15s;
}
.case-item:hover,
.case-item.active {
  background: var(--surface-2);
  border-color: var(--accent);
  box-shadow: inset 0 0 12px rgba(255,255,255,0.03);
}
.case-item__icon { width: 24px; height: 24px; color: var(--dim); transition: color 0.15s; }
.case-item[style*="--rows: 2"] .case-item__icon { width: 38px; height: 38px; }
.case-item:hover .case-item__icon,
.case-item.active .case-item__icon { color: var(--accent); }
.case-item__label { font-size: 11px; font-weight: 600; letter-spacing: 0.5px; }
.case-item__badge {
  position: absolute; top: 5px; left: 6px;
  font-size: 10px; font-weight: 700; color: var(--accent);
}
.case-item__size {
  position: absolute; bottom: 4px; right: 6px;
  font-size: 9px; color: var(--dim); opacity: 0.7;
}

.attache__inspect {
  padding: 14px 16px;
  border-top: 1px solid var(--border);
  background: var(--surface);
  min-height: 104px;
}
.inspect__head { display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; gap: 10px; }
.inspect__title { font-size: 12px; font-weight: 700; color: var(--accent); letter-spacing: 0.4px; }
.inspect__link { font-size: 11px; color: var(--dim); border-bottom: 1px dashed var(--border); }
.inspect__link:hover { color: var(--accent); border-color: var(--accent); }
.inspect__desc { font-size: 12px; color: var(--text); margin-bottom: 6px; line-height: 1.5; }
.inspect__tags { font-size: 11px; color: var(--dim); }

.section { padding: 48px 0; border-top: 1px solid var(--border); }
.section__head { margin-bottom: 24px; }
.tagline { font-size: 12px; color: var(--accent); display: block; margin-bottom: 4px; }
.section__head h2 { font-family: 'Space Grotesk', sans-serif; font-size: 28px; }

.grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 22px; }
.card {
  background: var(--surface); border: 1px solid var(--border); border-radius: 6px;
  overflow: hidden; display: flex; flex-direction: column; transition: border-color 0.2s, transform 0.2s;
}
.card:hover { border-color: var(--accent); transform: translateY(-2px); }
.card__media { display: block; width: 100%; height: 185px; overflow: hidden; border-bottom: 1px solid var(--border); flex-shrink: 0; }
.card__media img { width: 100%; height: 100%; object-fit: cover; object-position: center; display: block; filter: grayscale(25%); transition: transform 0.3s, filter 0.3s; }
.card:hover .card__media img { transform: scale(1.04); filter: grayscale(0%); }
.card__body { padding: 20px; display: flex; flex-direction: column; flex: 1; }
.card__date { font-size: 11px; color: var(--dim); margin-bottom: 6px; }
.card h3 { font-family: 'Space Grotesk', sans-serif; font-size: 19px; margin-bottom: 10px; line-height: 1.3; }
.card h3 a:hover { color: var(--accent); }
.card p { font-size: 13px; color: var(--dim); margin-bottom: 16px; flex: 1; }

.tags { display: flex; gap: 6px; flex-wrap: wrap; }
.tag { font-size: 11px; padding: 3px 8px; border: 1px solid var(--border); color: var(--accent); background: var(--bg); border-radius: 3px; }

.about-grid {
  display: grid; grid-template-columns: 1fr 1.2fr; gap: 32px;
  background: var(--surface); border: 1px solid var(--border); border-radius: 6px; padding: 28px;
}
.about-bio p { color: var(--dim); margin-bottom: 14px; font-size: 14px; }
.about-bio p:last-child { margin-bottom: 0; }
.about-bio strong { color: var(--text); }
.stack-box { display: flex; flex-direction: column; gap: 18px; }
.stack-label { display: block; font-size: 12px; color: var(--dim); margin-bottom: 8px; text-transform: uppercase; letter-spacing: 0.5px; }

.post-view { padding: 48px 0; max-width: 780px; margin: 0 auto; }
.post-view__meta { display: flex; justify-content: space-between; color: var(--dim); font-size: 13px; margin-bottom: 16px; }
.back-link:hover { color: var(--accent); }
.post-view__title { font-family: 'Space Grotesk', sans-serif; font-size: 36px; margin-bottom: 14px; line-height: 1.2; }
.post-view__cover-wrap { margin: 24px 0; border: 1px solid var(--border); border-radius: 6px; overflow: hidden; }
.post-view__cover { width: 100%; max-height: 380px; object-fit: cover; display: block; }
.post-view__content { margin-top: 28px; }
.post-view__content h2, .post-view__content h3 { font-family: 'Space Grotesk', sans-serif; margin: 28px 0 12px; color: var(--accent); }
.post-view__content p { margin-bottom: 14px; }
.post-view__content pre { background: var(--surface); border: 1px solid var(--border); border-radius: 4px; padding: 14px; overflow-x: auto; margin: 16px 0; }
.post-view__content code { color: var(--accent); }

.footer { border-top: 1px solid var(--border); padding: 24px 0; margin-top: 40px; font-size: 13px; color: var(--dim); }
.footer__inner { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 12px; }
.footer__links { display: flex; gap: 16px; }
.footer__links a:hover { color: var(--accent); }

@media (max-width: 860px) {
  .hero, .about-grid { grid-template-columns: 1fr; }
}
@media (max-width: 520px) {
  .attache__grid { grid-template-columns: repeat(3, 1fr); grid-auto-rows: 68px; }
  .case-item[style*="--cols: 3"] { grid-column: span 3; }
  .case-item[style*="--cols: 2"] { grid-column: span 2; }
}
EOF

# 4. assets/js/terminal.js (troca de tema + interacao da maleta)
cat << 'EOF' > "$DIR/assets/js/terminal.js"
// Seletor de temas
const swatches = document.querySelectorAll('.swatch');
const savedTheme = localStorage.getItem('lemostrash-theme') || 'matrix';
document.documentElement.setAttribute('data-theme', savedTheme);

swatches.forEach(s => {
  if (s.dataset.theme === savedTheme) s.classList.add('active');
  s.addEventListener('click', () => {
    const t = s.dataset.theme;
    document.documentElement.setAttribute('data-theme', t);
    localStorage.setItem('lemostrash-theme', t);
    swatches.forEach(x => x.classList.remove('active'));
    s.classList.add('active');
  });
});

// Maleta interativa (hover e clique)
const items = document.querySelectorAll('.case-item');
const inspectTitle = document.getElementById('inspectTitle');
const inspectDesc = document.getElementById('inspectDesc');
const inspectTags = document.getElementById('inspectTags');
const inspectLink = document.getElementById('inspectLink');

function selectItem(el) {
  items.forEach(i => i.classList.remove('active'));
  el.classList.add('active');
  if (inspectTitle) inspectTitle.textContent = `[${el.dataset.id}] ${el.dataset.name}`;
  if (inspectDesc) inspectDesc.textContent = el.dataset.desc;
  if (inspectTags) inspectTags.textContent = el.dataset.tags;
  if (inspectLink) inspectLink.setAttribute('href', el.dataset.link || '#projects');
}

items.forEach(item => {
  item.addEventListener('mouseenter', () => selectItem(item));
  item.addEventListener('click', () => selectItem(item));
});
EOF

echo "Pronto. Recarregue http://localhost:4000 com Ctrl+F5."
