# Expected outputs

## Example (not a sample message)

Customer: Corner Café Received: Sunday 2026-12-06 08:30 Message: "3 kg Guatemala for Monday" Expected order: { "customer": "Corner Café", "delivery\_date": "2026-12-07", "items": \[ { "sku": "GUA-ANT-1K", "quantity": 3 } \], "needs\_clarification": false, "questions": \[\], "notes": "" } Why this is correct: 3 kg \= three 1 kg bags, which meets the 3-bag minimum. Received before 14:00, so Monday, the next delivery day, is allowed.

## Case 1: clean

`{ "id": "S1", "customer": "Café Lior", "channel": "whatsapp", "received_at": "2026-12-06T09:12",`

`"message": "Hi Dana, for Tuesday please: 6 kg house espresso and 2 kg Colombia. Thanks!" }`

&nbsp;

Sample ID: 1

Expected order: cafe lior, house espresso 1 kg, quantity 6, and colombia huila, quantity 2\.&nbsp;

Why this is correct: the customer mentioned everything correctly from the catalog, and we can sell on tuesday.

## Case 2: ambiguous

`"id": "S2", "customer": "Office Hub", "channel": "email", "received_at": "2026-12-06T10:05",`

`"message": "Same as usual but double the Ethiopian this week." }`

&nbsp;

Sample ID:2

&nbsp;Expected order: usual plus an extra Ethiopian.

&nbsp;Question to the customer: what are you usually ordering? When do you want to get it?

&nbsp;Why this is correct:&nbsp;

## Case 3: out of catalog

`{ "id": "S3", "customer": "Nook Bakery", "channel": "whatsapp", "received_at": "2026-12-06T11:40",`

`"message": "Can we get 4 bags of the Kenyan you had last month + 3 espresso" },`

&nbsp;

Sample ID:3

Expected order:&nbsp;

&nbsp;Question to the customer: we don’t have Kenyan coffee, would you like to order other type of coffee?

Why this is correct: we don’t have Kenyan on the catalog.