# Bean & Bolt order intake POC

## Customer

Bean & Bolt Roasters is a specialty coffee roaster. It sells roasted beans wholesale to about 40 cafés, bakeries and offices, and delivers Sunday to Thursday. Dana runs operations.&nbsp;

## What this app does

The POC takes one order message and turns it into a structured order that Dana checks and approves. \-**In:** the customer name and the order message, as the customer wrote it.

**\-Out:** the order in the order format below, or a clear question to send back to the customer when the message is not enough.

**\-Not in scope:** payments, invoices, stock levels, and sending anything to customers. Dana stays in charge of what goes to the roasting team.

&nbsp;

## Data

- Catalog: catalog.json \- the 8 products. Prices are per bag, in ILS.  
- Sample messages: sample-orders.json-  six messages. Sunday 6 December 2026 is the day the messages arrive.  
- Order format:  {

&nbsp;&nbsp;"customer": "Harbor Books Café",

&nbsp;&nbsp;"delivery\_date": "2026-12-09",

&nbsp;&nbsp;"items": \[

&nbsp;&nbsp;&nbsp;&nbsp;{ "sku": "GUA-ANT-1K", "quantity": 2 },

&nbsp;&nbsp;&nbsp;&nbsp;{ "sku": "BRA-CER-1K", "quantity": 2 }

&nbsp;&nbsp;\],

&nbsp;&nbsp;"needs\_clarification": false,

&nbsp;&nbsp;"questions": \[\],

&nbsp;&nbsp;"notes": ""

}

## Rules (always apply, no judgment needed)

- An order can contain only items from the catalog, by SKU.  
- Quantities are whole bags.  
- The minimum order is 3 bags.  
- Deliveries are Sunday to Thursday. There are no deliveries on Friday or Saturday.  
- An order received before 14:00 can be delivered on the next delivery day. An order received at 14:00 or later can be delivered on the delivery day after that, at the earliest.

&nbsp;

## Judgment calls (when to decide, when to ask)

- "The usual" means the customer's standing order (below).  
- When the message does not say which bag size, ask. Do not guess.  
- When the message asks for an item that is not in the catalog, do not substitute. Ask.

&nbsp;

## Never

- no substituting, no guessed bag sizes, no Friday or saturday delivery

## Example

Message: \<harbor books cafe ordered 2 gua coffee \>  
Order:`{`

`"customer": "Harbor Books Café",`

`"delivery_date": "2026-12-09",`

`"items": [`

`{ "sku": "GUA-ANT-1K", "quantity": 2 },`

`],`

`"needs_clarification": false,`

`"questions": [],`

`"notes": ""`

`}`