# Ghid de instalare pentru cursanți

Bun venit! Acest ghid te duce pas cu pas prin setup-ul stackului pe Claude Code-ul tău. Durează ~10 minute.

## Ce o să ai după instalare

- **2 MCP servers** conectați la Claude Code:
  - **Playwright**: Claude poate deschide un browser, face screenshot-uri, testa layout-uri.
  - **Context7**: Claude are acces la documentație actualizată pentru librării (React, Next.js, Prisma etc.). Nu mai halucinează sintaxă veche.
- **6 agenți specializați** care lucrează în background: review de cod, verificare teste, analiză comentarii, detecție erori tăcute, review tipuri.
- **Plugin claude-mem** pentru memorie persistentă între sesiuni. Îl întrebi "cum am rezolvat X data trecută?" și-ți zice.

## Înainte să începi

### Ai nevoie pe calculator:

1. **Mac sau Linux**. Pentru Windows, vezi [FAQ](#faq) la final.
2. **Claude Code CLI** instalat și autentificat. Dacă n-ai, mergi la [code.claude.com/docs/en/setup](https://code.claude.com/docs/en/setup) și urmează instrucțiunile.
3. **Node.js versiunea 18 sau mai nouă** (necesar pentru Playwright). Verifică cu:
   ```bash
   node --version
   ```
   Dacă nu-l ai sau e mai vechi, descarcă LTS de la [nodejs.org](https://nodejs.org).
4. **git** instalat. Verifică cu:
   ```bash
   git --version
   ```
   Pe Mac, dacă nu-l ai, sistemul te invită să-l instalezi automat când rulezi comanda.

### Autentificare Claude Code (dacă e prima dată)

```bash
claude auth login
```

Urmează pașii din browser.

## Pasul 1. Clonează repo-ul

Deschide **Terminal** și alege unde vrei să pui folderul pe calculator. Un loc logic e `~/Documents`:

```bash
cd ~/Documents
git clone https://github.com/danutmitrut/orchestrated-engineering-stack.git
cd orchestrated-engineering-stack
```

Ce s-a întâmplat:
- `cd ~/Documents`: intri în folderul Documents
- `git clone ...`: descarci repo-ul
- `cd orchestrated-engineering-stack`: intri în folder

## Pasul 2. Rulează scriptul de instalare

```bash
./install.sh
```

Scriptul:
1. Verifică că ai Claude Code și Node.js.
2. Adaugă Playwright și Context7 ca MCP servers (vor fi disponibile în toate proiectele tale).
3. Copiază cei 6 agenți în `~/.claude/agents/`.
4. Îți arată la final ce comenzi să rulezi pentru claude-mem.

Dacă vezi erori colorate cu roșu, citește mesajul. De obicei îți spune clar ce lipsește (ex: "Node.js lipsește").

## Pasul 3. Instalează plugin-ul claude-mem

Acesta nu se poate instala din shell, trebuie dintr-o sesiune Claude Code.

Pornește o sesiune nouă Claude Code:

```bash
claude
```

În sesiune, scrie (una câte una, apăsând Enter după fiecare):

```
/plugin marketplace add thedotmack/claude-mem
```

Confirmă când te întreabă.

```
/plugin install claude-mem@thedotmack
```

Confirmă. Gata.

## Pasul 4. Verifică că totul merge

### MCP servers

În terminal:

```bash
claude mcp list
```

Trebuie să vezi ceva gen:

```
playwright: connected
context7: connected
```

### Agenți

Agenții nu au comandă de listat, dar funcționează automat. Ca să testezi:
1. Deschide o sesiune Claude Code într-un proiect cu cod (`claude` în rădăcina proiectului).
2. Spune-i: "fă code review la modificările mele necommit-ate".
3. Claude va folosi automat agent-ul `code-reviewer`.

### Plugin claude-mem

Într-o sesiune Claude Code:

```
/plugin list
```

Trebuie să apară `claude-mem@thedotmack` ca instalat.

## Gata!

Ai stackul complet. Acum poți face `cd` în orice proiect și să folosești Claude Code cu toate aceste capabilități.

---

## FAQ

### Am Windows, ce fac?

Ai două opțiuni:
1. **WSL (Windows Subsystem for Linux)** (recomandat): instalează-l din Microsoft Store ("Ubuntu"), apoi rulează toate comenzile din acest ghid în WSL.
2. **Git Bash**: vine cu [Git for Windows](https://git-scm.com/download/win). Majoritatea comenzilor merg, dar unele lucruri Node pot fi ciudate.

### `./install.sh: Permission denied`

Scriptul nu are drepturi de execuție. Rulează:

```bash
chmod +x install.sh
./install.sh
```

### `claude: command not found` după ce am instalat Claude Code

Terminalul încă nu vede comanda. Închide și redeschide Terminal-ul, sau rulează:

```bash
source ~/.zshrc    # Mac (zsh default)
source ~/.bashrc   # Linux sau Mac cu bash
```

### MCP-urile apar "failed" la `claude mcp list`

1. Rulează `claude mcp list` din nou, uneori prima conexiune e lentă.
2. Pentru Playwright: verifică că ai Node.js 18+ cu `node --version`.
3. Pentru Context7: verifică că ai internet.
4. Dacă tot nu merge, șterge și reinstalează:
   ```bash
   claude mcp remove playwright
   claude mcp remove context7
   ./install.sh
   ```

### Am deja setup Claude Code cu alt cont și vreau să fac pe ăsta

```bash
claude auth logout
claude auth login
```

### Vreau să dezinstalez tot

```bash
claude mcp remove playwright
claude mcp remove context7
rm ~/.claude/agents/code-reviewer.md
rm ~/.claude/agents/code-simplifier.md
rm ~/.claude/agents/comment-analyzer.md
rm ~/.claude/agents/pr-test-analyzer.md
rm ~/.claude/agents/silent-failure-hunter.md
rm ~/.claude/agents/type-design-analyzer.md
```

Pentru claude-mem, dintr-o sesiune Claude Code:

```
/plugin uninstall claude-mem@thedotmack
```

### Cum fac update la stack când apar agenți noi?

```bash
cd ~/Documents/orchestrated-engineering-stack
git pull
./install.sh
```

Scriptul e idempotent, nu strică nimic, doar adaugă ce lipsește.

## Ajutor

Dacă ceva nu merge, scrie în grupul comunității sau la danmitrut@gmail.com. Include:
- Output-ul complet al comenzii care a eșuat
- Versiunea ta de OS (Mac, Linux, Windows/WSL)
- Ce ai rulat exact (copy-paste)
