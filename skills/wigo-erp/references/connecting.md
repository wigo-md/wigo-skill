# Connecting a WIGO ERP to an AI app

Use this to guide the person; never ask for their password or a code in the chat. They sign in on their own ERP's
page, which the AI app opens for them.

## Before: what they need

- **The connector's address**: their ERP's dashboard address followed by `/mcp`, for example
  `https://dash.example.com/mcp`. The ERP shows it, with a Copy button, in Integrations → **AI apps (MCP)** (in
  Romanian Integrări → **Aplicații AI (MCP)**).
- **The AI connection turned on** in that ERP (module `mcp`, by its administrator) and **a role allowed to connect
  AI apps** (the right "AI apps (MCP)" on the roles page). Without them the page is missing or says so.
- **An AI app the ERP accepts**: Claude (claude.ai, Claude Desktop, Claude Code) and ChatGPT. Apps that run on the
  person's computer and sign in through a local address may work too.

The menus below are named as the apps' help pages gave them in December 2026; if the person sees other names, follow
the app's own screen.

## Claude (claude.ai, Claude Desktop)

Free (one custom connector), Pro, Max and Ultra plans. The ERP's page **AI apps (MCP)** has a button **Add to
Claude** that opens step 1's window with the ERP's name and address filled in; by hand:

1. Open **claude.ai/customize/connectors** (in Claude's new layout: **Plugins** → **Connectors**), click **+ Add**,
   then **Add custom connector**.
2. Paste the connector's address (`https://dash.example.com/mcp`) and click **Continue**.
3. Check the name Claude filled in, or name it after the ERP (for example "ERP Example"). Sign-in method: **OAuth**,
   with **Claude's OAuth client (CIMD)** (older windows: **Sign in now**, **Use Claude's published identity**).
   Click **Add**.
4. Click **Connect** if Claude shows it: the ERP's page opens. Sign in if asked, confirm it is you (password or
   second step), tick **Also make changes on your behalf** only to let the app change data, and press **Allow**.
5. In a chat: **+** (lower left) → **Connectors** (new layout: **Plugins** → **Connectors**), and turn it on.

Team and Enterprise: an owner adds it in **Organization settings → Connectors** (**Add** → **Custom** → **Web**,
the same address); then each person finds it among the connectors (label **Custom**) and clicks **Connect**. A
connector added in claude.ai also loads in Claude Code signed in with the same account.

## ChatGPT

On the web, on ChatGPT Business, Enterprise and Edu (the plans OpenAI names for custom MCP servers). On Business
only admins and owners add one; on Enterprise and Edu also members given **Create plugins with MCPs**.

1. Open **chatgpt.com/plugins**, click **+**, then **Add custom MCP server**.
2. Name it after the ERP, paste the connector's address as the **Server URL**, **Authentication**: **OAuth**.
3. Tick **I understand and want to continue** and click **Create as a plugin**.
4. Install it: open it among the person's own plugins (chatgpt.com/plugins?view=personal) and click **+**. When
   ChatGPT asks to connect it (at the install or the first use), the ERP's page opens: sign in, confirm it is you,
   tick **Also make changes on your behalf** to let it change data, press **Allow**.
5. In a chat: type **@** and choose it (**Work**, if ChatGPT offers Chat and Work).

By default ChatGPT asks the person to confirm a change before it runs. A workspace admin can add it for everyone
from the admin console (**Plugins → Add → Create MCP plugin**, then **I understand and want to continue**,
**Create**).

## Claude Code

```
claude mcp add --scope user --transport http erp-example https://dash.example.com/mcp
```

`--scope user` makes it available in every project. Then in Claude Code: `/mcp`, choose `erp-example`,
**Authenticate** (or `claude mcp login erp-example` in the terminal): the browser opens the ERP's page.

## Several ERPs

One connector per ERP, each with its own address and its own name, for example "ERP Example"
(`https://dash.example.com/mcp`) and "ERP Example 2" (`https://dash.example2.com/mcp`). Each one signs in
separately, with that ERP's account, and is disconnected separately. Claude refuses the same address twice: one
connector per address is enough.

## Disconnecting

- In the ERP: Integrations → **AI apps (MCP)** → the app → **Disconnect**: it loses its access at once.
- In the AI app: remove the connector.
- A connection also ends by itself after 90 days, and at once when the person's password changes, their sessions are
  closed, or an administrator blocks or deletes the user.

## When it does not work

| What the person sees | Why | What to do |
|---|---|---|
| The ERP's page says AI apps are turned off | the module `mcp` is off in that ERP | its administrator turns it on |
| No **AI apps (MCP)** page, or the ERP's page says the role may not connect AI apps | the role lacks the right | an administrator gives the right "AI apps (MCP)" on the roles page |
| "This address may not receive codes from this ERP" | the AI app is not one the ERP accepts | use Claude or ChatGPT, or ask WIGO |
| The app cannot reach the ERP (an error before any sign-in page) | the ERP's address is closed to outside servers (a firewall or an address allowlist) | its administrator lets the AI app's servers reach `/mcp`, `/.well-known/` and `/api/mcp/oauth/` |
| **Allow** asks for the password again | a check that it is really the person | normal: type it on the ERP's page, never in the chat |
| The tools are gone after a while | the connection ended (90 days, password changed, disconnected) | connect again |
