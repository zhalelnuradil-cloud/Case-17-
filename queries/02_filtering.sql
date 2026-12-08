-- BETWEEN
SELECT * FROM listings WHERE price BETWEEN 20000000 AND 80000000;

-- IN
SELECT property_id, title FROM properties
WHERE property_type_id IN (1,2,5,9);

-- LIKE
SELECT buyer_id, full_name FROM buyers WHERE full_name LIKE 'Сатып алушы 1%';

-- AND / OR
SELECT * FROM listings
WHERE (listing_type='sale' AND price > 50000000)
   OR (listing_type='rent' AND price < 300000);

-- NOT
SELECT * FROM listings WHERE NOT status='withdrawn';

-- Көп шартты сүзу 1
SELECT p.property_id,p.title,p.area_sqm,a.city,l.price
FROM properties p
JOIN property_addresses a USING(property_id)
JOIN listings l USING(property_id)
WHERE a.city='Алматы' AND p.area_sqm BETWEEN 50 AND 150
  AND l.status='active' AND l.listing_type='sale';

-- Көп шартты сүзу 2
SELECT a.agent_id,a.full_name,a.rating,b.city
FROM agents a JOIN branches b USING(branch_id)
WHERE a.rating >= 4.2 AND a.experience_years >= 5
  AND b.city IN ('Алматы','Астана') AND a.is_active=TRUE;

-- Сұрыптау және шектеу
SELECT listing_id,price,listed_at FROM listings
WHERE status='active' ORDER BY listed_at ASC, price DESC LIMIT 25;
