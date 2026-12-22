# WIGO for AI apps

[Română](README.ro.md) · [Русский](README.ru.md)

Ask Claude or ChatGPT about your business and let it work in **WIGO**: products, prices and stock, orders
and customers, CRM, your websites' pages, warehouse, purchases, reports. The AI works **as you**: with your name,
only within your role's rights, and the ERP records what it does. You can connect **several ERPs** at once.

Two parts, both free:

1. **The connection** (required): your ERP's own connector, added to your AI app. Your ERP signs you in on its own
   page; your password never goes to the AI app.
2. **The skill** (recommended): instructions that teach the AI how to work well in WIGO: which tool to use,
   how to change data safely, how to keep several ERPs apart.

## What you need

- Your ERP's **connector address**: your dashboard's address followed by `/mcp`, for example
  `https://dash.example.com/mcp`. Your ERP shows it, with a **Copy** button, in Integrations → **AI apps (MCP)**.
- In your ERP: the **AI apps (MCP)** module turned on by its administrator, and a role allowed to connect AI apps.
- Claude (Free, Pro, Max, Ultra, Team, Enterprise) or ChatGPT Business, Enterprise or Edu, on the web (the plans
  OpenAI names for custom MCP servers).

## 1. Connect your ERP

The menus of Claude and ChatGPT are named here as their help pages give them (December 2026).

### Claude (claude.ai, Claude Desktop)

Your ERP's page **AI apps (MCP)** has a button **Add to Claude**: it opens step 1's window with the ERP's name and
address filled in. By hand:

