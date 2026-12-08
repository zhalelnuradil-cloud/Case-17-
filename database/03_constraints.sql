-- Қосымша өнімділік индекстері (кестелік шектеулер 01_create_tables.sql ішінде).
CREATE INDEX idx_properties_seller ON properties(seller_id);
CREATE INDEX idx_properties_type ON properties(property_type_id);
CREATE INDEX idx_addresses_city ON property_addresses(city);
CREATE INDEX idx_listings_status_price ON listings(status, price);
CREATE INDEX idx_appointments_date ON viewing_appointments(appointment_at);
CREATE INDEX idx_deals_date_status ON deals(deal_date, status);
CREATE INDEX idx_payments_deal ON payments(deal_id);
CREATE INDEX idx_commissions_agent ON commissions(agent_id);
CREATE INDEX idx_reviews_agent_rating ON reviews(agent_id, rating);

-- Деректер санының қысқаша тексерісі
SELECT 'sellers' AS table_name, COUNT(*) AS row_count FROM sellers
UNION ALL SELECT 'buyers', COUNT(*) FROM buyers
UNION ALL SELECT 'properties', COUNT(*) FROM properties
UNION ALL SELECT 'listings', COUNT(*) FROM listings
UNION ALL SELECT 'deals', COUNT(*) FROM deals
UNION ALL SELECT 'payments', COUNT(*) FROM payments;
