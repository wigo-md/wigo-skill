# WIGO

Work in **WIGO** from Claude: products, prices and stock, orders and customers, CRM, your websites' pages,
warehouse, purchases, reports. This plugin is the WIGO skill: instructions that teach Claude which of your ERP's
tools to use, how to change data safely, and how to keep several ERPs apart.

## What it needs

Your ERP's own connector, added to Claude: your dashboard's address followed by `/mcp`. Your ERP shows it, with a
**Copy** button, in Integrations → **AI apps (MCP)**. Claude works in your ERP only through that connector and
**as you**: with your name, within your role's rights, and the ERP records what it does.

How to connect your ERP, in English, Romanian and Russian: https://github.com/wigo-md/wigo-skill

## Install in Claude Code

```
/plugin install wigo --marketplace wigo-md/wigo-skill
```

On Claude Code older than 2.1.275: `/plugin marketplace add wigo-md/wigo-skill`, then `/plugin install wigo@wigo`.

## Your data

- Claude reads your business's records in WIGO through your ERP's connector, with your rights; they can include
  your customers' names, phone numbers and e-mails. If you allowed changes, it also writes them there.
- That data goes only to your own WIGO, through that connector, and to no other service.
- WIGO keeps what Claude changes as your business's own records, and keeps a record of every call an AI app makes.
  WIGO's privacy policy: https://www.wigo.md/en/politica-de-confidentialitate

## Safety

- The plugin runs, sends and fetches nothing: it holds only instructions (the skill), with no code, no MCP server
  and no hooks.
- Claude reaches your ERP only through the connector you add, after you sign in on your ERP's own page; your
  password never goes to Claude.
- Leave **Also make changes on your behalf** unticked when you only want answers.

## License

MIT, © 2026 WIPPO IT.
