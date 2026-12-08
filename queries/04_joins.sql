-- INNER JOIN: мүлік пен мекенжай
SELECT p.property_id,p.title,a.city,a.district
FROM properties p INNER JOIN property_addresses a USING(property_id);

-- LEFT JOIN: барлық мүлік, хабарландыруы болмаса да
SELECT p.property_id,p.title,l.listing_id,l.status
FROM properties p LEFT JOIN listings l USING(property_id);

-- RIGHT JOIN: агентке байланысқан хабарландырулар
SELECT a.agent_id,a.full_name,l.listing_id,l.price
FROM listings l RIGHT JOIN agents a USING(agent_id);

-- FULL OUTER JOIN: сатушылар мен мүлік байланысы
SELECT s.seller_id,s.full_name,p.property_id,p.title
FROM sellers s FULL OUTER JOIN properties p USING(seller_id);

-- 3+ кесте: мүлік, мекенжай, түр
SELECT p.property_id,p.title,pt.type_name,pa.city,p.area_sqm
FROM properties p
JOIN property_types pt USING(property_type_id)
JOIN property_addresses pa USING(property_id);

-- 4 кесте: мәміле, хабарландыру, агент, филиал
SELECT d.deal_id,d.deal_amount,d.status,a.full_name,b.branch_name
FROM deals d
JOIN listings l USING(listing_id)
JOIN agents a USING(agent_id)
JOIN branches b USING(branch_id);

-- 4 кесте: төлем, мәміле, сатып алушы, сатушы
SELECT pay.payment_id,pay.amount,d.contract_number,bu.full_name AS buyer_name,se.full_name AS seller_name
FROM payments pay
JOIN deals d USING(deal_id)
JOIN deal_participants dp USING(deal_id)
LEFT JOIN buyers bu ON dp.buyer_id=bu.buyer_id
LEFT JOIN sellers se ON dp.seller_id=se.seller_id
ORDER BY pay.payment_id
LIMIT 30;

-- UNION: сату және жалға беру хабарландыруларының ортақ тізімі
SELECT listing_id,listing_type,price FROM listings WHERE listing_type='sale'
UNION
SELECT listing_id,listing_type,price FROM listings WHERE listing_type='rent';

-- Кездесулер мен клиенттер
SELECT v.appointment_id,v.appointment_at,v.status,bu.full_name,ag.full_name AS agent_name
FROM viewing_appointments v
JOIN buyers bu USING(buyer_id)
JOIN agents ag USING(agent_id);
