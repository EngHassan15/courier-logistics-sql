-- 1. عرض ملخص الشحنات المفتوحة والمأخرة
CREATE OR REPLACE VIEW vw_active_shipments AS
SELECT
    s.tracking_number,
    c.company_or_name AS merchant,
    oh.hub_name AS origin_hub,
    dh.hub_name AS destination_hub,
    COALESCE(cr.full_name, 'Unassigned') AS courier_name,
    s.current_status,
    s.cod_amount,
    s.created_at
FROM shipments s
JOIN customers c ON s.customer_id = c.customer_id
JOIN hubs oh ON s.origin_hub_id = oh.hub_id
JOIN hubs dh ON s.destination_hub_id = dh.hub_id
LEFT JOIN couriers cr ON s.courier_id = cr.courier_id
WHERE s.current_status NOT IN ('delivered', 'returned');

-- 2. عرض تسوية الكاش (COD Reconciliation) لكل تاجر
CREATE OR REPLACE VIEW vw_merchant_cod_summary AS
SELECT
    c.customer_id,
    c.company_or_name AS merchant,
    COUNT(s.shipment_id) AS total_shipments,
    SUM(s.cod_amount) AS total_expected_cod,
    SUM(COALESCE(p.amount_collected, 0)) AS total_collected_cod,
    SUM(CASE WHEN p.settlement_status = 'settled_to_merchant' THEN p.amount_collected ELSE 0 END) AS settled_amount
FROM customers c
LEFT JOIN shipments s ON c.customer_id = s.customer_id
LEFT JOIN cod_payments p ON s.shipment_id = p.shipment_id
GROUP BY c.customer_id, c.company_or_name;
