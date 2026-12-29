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
