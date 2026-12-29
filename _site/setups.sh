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

echo "Aplicando correcoes em: $DIR"

# 1. _layouts/default.html
cat << 'EOF' > "$DIR/_layouts/default.html"
<!DOCTYPE html>
<html lang="pt-br" data-theme="matrix">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{% if page.title %}{{ page.title }} | {% endif %}{{ site.title }}</title>
  <meta name="description" content="{{ page.excerpt | default: site.description | strip_html | truncate: 160 }}">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="{{ '/assets/css/style.css' | relative_url }}">
</head>
<body>
  <header class="header">
    <div class="container header__inner">
      <a class="logo" href="{{ '/' | relative_url }}">{{ site.title }}</a>

      <nav class="nav">
        <a href="{{ '/' | relative_url }}">[ home ]</a>
        <a href="{{ '/#projects' | relative_url }}">[ projects ]</a>
        <a href="{{ '/#posts' | relative_url }}">[ write-ups ]</a>
        <a href="{{ '/#about' | relative_url }}">[ sobre ]</a>
      </nav>

      <div class="theme-switcher" role="group" aria-label="Escolher tema">
        <button class="swatch" data-theme="matrix" style="--c:#39ff14" title="Matrix"></button>
        <button class="swatch" data-theme="cyan" style="--c:#38bdf8" title="Cyan"></button>
        <button class="swatch" data-theme="amber" style="--c:#f59e0b" title="Amber"></button>
        <button class="swatch" data-theme="mono" style="--c:#d4d4d4" title="Mono"></button>
      </div>
    </div>
  </header>

  <main class="container">
    {{ content }}
  </main>

  <footer class="footer">
    <div class="container footer__inner">
      <span>{{ site.time | date: "%Y" }} &copy; {{ site.author.name }} // {{ site.title }}</span>
      <div class="footer__links">
        <a href="{{ site.author.github }}" target="_blank" rel="noopener">GitHub</a>
        <a href="{{ site.author.linkedin }}" target="_blank" rel="noopener">LinkedIn</a>
        <a href="mailto:{{ site.author.email }}">Email</a>
      </div>
    </div>
  </footer>

  <script src="{{ '/assets/js/terminal.js' | relative_url }}"></script>
</body>
</html>
EOF

# 2. index.html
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
    <div class="terminal">
      <div class="terminal__bar">
        <div class="terminal__dots">
          <span class="t-dot red"></span>
          <span class="t-dot amber"></span>
          <span class="t-dot green"></span>
        </div>
        <span class="terminal__title">{{ site.author.handle }}: ~</span>
      </div>
      <div class="terminal__body">
        <div class="terminal__output" id="terminalOutput">
          <div class="t-line"><span class="accent">{{ site.author.handle }}</span> ~ $ whoami --verbose</div>
          <div class="t-line"><span class="dim">name:</span> "{{ site.author.name }}"</div>
          <div class="t-line"><span class="dim">role:</span> "{{ site.author.role }}"</div>
          <div class="t-line"><span class="dim">focus:</span> ["Pentest", "Active Directory", "Redes", "Linux"]</div>
          <div class="t-line"><span class="dim">status:</span> <span class="accent">OPEN TO OPPORTUNITIES</span></div>
        </div>
        <div class="terminal__hint">Comandos: <kbd>help</kbd>, <kbd>skills</kbd>, <kbd>projects</kbd>, <kbd>contact</kbd>, <kbd>clear</kbd></div>
        <div class="terminal__input-row">
          <span class="accent">$</span>
          <input id="terminalInput" type="text" autocomplete="off" spellcheck="false" placeholder="digite um comando...">
        </div>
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

# 3. assets/css/style.css
cat << 'EOF' > "$DIR/assets/css/style.css"
:root, [data-theme="matrix"] {
  --bg: #0b0e0c; --surface: #121714; --border: #232d26;
  --text: #e2e8e4; --dim: #829187; --accent: #39ff14;
}
[data-theme="cyan"] {
  --bg: #0c1017; --surface: #131924; --border: #243044;
  --text: #e6edf3; --dim: #8b9bb4; --accent: #38bdf8;
}
[data-theme="amber"] {
  --bg: #110e0a; --surface: #1a1510; --border: #382c1e;
  --text: #f3e8d8; --dim: #a89882; --accent: #f59e0b;
}
[data-theme="mono"] {
  --bg: #0e0e0e; --surface: #171717; --border: #2c2c2c;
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
  width: 13px;
  height: 13px;
  border-radius: 2px;
  border: 2px solid transparent;
  background: var(--c);
  cursor: pointer;
  transition: transform 0.15s;
}
.swatch:hover { transform: scale(1.15); }
.swatch.active { border-color: var(--text); transform: scale(1.15); }

.hero { display: grid; grid-template-columns: 1fr 1fr; gap: 40px; padding: 68px 0 52px; align-items: center; }
.hero__title { font-family: 'Space Grotesk', sans-serif; font-size: clamp(38px, 6vw, 62px); line-height: 1.05; margin: 14px 0; }
.hero__desc { color: var(--dim); margin-bottom: 24px; font-size: 15px; }
.hero__desc strong { color: var(--text); }
.hero__actions { display: flex; gap: 12px; flex-wrap: wrap; }

