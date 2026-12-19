# Courier & Logistics SQL Engine (Database Developer)

Database implementation layer on top of [`courier-logistics-erd`](https://github.com/EngHassan15/courier-logistics-erd), focusing on realistic seed data, operational/COD reporting views, and transactional stored procedures.

## Structure
- `sql/seed_data.sql`: Sample merchants, hubs, couriers, shipments, tracking events, and COD records.
- `sql/views.sql`: Reporting views (`vw_active_shipments`, `vw_merchant_cod_summary`).
- `sql/procedures.sql`: Transactional workflow (`sp_update_shipment_status`) to update status and log tracking events atomically.

## Execution Order
1. Run `schema.sql` from `courier-logistics-erd`.
2. Run `sql/seed_data.sql`.
3. Run `sql/views.sql`.
4. Run `sql/procedures.sql`.
