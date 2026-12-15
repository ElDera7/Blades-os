-- Migration 016: Fresh start purge of all test/operational data
-- Keeps users, sessions, settings, ranches, storage locations, HACCP checklists, and the 29 active products intact.

TRUNCATE TABLE
  refund_items,
  refunds,
  order_payments,
  order_items,
  orders,
  pos_held,
  till_sessions,
  stock_count_lines,
  stock_counts,
  stock_adjustments,
  stock_movements,
  stock_lots,
  stock,
  po_receipts,
  purchase_order_lines,
  purchase_orders,
  supplier_entries,
  suppliers,
  processing_batches,
  livestock,
  birthday_greetings,
  email_sends,
  customers,
  content_posts,
  content_calendar,
  campaigns,
  temperature_logs,
  haccp_runs,
  payment_reconciliations,
  audit_log
RESTART IDENTITY;

-- Remove old deactivated legacy SKUs so only the clean active 29-item catalogue remains
DELETE FROM products WHERE active = FALSE;

-- Reset operational code counters so new shop records start cleanly from 1
SELECT setval('livestock_code_seq', 1, false);
SELECT setval('batch_code_seq', 1, false);
SELECT setval('customer_code_seq', 1, false);
SELECT setval('order_code_seq', 1, false);
SELECT setval('adjustment_code_seq', 1, false);
SELECT setval('refund_code_seq', 1, false);
SELECT setval('po_code_seq', 1, false);
SELECT setval('count_code_seq', 1, false);
SELECT setval('till_code_seq', 1, false);

INSERT INTO audit_log (action, detail) VALUES ('System purged for fresh start', 'Cleared test orders, stock, tills, and logs; kept 29 products, cold rooms, and admin account');
