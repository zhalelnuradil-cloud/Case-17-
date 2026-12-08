-- 1. Шаршы метрдің орташа бағасы (сатылым хабарландырулары)
SELECT a.city,ROUND(AVG(l.price/p.area_sqm),2) AS avg_price_per_sqm
FROM listings l
JOIN properties p USING(property_id)
JOIN property_addresses a USING(property_id)
WHERE l.listing_type='sale' AND l.status IN ('active','reserved')
GROUP BY a.city ORDER BY avg_price_per_sqm DESC;

-- 2. Ең өнімді риелторлар
SELECT ag.agent_id,ag.full_name,COUNT(d.deal_id) AS completed_deals,
       COALESCE(SUM(d.deal_amount),0) AS total_sales
FROM agents ag
LEFT JOIN deals d ON d.agent_id=ag.agent_id AND d.status='completed'
GROUP BY ag.agent_id,ag.full_name
ORDER BY completed_deals DESC,total_sales DESC
LIMIT 10;

-- 3. Нарықта ұзақ тұрған белсенді объектілер (есеп күні: 2026-12-08)
SELECT l.listing_id,p.title,a.city,l.listed_at,
       DATE '2026-12-08'-l.listed_at AS days_on_market,l.price
FROM listings l
JOIN properties p USING(property_id)
JOIN property_addresses a USING(property_id)
WHERE l.status='active' AND l.listed_at <= DATE '2026-12-08'-90
ORDER BY days_on_market DESC;

-- 4. Қала бойынша белсенді ұсыныстар
SELECT a.city,COUNT(*) AS active_listings
FROM listings l JOIN properties p USING(property_id)
JOIN property_addresses a USING(property_id)
WHERE l.status='active'
GROUP BY a.city ORDER BY active_listings DESC;

-- 5. Агенттердің комиссия кірісі
SELECT ag.full_name,SUM(c.commission_amount) AS commission_total
FROM agents ag JOIN commissions c USING(agent_id)
JOIN deals d USING(deal_id)
WHERE d.status='completed'
GROUP BY ag.agent_id,ag.full_name
ORDER BY commission_total DESC;

-- 6. Төленбеген комиссиялар
SELECT c.commission_id,c.deal_id,a.full_name,c.commission_amount
FROM commissions c JOIN agents a USING(agent_id)
WHERE c.paid_status='unpaid'
ORDER BY c.commission_amount DESC;

-- 7. Төлем мәртебелері
SELECT payment_status,COUNT(*) AS payment_count,SUM(amount) AS amount_total
FROM payments GROUP BY payment_status;

-- 8. Қарау кездесулерінің конверсиясы
SELECT status,COUNT(*) AS appointments
FROM viewing_appointments GROUP BY status ORDER BY appointments DESC;

-- 9. Ең көп сұраныс болған мүлік түрлері
SELECT pt.type_name,COUNT(v.appointment_id) AS viewings
FROM property_types pt
JOIN properties p USING(property_type_id)
JOIN listings l USING(property_id)
LEFT JOIN viewing_appointments v USING(listing_id)
GROUP BY pt.property_type_id,pt.type_name
ORDER BY viewings DESC;

-- 10. Қорытынды KPI: мәміле саны, түсім, орташа мәміле
SELECT COUNT(*) FILTER (WHERE status='completed') AS completed_deals,
       COALESCE(SUM(deal_amount) FILTER (WHERE status='completed'),0) AS completed_revenue,
       ROUND(AVG(deal_amount) FILTER (WHERE status='completed'),2) AS average_deal
FROM deals;
