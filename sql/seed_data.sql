-- 1. التجار (Customers)
INSERT INTO customers (company_or_name, phone, email) VALUES
('Nile Fashion Store', '01011112222', 'orders@nilefashion.eg'),
('Cairo Tech Hub', '01033334444', 'logistics@cairotech.eg'),
('Alex Home Decor', '01255556666', 'sales@alexdecor.eg');

-- 2. المخازن (Hubs)
INSERT INTO hubs (hub_name, city, address) VALUES
('Cairo Central Hub', 'Cairo', 'Nasr City Industrial Zone'),
('New Cairo Hub', 'Cairo', '5th Settlement, South 90'),
('Alexandria Hub', 'Alexandria', 'Smouha Main Road');

-- 3. المناديب (Couriers)
INSERT INTO couriers (hub_id, full_name, phone, vehicle_type, is_active) VALUES
(1, 'Ahmed Samir', '01110002000', 'Motorcycle', TRUE),
(2, 'Mahmoud Hassan', '01120003000', 'Van', TRUE),
(3, 'Karim Adel', '01130004000', 'Motorcycle', TRUE);

-- 4. الشحنات (Shipments)
INSERT INTO shipments (
    tracking_number, customer_id, origin_hub_id, destination_hub_id, courier_id,
    receiver_name, receiver_phone, receiver_address, current_status, shipping_fee, cod_amount, delivered_at
) VALUES
('TRK-1001', 1, 1, 2, 2, 'Mona Ali', '01511119999', 'Tagamoa 5, District 3', 'delivered', 55.00, 1200.00, '2026-12-18 14:30:00'),
('TRK-1002', 2, 1, 3, 3, 'Youssef Tarek', '01288887777', 'Sidi Gaber, Alex', 'out_for_delivery', 75.00, 4500.00, NULL),
('TRK-1003', 3, 3, 1, 1, 'Salma Nabil', '01099998888', 'Maadi, St 9', 'in_transit', 65.00, 850.00, NULL);

-- 5. سجل حركة الشحنات (Tracking Events)
INSERT INTO tracking_events (shipment_id, hub_id, status, notes, event_time) VALUES
(1, 1, 'picked_up', 'Collected from merchant', '2026-12-17 10:00:00'),
(1, 2, 'arrived_at_hub', 'Sorted at New Cairo Hub', '2026-12-18 08:30:00'),
(1, 2, 'delivered', 'Delivered and COD collected', '2026-12-18 14:30:00'),
(2, 1, 'picked_up', 'Collected from Cairo Tech Hub', '2026-12-18 11:00:00'),
(2, 3, 'out_for_delivery', 'Assigned to Karim Adel', '2026-12-19 09:00:00'),
(3, 3, 'picked_up', 'Collected from Alex Home Decor', '2026-12-19 08:00:00');

-- 6. تحصيل وتسوية الكاش (COD Payments)
INSERT INTO cod_payments (shipment_id, amount_collected, payment_method, settlement_status, collected_at) VALUES
(1, 1200.00, 'cash', 'settled_to_merchant', '2026-12-18 14:35:00'),
(2, 0.00, 'cash', 'pending', '2026-12-19 09:00:00');