.btn { padding: 10px 18px; border: 1px solid var(--accent); font-size: 13px; transition: 0.2s; }
.btn--primary { background: var(--accent); color: #000; font-weight: 700; }
.btn--secondary { color: var(--accent); background: transparent; }
.btn:hover { opacity: 0.85; }

.cursor { display: inline-block; width: 8px; height: 15px; background: var(--accent); margin-left: 4px; animation: blink 1s infinite; vertical-align: middle; }
@keyframes blink { 50% { opacity: 0; } }

.terminal { background: var(--surface); border: 1px solid var(--border); border-radius: 6px; overflow: hidden; }
.terminal__bar { display: flex; align-items: center; gap: 10px; padding: 10px 14px; border-bottom: 1px solid var(--border); font-size: 12px; color: var(--dim); }
.terminal__dots { display: flex; gap: 6px; }
.t-dot { width: 10px; height: 10px; border-radius: 50%; }
.red { background: #ff5f56; } .amber { background: #ffbd2e; } .green { background: #27c93f; }
.terminal__body { padding: 16px; font-size: 13px; }
.terminal__output { min-height: 140px; max-height: 220px; overflow-y: auto; margin-bottom: 12px; }
.t-line { margin-bottom: 4px; word-break: break-word; }
.terminal__hint { font-size: 11px; color: var(--dim); margin-bottom: 10px; border-top: 1px dashed var(--border); padding-top: 8px; }
.terminal__hint kbd { color: var(--accent); }
.terminal__input-row { display: flex; align-items: center; gap: 8px; }
#terminalInput { flex: 1; background: transparent; border: none; color: var(--text); font-family: inherit; font-size: 13px; outline: none; }

.section { padding: 48px 0; border-top: 1px solid var(--border); }
.section__head { margin-bottom: 24px; }
.tagline { font-size: 12px; color: var(--accent); display: block; margin-bottom: 4px; }
.section__head h2 { font-family: 'Space Grotesk', sans-serif; font-size: 28px; }

.grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 22px; }
.card {
  background: var(--surface);
  border: 1px solid var(--border);
  border-radius: 6px;
  overflow: hidden;
  display: flex;
  flex-direction: column;
  transition: border-color 0.2s, transform 0.2s;
}
.card:hover { border-color: var(--accent); transform: translateY(-2px); }
.card__media {
  display: block;
  width: 100%;
  height: 185px;
  overflow: hidden;
  border-bottom: 1px solid var(--border);
  flex-shrink: 0;
}
.card__media img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center;
  display: block;
  filter: grayscale(25%);
  transition: transform 0.3s, filter 0.3s;
}
.card:hover .card__media img { transform: scale(1.04); filter: grayscale(0%); }
.card__body { padding: 20px; display: flex; flex-direction: column; flex: 1; }
.card__date { font-size: 11px; color: var(--dim); margin-bottom: 6px; }
.card h3 { font-family: 'Space Grotesk', sans-serif; font-size: 19px; margin-bottom: 10px; line-height: 1.3; }
.card h3 a:hover { color: var(--accent); }
.card p { font-size: 13px; color: var(--dim); margin-bottom: 16px; flex: 1; }

.tags { display: flex; gap: 6px; flex-wrap: wrap; }
.tag { font-size: 11px; padding: 3px 8px; border: 1px solid var(--border); color: var(--accent); background: var(--bg); border-radius: 3px; }

.about-grid {
  display: grid;
  grid-template-columns: 1fr 1.2fr;
  gap: 32px;
  background: var(--surface);
  border: 1px solid var(--border);
  border-radius: 6px;
  padding: 28px;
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

@media (max-width: 820px) {
  .hero, .about-grid { grid-template-columns: 1fr; }
}
EOF

# 4. assets/js/terminal.js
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

// Terminal interativo
const input = document.getElementById('terminalInput');
const output = document.getElementById('terminalOutput');

const commands = {
  help: 'Comandos: whoami, skills, projects, contact, clear',
  whoami: 'André — Infraestrutura & Redes em transição para Segurança Ofensiva (Pentest).',
  skills: 'FortiGate, Cisco, Linux, Windows Server/AD, Docker, Zabbix, Grafana, Kali, Bash, PowerShell, Python.',
  projects: 'Confira a seção "Projetos & Labs" abaixo ou github.com/lemostrash',
  contact: 'GitHub: github.com/lemostrash | LinkedIn: linkedin.com/in/SEU-LINKEDIN'
};

if (input && output) {
  input.addEventListener('keydown', (e) => {
    if (e.key !== 'Enter') return;
    const cmd = input.value.trim().toLowerCase();
    input.value = '';
    if (!cmd) return;

    if (cmd === 'clear') {
      output.innerHTML = '';
      return;
    }

    const lineCmd = document.createElement('div');
    lineCmd.className = 't-line';
    lineCmd.innerHTML = `<span class="accent">$</span> ${cmd}`;
    output.appendChild(lineCmd);

    const lineRes = document.createElement('div');
    lineRes.className = 't-line dim';
    lineRes.textContent = commands[cmd] || `comando não encontrado: ${cmd}. Digite "help".`;
    output.appendChild(lineRes);

    output.scrollTop = output.scrollHeight;
  });
}
EOF

echo "Pronto. Recarregue http://localhost:4000 com Ctrl+F5."
