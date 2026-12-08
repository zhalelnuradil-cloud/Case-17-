-- 1. Барлық мүлік нысандары
SELECT property_id, title, area_sqm, rooms FROM properties ORDER BY property_id;

-- 2. Қайталанбайтын қалалар
SELECT DISTINCT city FROM property_addresses ORDER BY city;

-- 3. Белсенді сатылым хабарландырулары
SELECT listing_id, property_id, price FROM listings
WHERE status='active' AND listing_type='sale' ORDER BY price DESC LIMIT 20;

-- 4. Барлық жалға беру хабарландырулары
SELECT listing_id, price, status FROM listings WHERE listing_type='rent';

-- 5. Қымбат нысандар
SELECT property_id, title, area_sqm FROM properties WHERE area_sqm > 120 ORDER BY area_sqm DESC;

-- 6. Соңғы тіркелген сатып алушылар
SELECT buyer_id, full_name, registered_at FROM buyers ORDER BY registered_at DESC LIMIT 15;

-- 7. Рейтингі 4.5-тен жоғары агенттер
SELECT agent_id, full_name, rating FROM agents WHERE rating >= 4.5 ORDER BY rating DESC;

-- 8. Шаршы метрі 60 пен 150 аралығындағы нысандар
SELECT property_id, title, area_sqm FROM properties WHERE area_sqm BETWEEN 60 AND 150;

-- 9. Белгілі қалалардағы нысандар
SELECT p.property_id, p.title, a.city FROM properties p
JOIN property_addresses a USING(property_id)
WHERE a.city IN ('Алматы','Астана','Шымкент');

-- 10. Нысан атауы бойынша іздеу
SELECT property_id, title FROM properties WHERE title LIKE '%нысаны 1%';

-- 11. Белсенді емес сатушылар
SELECT seller_id, full_name FROM sellers WHERE NOT is_active;

-- 12. Бағасы жоғары және сатылымға қойылған нысандар
SELECT listing_id, price FROM listings
WHERE status='active' AND listing_type='sale' AND price > 50000000
ORDER BY price DESC;
