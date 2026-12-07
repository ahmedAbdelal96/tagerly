# Example verification fixtures (not owner policy)

Use approved rules only. This sample assumes owned stock, no tax, no opening amounts, no discounts, and cash outflow allowed from a funded opening cash balance of 100,000 EGP. All amounts below EGP for readability; test minor units.

- Buy 100 at 400 on account: stock quantity 100, stock value 40,000, supplier payable 40,000; cash unchanged. Pay supplier 10,000: payable 30,000, cash 90,000, stock unchanged, no operating expense.
- Buy another 100 at 500: quantity 200, value 90,000, payable 80,000. Latest purchase price 500, independent of costing.
- If MWA explicitly approved: sell 80 at 600, paid 20,000: revenue 48,000, cost 36,000, gross profit 12,000, stock 120/value 54,000, receivable 28,000, cash 110,000. If FIFO approved instead: COGS 32,000, value 58,000, gross profit 16,000. Do not implement both as speculative runtime modes.
- Collect 8,000: receivable 20,000, cash 118,000, revenue and gross profit unchanged. Check signed balances and journal conservation according to adopted design.
- Count actual 118 vs expected 120: snapshot difference -2; no financial/stock change until approved adjustment. Test stale count after a subsequent sale. Valuation/liability require Q-06.
- Purchase 100 paid units at 400, 3 identical bonus units, invoice discount 700: received 103; net cost 39,300, quoted last price 400; effective acquisition cost is 39,300/103 before carrying-cost rounding/allocation. Test exact aggregate and final depletion, not 381.55 rounded repeatedly. Policy for multi-product discount allocation must be approved.
- Carton 12 at 108: original quote 108/carton, normalized equivalent 9/piece; a free carton must not overwrite paid price. Preserve conversion at historical posting time.
- Multi-line purchase shares one operation ID with unique line IDs. Retry with same payload yields same document and no new stock/cash. Retry with changed quantity rejects. Inject error after intermediate writes; verify every effect rolled back.

Add approved returns, later rebate, prior-date correction and negative-cash/advance fixtures only after relevant decisions close. Use independently calculated expected amounts and report gated scenarios explicitly.