1. Open **claude.ai/customize/connectors** (in Claude's new layout: **Plugins** → **Connectors**), click **+ Add**,
   then **Add custom connector**.
2. Paste your connector address and click **Continue**.
3. Check the name (your ERP's, for example "ERP Example"); sign-in method **OAuth**, with **Claude's OAuth client
   (CIMD)** (older windows: **Sign in now**, **Use Claude's published identity**). Click **Add**.
4. Click **Connect** if Claude shows it. Your ERP's page opens: sign in, confirm it is you, tick **Also make changes
   on your behalf** only if you want it to change data, and press **Allow**.
5. In a chat: **+** (lower left) → **Connectors** (new layout: **Plugins** → **Connectors**), and turn it on.

Free plans allow one custom connector. On Team and Enterprise an owner adds it once in **Organization settings →
Connectors** (**Add** → **Custom** → **Web**); then everyone finds it among the connectors (label **Custom**) and
clicks **Connect**. Claude Code signed in with the same account gets the connector too.

### ChatGPT

On ChatGPT Business, Enterprise and Edu, on the web. On Business only admins and owners add a custom MCP server; on
Enterprise and Edu also the members given **Create plugins with MCPs**.

1. Open **chatgpt.com/plugins**, click **+**, then **Add custom MCP server**.
2. Name it after your ERP, paste your connector address as **Server URL**, **Authentication**: **OAuth**.
3. Tick **I understand and want to continue** and click **Create as a plugin**.
4. Install it: open it among your own plugins (chatgpt.com/plugins?view=personal) and click **+**. When ChatGPT asks
   you to connect it (at the install or the first use), your ERP's page opens: sign in, confirm it is you, tick
   **Also make changes on your behalf** if you want it to change data, press **Allow**.
5. In a chat: type **@** and choose it (**Work**, if ChatGPT offers Chat and Work).

By default ChatGPT asks you to confirm a change before it is made (you may let it remember your answer for a tool in
a conversation). A workspace admin can add it for everyone: **admin.openai.com** → **Plugins** → **Add** → **Create
MCP plugin**, then **I understand and want to continue** and **Create**.

### Claude Code

```
claude mcp add --scope user --transport http erp-example https://dash.example.com/mcp
```

`--scope user`: in every project of yours. Then `/mcp` in Claude Code, choose `erp-example`, **Authenticate** (or
`claude mcp login erp-example` in the terminal). Already connected in claude.ai with the same account? Claude Code
loads it by itself.

### Several ERPs

Add one connector per ERP, each with its own address and name: "ERP Example" (`https://dash.example.com/mcp`),
"ERP Example 2" (`https://dash.example2.com/mcp`). Each signs in on its own ERP and is disconnected on its own. The
AI tells you which ERP each answer comes from, and never mixes them unless you ask.

## 2. Install the skill

Download **wigo.md** (the skill in one file) from this repository's [Releases](../../releases), or
**wigo.zip** for ChatGPT, then:

- **Claude** (claude.ai, Claude Desktop): turn on **Settings → Capabilities → Code execution and file creation**
  (**Create and edit files** in the updated layout; skills need it), open **Plugins** in the sidebar (or
  **claude.ai/plugins**), click **Add**, then **Upload plugin** (or **Upload skill**), and choose `wigo.md`. In
  the older layout: **Customize → Skills → + → + Create skill → Upload a skill**. On Team and Enterprise an owner
  first allows code execution and Skills (**Organization settings → Plugins & skills**, tab **Policy**).
- **ChatGPT** (Business, Enterprise, Healthcare, Edu): **Plugins** in the sidebar → the **Skills** tab → **Add** →
  **Upload from your computer**, `wigo.zip`.
- **Claude Code**:
  ```
  /plugin marketplace add wigo-md/wigo-skill
  /plugin install wigo@wigo
  ```
- **Other AI agents** that read `SKILL.md` skills (Codex, Cursor, Gemini CLI, GitHub Copilot…):
  ```
  npx skills add wigo-md/wigo-skill
  ```

## What the AI can and cannot do

It can do what you can do in your dashboard, within your role: read and, if you allowed it when connecting, change
products, orders, customers, pages and the rest. Before each change it tells you what will change.

Before telling you how something is done, it looks in your ERP's knowledge base: WIGO's guides and your business's
own articles, the same ones the ERP's assistant WiGO reads. If your role may write the knowledge base and you allowed
changes, it can also save an article for you, after showing you the whole text and getting your yes; each save is
kept as a version, with the app's name.

It can never, whatever your role: sign in for you or change passwords, 2FA and sessions; manage users, roles and
rights; see secret values; turn modules on or off; move money (refunds, captures, voids); manage the AI
connections; change WIGO's guides or a locked article, or delete an article. You do these in your dashboard.

## Disconnect

In your ERP: Integrations → **AI apps (MCP)** → the app → **Disconnect**: it loses its access at once. A connection also
ends by itself after 90 days, and when your password changes or your sessions are closed.

## Safety

- Type your password only on your ERP's own page, never in the chat.
- The AI acts with your rights: leave **Also make changes on your behalf** unticked when you only want answers.
- Your ERP keeps a record of every call an AI app makes.
- The plugin itself runs, sends and fetches nothing: it holds only instructions (the skill), with no code, no MCP
  server and no hooks. The AI app reaches your ERP only through the connector you add in step 1.

## For maintainers

Claude's plugin is the folder `plugins/wigo/`: its manifest and icon in `.claude-plugin/`, the skill in
`skills/wigo/` (`SKILL.md` and `references/`), a short `README.md` and the `LICENSE`. That folder is what goes to
Claude's plugin directory, so it holds nothing else: the directory refuses scripts and other restricted files from
an organization that isn't Verified. At the root: the marketplace for Claude Code (`.claude-plugin/marketplace.json`),
OpenAI's manifest (`openai/plugin.json`), `skills.sh.json` (where `npx skills` finds the skill) and the build.

`scripts/build.sh` builds `dist/wigo.md` (the skill in one file: `SKILL.md` with its references as annexes),
`dist/wigo.zip` (the folder `wigo/` at the top of the archive) and `dist/wigo-openai-plugin.zip` (the plugin for
OpenAI's directory: `openai/plugin.json` as `plugin.json` at its root, `skills/wigo/`, `assets/icon.png`). It
first checks that `plugins/wigo/.claude-plugin/plugin.json`, `openai/plugin.json` and the skill's front matter
carry the same version, and that `plugins/wigo/` holds only the files listed above. A tag `v*` builds the three
and attaches them to the tag's release (`.github/workflows/release.yml`).

## License

MIT, © 2026 WIPPO IT.
