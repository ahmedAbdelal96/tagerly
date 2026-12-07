---
name: tagerly-mobile-ux
description: "Use when designing or reviewing Tagerly mobile flows, Arabic labels, quick-entry forms, navigation, accessibility and field usability for traders."
---

# Mobile field UX

Read the relevant `USER_FLOWS.md`, `UX_SCREEN_SPECIFICATIONS.md`, `BUSINESS_REQUIREMENTS.md` and design system. Inspect Stitch only for visual cues. This skill guides authorized design and UI tasks; it does not authorize UI edits in backend phases.

- Design for a busy trader with basic literacy, one hand, small economical Android phone, outdoor light and no connection. Optimize time to finish the transaction, not number of screens alone. Show one clear primary action; avoid dense desktop tables, mandatory wizards or ERP terminology.
- Product simplicity is a mandatory acceptance criterion, not a design preference. The user is a field sales representative, not an accountant: minimize taps and typing, automatically populate known values, use sensible defaults and clear natural Egyptian Arabic, and make the app independently usable without training.
- Purchase is one save; automatic stock receipt and supplier/cash effects. Sale is one save; stock, balance, money and cost update together. Collections/payments/returns/expenses likewise. Never invent a manual posting or loading stage. Count capture is distinct from approving a discrepancy adjustment because review is a real business need.
- Select party quickly, offer recent/common options, quick-add and saved defaults. Price list selected at invoice start; propose last purchase price for matching unit, never average cost as the input price. Direct editable quantities, numeric keyboard, optional discount/note collapsed. Show gross/net, paid, invoice remainder and previous balance separately. No retyping code/date/store. Keep actual entered values on validation or save failure.
- Use natural Arabic from localization resources: `بيع جديد`، `شراء جديد`، `تحصيل فلوس`، `دفع للمورد`، `البضاعة`، `عليه` / `له عندك`، `جرد البضاعة`، `لسه متجردش`. Use `المورد` and customizable inventory location name, not hard-coded factory/truck or sacks. Avoid misleading labels: cash balance is not profit, missing count is not zero, invoice remainder is not the total customer debt.
- Format Arabic/Western numeric entry consistently using existing parser; display amounts with currency and readable grouping; isolate directional codes/phones without breaking screen-reader semantics. Error copy identifies issue and next action; no raw exception or SQL text.
- Show relevant recent period by default with today/month/custom/all-history filters. Search full eligible dataset, not currently loaded rows. Stable order, lazy bounded pages, keep filter/scroll on return, clear no-results vs no-data vs error. Do not force scrolling years to reach an old invoice or require annual reset. Keep current balances separate from selected period balances.
- Show immediate input response; while saving, disable duplicate submit and show progress without implying success. Only committed results may show saved state. Preserve draft on failed/unknown result; resolve operation status before retry. Confirm only destructive/irreversible or meaningful corrective actions; routine save needs no extra confirmation.
- Keep advanced accounting and valuation internal. Presentation-facing flows show only practical task-oriented values, such as one latest valid commercial purchase price when needed; never ask users to choose or interpret costing, COGS, journal or valuation details the system can calculate.

## Review deliverable
For each changed flow record required fields, defaults, taps from a defined starting point, optional actions, validation/retry behavior, accessibility, narrow-screen behavior and one improvement over current flow if justified. Explicitly accept or reject the Product Simplicity criterion for minimum taps/typing, automation, defaults, Egyptian Arabic and no accounting training. Test with a realistic field scenario; timing/taps are estimates until observed. Do not infer accounting decisions from UX mockups.
