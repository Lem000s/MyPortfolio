// Seletor de temas
const dots = document.querySelectorAll('.dot');
const savedTheme = localStorage.getItem('lemostrash-theme') || 'matrix';
document.documentElement.setAttribute('data-theme', savedTheme);
dots.forEach(d => {
  if (d.dataset.theme === savedTheme) d.classList.add('active');
  d.addEventListener('click', () => {
    const t = d.dataset.theme;
    document.documentElement.setAttribute('data-theme', t);
    localStorage.setItem('lemostrash-theme', t);
    dots.forEach(x => x.classList.remove('active'));
    d.classList.add('active');
  });
});

// Terminal interativo
const input = document.getElementById('terminalInput');
const output = document.getElementById('terminalOutput');

const commands = {
  help: 'Comandos disponíveis: whoami, skills, projects, contact, clear',
  whoami: 'André — Infraestrutura & Redes em transição para Segurança Ofensiva (Pentest).',
  skills: 'Redes (Cisco, FortiGate), Linux, Windows Server/AD, Docker, Zabbix, Kali, Bash, PowerShell, Python.',
  projects: 'Role até a seção "Projetos & Labs" ou acesse github.com/lemostrash',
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
    lineCmd.innerHTML = `<span class="accent">andre@lemostrash</span> ~ $ ${cmd}`;
    output.appendChild(lineCmd);

    const lineRes = document.createElement('div');
    lineRes.className = 't-line dim';
    lineRes.textContent = commands[cmd] || `comando não encontrado: ${cmd}. Digite "help".`;
    output.appendChild(lineRes);

    output.scrollTop = output.scrollHeight;
  });
}