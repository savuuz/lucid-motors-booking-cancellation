# Lucid Motors — Booking Cancellation Portal

## Overview
A Salesforce LWC component that handles the complete 
booking cancellation flow for Lucid Motors Middle East.

Built as a demonstration of LWC async/await integration 
patterns calling multiple downstream systems.

---

## Business Flow
```
Customer cancels booking
        ↓
LWC calls Apex (async/await)
        ↓
System 1 — Payment Gateway API (Process Refund)
        ↓
System 2 — Inventory Management API (Release Vehicle)
        ↓
LWC updates with confirmation
```

---

## What This Demonstrates

- LWC async/await pattern for calling Apex
- Sequential HTTP callouts to multiple external systems
- Named Credentials for secure endpoint management
- Error handling with try/catch/finally
- Real time UI updates after API responses
- Loading states and user feedback

---

## Tech Stack

- Salesforce LWC (Lightning Web Components)
- Apex HTTP Callouts
- Named Credentials
- JSONPlaceholder API (mock for Payment + Inventory systems)

---

## In Production

| Demo | Production Equivalent |
|---|---|
| JSONPlaceholder /posts | Payment Gateway (Checkout.com / Stripe) |
| JSONPlaceholder /users | Vehicle Inventory ERP (SAP / Oracle) |

---

## Component Features

- Cancel booking by Booking ID
- Process customer refund — SAR amount + reference number
- Release vehicle back to available inventory
- Timestamp of cancellation
- Full error handling

---

## Console Log Flow
```
🚀 STEP 1 — Cancellation Initiated
📡 STEP 2 — Calling Apex Controller (async/await)
💳 System 1: Payment API called
🚗 System 2: Inventory API called
⏳ Awaiting response...
✅ STEP 3 — Response Received
💳 STEP 4 — Refund Details Extracted
🚗 STEP 5 — Inventory Updated
🎉 STEP 6 — LWC Updated Successfully
🏁 Process Complete
```

---

## Author
Savad — Salesforce Developer | 7 Years Experience | EY
