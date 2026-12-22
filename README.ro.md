# WIGO pentru aplicațiile AI

[English](README.md) · [Русский](README.ru.md)

Întreabă-l pe Claude sau pe ChatGPT despre afacerea ta și lasă-l să lucreze în **WIGO**: produse, prețuri
și stocuri, comenzi și clienți, CRM, paginile site-urilor, depozit, achiziții, rapoarte. AI-ul lucrează **ca tine**:
în numele tău, numai cu drepturile rolului tău, iar ERP-ul înregistrează ce face. Poți conecta **mai multe ERP-uri**
deodată.

Două părți, ambele gratuite:

1. **Conexiunea** (obligatorie): conectorul propriu al ERP-ului tău, adăugat în aplicația AI. ERP-ul te
   autentifică pe pagina lui; parola ta nu ajunge niciodată la aplicația AI.
2. **Skill-ul** (recomandat): instrucțiuni care îl învață pe AI să lucreze bine în WIGO: ce unealtă să
   folosească, cum să schimbe datele în siguranță, cum să țină separat mai multe ERP-uri.

## De ce ai nevoie

- **Adresa conectorului** ERP-ului tău: adresa dashboard-ului urmată de `/mcp`, de exemplu
  `https://dash.example.com/mcp`. ERP-ul ți-o arată, cu butonul **Copiază**, în Integrări → **Aplicații AI (MCP)**.
- În ERP: modulul **Aplicații AI (MCP)** pornit de administratorul lui și un rol care are voie să conecteze
  aplicații AI.
- Claude (Free, Pro, Max, Ultra, Team, Enterprise) sau ChatGPT Business, Enterprise ori Edu, pe web (planurile pe
  care OpenAI le numește pentru serverele MCP proprii).

## 1. Conectează ERP-ul

Meniurile lui Claude și ChatGPT sunt în engleză; le scriem cum le dau paginile lor de ajutor (decembrie 2026).

### Claude (claude.ai, Claude Desktop)

Pagina **Aplicații AI (MCP)** din ERP are butonul **Adaugă în Claude**: deschide fereastra de la pasul 1 cu numele și
adresa ERP-ului deja completate. Manual:

1. Deschide **claude.ai/customize/connectors** (în noul aspect al lui Claude: **Plugins** → **Connectors**), apasă
   **+ Add**, apoi **Add custom connector**.
