# Common tasks

Each recipe names the tools in order. API paths differ between areas and versions: find them with `erp_catalog` and
`erp_describe`, never from memory. With several ERPs connected, first settle which ERP (SKILL.md, "Several ERPs").

## "How do I … in the ERP?" / "How do we handle …?"

1. `kb_search` with the question's main words in Romanian ("How do I publish the site?" → `publica site`; "How do we
   take a return?" → `retur`). Few or no hits: other words, or `kb_index` (with `area` when you know it: `cms` for the
   website, `erp` for the screens).
2. `kb_read` the best article (its `key`), in the person's language when it has one (`language`).
3. Answer from it in the person's language, naming the article; give the dashboard's place it names (an article for
   WiGO may say to show a screen: tell the person where that screen is instead).
4. No article covers it: say so, then look at the ERP itself (`erp_catalog`, `erp_describe`) and say that your answer
   comes from there. If the person then explains how they do it, offer to write it down (below).

## Write down how we do something

1. `kb_search` for the topic: an article that covers it already is changed (next recipe), not repeated.
2. Draft one article per topic, at most 3 000 characters, in Romanian unless the person asks otherwise: a title as a
   question or a task ("Cum primim un retur"), a one-line summary, the steps, the words people will search for in the
   tags; a key such as `firma.retur` (lowercase, parts joined by dots).
3. Show the person the whole draft, with its key, and wait for their yes.
4. `kb_save` with `key`, `title`, `summary`, `text`, `tags` (and `area`: `cms`, `erp` or `general`); then `kb_read` it
   back and say it is saved, with its version.
5. No `kb_save` tool: the connection only reads, or the person's role may not write the base. Tell them: connect again
   with changes allowed, or ask whoever manages the ERP for the right "Baza de cunoștințe"; meanwhile give them the
   text to add themselves in the dashboard.

## Correct an article

1. `kb_read` it: check `may_change`; when false, `change` says why (WIGO's guide, locked, the connection only reads,
   the role may not) and who may change it. Tell the person; do not look for another way.
2. Show the person what changes (old → new lines) and wait for their yes.
3. `kb_save` with the same `key` and `language`, the whole new `text` and the `version` `kb_read` gave.
4. "changed meanwhile": someone saved it after you read it. `kb_read` again, show the new text with the correction,
   ask again.

## "How are sales?"

1. `get_sales` with no dates (the last 30 days), or `from`/`to` for the period asked ("this month": the 1st to today).
2. Give revenue, orders and the average order with their change, and the top products. Say the basis: orders handed
   over (`fulfilled`) unless asked about orders placed (`basis: placed`).
3. Several ERPs: one block per ERP, in its own currency; a sum only if asked, with each part shown.

## "What sold best / what is running out?"

1. Top sellers: `get_sales` (its 5 best products), or the reports area of `erp_catalog` for a longer list.
2. Stock: `search_products` (stock per product), or the warehouse area of `erp_catalog` for stock by warehouse.

## Find a product and change its price

1. `search_products` with words of its name or code; several match → show them and ask which.
2. `get_product` for its current prices (and currency).
3. `erp_catalog` with `area: product` (or `search: product update`), then `erp_describe` on the update operation.
4. Tell the person: product, price list, old → new price. Wait for their yes.
5. `erp_write` with the body `erp_describe` gave; then `get_product` again and confirm.

The old price (shown crossed out in the shop, never charged):

- Goods: `get_product` gave an `old_price` → send it again in the update, as `compare_at_price`: an update without it takes the
  old price off. To end a reduction, leave it out (or send 0) and set `unit_price` back to the full price.
- To put a product on sale: `unit_price` = the new price, `compare_at_price` = the price before. It must be above
  `unit_price`, otherwise the ERP refuses (`compare_at_price_too_low`).
- A service (`type` is `service`) has it in `service.compare_at_price` instead. An update without the `service` block
  keeps it; one with the block replaces the whole block, so send all of its fields. None is `null`, not 0. A price
  raised to or above it is refused until it is changed or taken off.

## Today's orders, one order's details

1. `list_orders` with `days: 1` (or more), newest first; `get_order` for one.
2. The customer's name or contacts are not in the quick reads: the order's link opens it in the dashboard, or the
   CRM / sales-order area of the API, within the person's rights.

## A customer's history (CRM)

1. `erp_catalog` with `area: crm` (or `search: contact find`), `erp_describe`, then `erp_read` to find the contact.
2. Their orders: the sales-order area's list operation filtered by the contact (see `erp_describe` for the filter).
3. Keep customer data inside the answer asked for.

## A website page: check and edit, then publish

1. `list_sites` → `search_pages` (words of the title or address) → `get_page`.
2. Edits and publishing go through the CMS area (`erp_catalog` with `area: cms`): describe, show the change, get the
   yes, `erp_write`.
3. `get_site` shows the changes waiting to be published and the last publication; publishing is a write: ask first.

## A change refused

- "action not permitted": the role does not allow it; tell the person, nothing else to try.
- A refusal naming sign-in, users, rights, secrets, modules, money or the AI connections: it stays the person's own;
  tell them where in the dashboard.
- A validation error: fix the body from `erp_describe` and try once more.
