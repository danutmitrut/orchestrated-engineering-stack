# Ghid de instalare pentru cursanți

Acest ghid îți arată cum să instalezi stackul Orchestrated Engineering folosind doar **Claude Code în VS Code**, prin prompt-uri conversaționale. Nu deschizi terminalul, copiezi promptul în Claude Code și el face restul.

Durată: ~5 minute.

## Ce o să ai după instalare

- **Playwright MCP**: Claude poate deschide browser, face screenshot-uri, testa layout-uri și flow-uri.
- **Context7 MCP**: Claude aduce documentație actualizată pentru librării (React, Next.js, Prisma etc.). Fără halucinații de sintaxă veche.
- **6 agenți specializați**: review de cod, simplificare, verificare comentarii, analiza testelor dintr-un PR, detecție erori tăcute, review design de tipuri.
- **Plugin claude-mem**: memorie persistentă între sesiuni Claude Code.

## Ce ai deja din onboarding-ul comunității

- VS Code cu Claude Code instalat
- git CLI configurat
- MCP infrastructure conectată

Dacă vreunul dintre astea îți lipsește, spune în grupul comunității înainte să continui.

## Pasul 1. Deschide Claude Code

1. Deschide VS Code.
2. Deschide un folder unde vrei să pui stackul (ex: `Documents`). Dacă n-ai unul, oricare merge.
3. Deschide panelul Claude Code (din sidebar sau `Cmd+Shift+P` → scrie "Claude").

## Pasul 2. Copiază acest prompt în Claude Code

```
Instalează-mi stackul Orchestrated Engineering System.

Pași:
1. Clonează repo-ul https://github.com/danutmitrut/orchestrated-engineering-stack.git în folderul curent
2. Intră în folderul clonat și rulează install.sh
3. După ce termină, raportează-mi ce MCP-uri au fost adăugate și câți agenți s-au copiat
```

Ce va face Claude Code:
- Clonează repo-ul
- Rulează scriptul care adaugă Playwright și Context7 ca MCP servers la scope user
- Copiază cei 6 agenți în `~/.claude/agents/`
- Îți va cere pe parcurs permisiune să ruleze anumite comenzi, aprobă-le

## Pasul 3. Instalează pluginul claude-mem

Pluginurile se instalează cu slash commands direct în Claude Code. Tastează (sau copiază) câte unul pe rând:

```
/plugin marketplace add thedotmack/claude-mem
```

Claude Code te va întreba să confirmi, confirmă.

```
/plugin install claude-mem@thedotmack
```

Confirmă din nou. Gata, plugin instalat.

## Pasul 4. Verifică că totul merge

Copiază promptul în Claude Code:

```
Verifică-mi setup-ul stackului Orchestrated Engineering:
- MCP-urile Playwright și Context7 sunt conectate?
- Agenții code-reviewer, code-simplifier, comment-analyzer, pr-test-analyzer, silent-failure-hunter, type-design-analyzer sunt în ~/.claude/agents/?
- Pluginul claude-mem este instalat?

Dă-mi un sumar clar la final.
```

Claude Code îți va arăta statusul fiecărui element. Dacă vezi ceva "failed", vezi secțiunea [Probleme](#probleme-frecvente).

## Pasul 5. Testează stackul

Ca să vezi că merge în practică, încearcă:

**Test agenți:**
```
Fă code review la modificările mele necommit-ate folosind agentul code-reviewer.
```

**Test Context7:**
```
Arată-mi cum fac server-side rendering în Next.js 15 folosind Context7 pentru documentație actualizată.
```

**Test Playwright:**
```
Deschide https://example.com cu Playwright și fă un screenshot pe care să-l salvezi.
```

**Test claude-mem:**
```
Ce am lucrat în sesiunile anterioare? Caută în memoria claude-mem.
```

## Update viitor când apar agenți noi

Când Dan anunță o versiune nouă a stackului, copiază în Claude Code:

```
Fă git pull în folderul orchestrated-engineering-stack și rulează din nou install.sh. Raportează ce s-a adăugat.
```

Scriptul e idempotent, nu strică ce ai deja, doar adaugă ce lipsește.

## Dezinstalare

Dacă vrei să scoți stackul:

```
Dezinstalează stackul Orchestrated Engineering:
1. Scoate MCP-urile Playwright și Context7 (claude mcp remove)
2. Șterge din ~/.claude/agents/ aceste fișiere: code-reviewer.md, code-simplifier.md, comment-analyzer.md, pr-test-analyzer.md, silent-failure-hunter.md, type-design-analyzer.md
3. Dezinstalează pluginul claude-mem cu /plugin uninstall
```

## Probleme frecvente

### `install.sh: Permission denied`

Spune Claude Code:
```
Fă install.sh executabil cu chmod +x și rulează-l din nou.
```

### MCP-urile apar "failed" sau "disconnected"

```
Verifică de ce Playwright și Context7 sunt failed. Dacă e o problemă de instalare, scoate-le și adaugă-le din nou.
```

### Vreau să văd pas cu pas ce a făcut Claude Code

```
Arată-mi ce comenzi ai rulat până acum și ce rezultat au avut.
```

### Vreau să confirm fiecare comandă înainte să ruleze

În panoul Claude Code, verifică setarea "Permission Mode" (default ar trebui să-ți ceară confirmare la comenzi destructive).

## Ajutor

Dacă ceva tot nu merge după ce ai încercat promptul de fix, scrie în grupul comunității sau pe mail la danmitrut@gmail.com. Include:

- Prompt-ul exact care a eșuat
- Ce ți-a răspuns Claude Code (screenshot sau copy-paste)
- Macul tău (cum ai făcut onboarding-ul)