2. Lipește adresa conectorului și apasă **Continue**.
3. Verifică numele (al ERP-ului, de exemplu „ERP Example”); metoda de autentificare **OAuth**, cu **Claude's OAuth
   client (CIMD)** (în ferestrele mai vechi: **Sign in now**, **Use Claude's published identity**). Apasă **Add**.
4. Apasă **Connect**, dacă Claude îl arată. Se deschide pagina ERP-ului: autentifică-te, confirmă că ești tu, bifează
   **Să facă și modificări în numele tău** doar dacă vrei să schimbe date și apasă **Permite**.
5. Într-o conversație: **+** (stânga jos) → **Connectors** (în noul aspect: **Plugins** → **Connectors**) și
   pornește-l.

Planul Free permite un singur conector propriu. Pe Team și Enterprise, un owner îl adaugă o dată în **Organization
settings → Connectors** (**Add** → **Custom** → **Web**); apoi fiecare îl găsește printre conectori (eticheta
**Custom**) și apasă **Connect**. Claude Code, autentificat cu același cont, primește și el conectorul.

### ChatGPT

Pe ChatGPT Business, Enterprise și Edu, pe web. Pe Business doar adminii și ownerii adaugă un server MCP propriu; pe
Enterprise și Edu și membrii care au primit **Create plugins with MCPs**.

1. Deschide **chatgpt.com/plugins**, apasă **+**, apoi **Add custom MCP server**.
2. Dă-i numele ERP-ului, lipește adresa conectorului la **Server URL**, **Authentication**: **OAuth**.
3. Bifează **I understand and want to continue** și apasă **Create as a plugin**.
4. Instalează-l: deschide-l printre pluginurile tale (chatgpt.com/plugins?view=personal) și apasă **+**. Când ChatGPT
   îți cere să-l conectezi (la instalare sau la prima folosire), se deschide pagina ERP-ului: autentifică-te,
   confirmă că ești tu, bifează **Să facă și modificări în numele tău** dacă vrei să schimbe date, apasă **Permite**.
5. Într-o conversație: scrie **@** și alege-l (**Work**, dacă ChatGPT îți oferă Chat și Work).

Implicit, ChatGPT îți cere confirmarea înainte de o modificare (îi poți spune să țină minte răspunsul pentru o unealtă,
într-o conversație). Un admin de workspace îl poate adăuga pentru toți: **admin.openai.com** → **Plugins** → **Add** →
**Create MCP plugin**, apoi **I understand and want to continue** și **Create**.

### Claude Code

```
claude mcp add --scope user --transport http erp-example https://dash.example.com/mcp
```

`--scope user`: în toate proiectele tale. Apoi `/mcp` în Claude Code, alegi `erp-example`, **Authenticate** (sau
`claude mcp login erp-example` în terminal). L-ai conectat deja în claude.ai cu același cont? Claude Code îl încarcă
singur.

### Mai multe ERP-uri

Câte un conector pentru fiecare ERP, fiecare cu adresa și numele lui: „ERP Example”
(`https://dash.example.com/mcp`), „ERP Example 2” (`https://dash.example2.com/mcp`). Fiecare se autentifică pe ERP-ul
lui și se deconectează separat. AI-ul îți spune din ce ERP vine fiecare răspuns și nu le amestecă decât dacă îi ceri.

## 2. Instalează skill-ul

Descarcă din [Releases](../../releases) **wigo.md** (skill-ul într-un singur fișier) sau, pentru ChatGPT,
**wigo.zip**, apoi:

- **Claude** (claude.ai, Claude Desktop): pornește **Settings → Capabilities → Code execution and file creation**
  (**Create and edit files** în aspectul nou; skill-urile au nevoie de el), deschide **Plugins** din bara laterală
  (sau **claude.ai/plugins**), apasă **Add**, apoi **Upload plugin** (sau **Upload skill**) și alege `wigo.md`.
  În aspectul vechi: **Customize → Skills → + → + Create skill → Upload a skill**. Pe Team și Enterprise, un owner
  permite întâi execuția de cod și Skills (**Organization settings → Plugins & skills**, fila **Policy**).
- **ChatGPT** (Business, Enterprise, Healthcare, Edu): **Plugins** din bara laterală → fila **Skills** → **Add** →
  **Upload from your computer**, `wigo.zip`.
- **Claude Code**:
  ```
  /plugin marketplace add wigo-md/wigo-skill
  /plugin install wigo@wigo
  ```
- **Alți agenți AI** care citesc skill-uri `SKILL.md` (Codex, Cursor, Gemini CLI, GitHub Copilot…):
  ```
  npx skills add wigo-md/wigo-skill
  ```

## Ce poate și ce nu poate face AI-ul

Poate face ce poți face tu în dashboard, în limitele rolului tău: citește și, dacă i-ai permis la conectare,
modifică produse, comenzi, clienți, pagini și restul. Înainte de fiecare modificare îți spune ce se va schimba.

Înainte să-ți spună cum se face ceva, caută în baza de cunoștințe a ERP-ului: ghidurile WIGO și articolele firmei
tale, aceleași pe care le citește și WiGO, asistentul din ERP. Dacă rolul tău poate scrie în bază și i-ai permis
modificări, poate și salva un articol pentru tine, după ce îți arată tot textul și îi spui da; fiecare salvare
rămâne ca versiune, cu numele aplicației.

Nu poate niciodată, oricare ar fi rolul tău: să se autentifice în locul tău sau să schimbe parole, 2FA și sesiuni;
să gestioneze utilizatori, roluri și drepturi; să vadă valori secrete; să pornească sau să oprească module; să mute
bani (returnări, capturări, anulări de plăți); să gestioneze conexiunile AI; să modifice ghidurile WIGO sau un
articol blocat, ori să șteargă un articol. Pe acestea le faci tu, în dashboard.

## Deconectare

În ERP: Integrări → **Aplicații AI (MCP)** → aplicația → **Deconectează**: pierde accesul imediat. O conexiune se
încheie și singură după 90 de zile, și atunci când îți schimbi parola sau îți închizi sesiunile.

## Siguranță

- Parola o scrii doar pe pagina ERP-ului tău, niciodată în conversație.
- AI-ul lucrează cu drepturile tale: lasă nebifat **Să facă și modificări în numele tău** când vrei doar răspunsuri.
- ERP-ul păstrează evidența fiecărei acțiuni făcute de o aplicație AI.
- Pluginul în sine nu rulează, nu trimite și nu descarcă nimic: are doar instrucțiuni (skill-ul), fără cod, fără
  server MCP și fără hook-uri. Aplicația AI ajunge la ERP-ul tău doar prin conectorul pe care îl adaugi la pasul 1.

## Licență

MIT, © 2026 WIPPO IT.
