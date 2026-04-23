# Orchestrated Engineering Stack

Setup Claude Code pentru cursanții comunității **Orchestrated Engineering System**. Instalează automat MCP servers, agenți specializați și plugin-ul de memorie persistentă, pentru ca stackul tău să meargă direct pe producție.

> **Cursant? Vrei pașii explicați simplu?** Deschide [GHID.md](GHID.md), e scris pentru tine.

## Ce conține

### MCP servers

- **Playwright**: automatizare browser pentru QA, screenshot-uri, testing end-to-end, verificare layout responsive.
- **Context7**: documentație actualizată pentru librării și frameworks (React, Next.js, Prisma, Tailwind etc.). Claude nu mai halucinează sintaxă veche.

### Plugin

- **claude-mem** (`thedotmack/claude-mem`): memorie persistentă cross-session. Întrebi "cum am rezolvat X data trecută?" și-ți spune.

### Agenți specializați (în `~/.claude/agents/`)

- **code-reviewer**: review de cod împotriva standardelor proiectului, înainte de commit sau PR.
- **code-simplifier**: analizează codul modificat pentru reutilizare, calitate, eficiență, și repară.
- **comment-analyzer**: verifică dacă comentariile din cod sunt acurate și dacă nu creează datorii de mentenanță.
- **pr-test-analyzer**: verifică acoperirea cu teste a unui PR, identifică lipsurile critice.
- **silent-failure-hunter**: detectează error handling inadecvat, fallback-uri proaste, try/catch care înghit erori.
- **type-design-analyzer**: review pe design-ul tipurilor (encapsulare, invariante, expresivitate).

## Cerințe

- macOS sau Linux
- [Claude Code CLI](https://code.claude.com/docs/en/setup) instalat și autentificat (`claude auth login`)
- Node.js 18+ (pentru Playwright MCP)
- Cont GitHub

## Instalare

```bash
git clone https://github.com/danutmitrut/orchestrated-engineering-stack.git
cd orchestrated-engineering-stack
./install.sh
```

Scriptul `install.sh`:

1. Verifică că ai Claude Code și Node.js.
2. Adaugă MCP-urile Playwright și Context7 la scope user (disponibile în toate proiectele tale).
3. Copiază cei 6 agenți în `~/.claude/agents/` (cu backup automat dacă există).
4. Afișează comenzile pentru a instala claude-mem manual dintr-o sesiune Claude Code.

Scriptul e idempotent, îl poți rula de mai multe ori fără efecte secundare.

## Instalare claude-mem (manual)

Pluginurile Claude Code se instalează dintr-o sesiune interactivă. După ce `install.sh` termină, deschide o sesiune Claude Code nouă și rulează:

```
/plugin marketplace add thedotmack/claude-mem
/plugin install claude-mem@thedotmack
```

Confirmă când te întreabă.

## Verificare

În terminal:

```bash
claude mcp list
```

Ar trebui să vezi `playwright` și `context7` conectate.

Într-o sesiune Claude Code:

```
/mcp
```

Arată statusul MCP-urilor. Agenții nu au o comandă de listat, dar Claude îi va folosi automat când îndeplinesc condițiile (ex: `code-reviewer` la review de PR).

## Dezinstalare

MCP-uri:

```bash
claude mcp remove playwright
claude mcp remove context7
```

Agenți: șterge fișierele din `~/.claude/agents/`:

```bash
rm ~/.claude/agents/{code-reviewer,code-simplifier,comment-analyzer,pr-test-analyzer,silent-failure-hunter,type-design-analyzer}.md
```

Plugin claude-mem, dintr-o sesiune Claude Code:

```
/plugin uninstall claude-mem@thedotmack
```

## Licență

MIT. Vezi [LICENSE](LICENSE).

## Atribuții

- Agenții provin din [anthropics/claude-code-plugins](https://github.com/anthropics/claude-code-plugins) (MIT).
- [claude-mem](https://github.com/thedotmack/claude-mem) de [@thedotmack](https://github.com/thedotmack).
- [Playwright MCP](https://github.com/microsoft/playwright-mcp) de Microsoft.
- [Context7](https://context7.com) de context7.com.

## Suport

Probleme sau întrebări? Deschide un issue sau scrie-mi la danmitrut@gmail.com.
