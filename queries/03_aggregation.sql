-- 1. Нысандар саны
SELECT COUNT(*) AS property_count FROM properties;

-- 2. Барлық мәміле сомасы
SELECT SUM(deal_amount) AS total_deal_amount FROM deals WHERE status='completed';

-- 3. Орташа мүлік ауданы
SELECT ROUND(AVG(area_sqm),2) AS average_area FROM properties;

-- 4. Ең төмен және ең жоғары хабарландыру бағасы
SELECT MIN(price) AS min_price, MAX(price) AS max_price FROM listings;

-- 5. Қала бойынша нысан саны
SELECT city,COUNT(*) AS property_count
FROM property_addresses GROUP BY city ORDER BY property_count DESC;

-- 6. Мәміле түрі бойынша орташа сома (GROUP BY)
SELECT deal_type,ROUND(AVG(deal_amount),2) AS avg_amount
FROM deals GROUP BY deal_type;

-- 7. Кемінде 10 мәмілесі бар агенттер (HAVING)
SELECT agent_id,COUNT(*) AS deals_count
FROM deals GROUP BY agent_id HAVING COUNT(*) >= 10;

-- 8. WHERE + GROUP BY + HAVING
SELECT agent_id,COUNT(*) AS completed_deals,SUM(deal_amount) AS revenue
FROM deals
WHERE status='completed' AND deal_date >= DATE '2025-01-01'
GROUP BY agent_id
HAVING COUNT(*) >= 3
ORDER BY revenue DESC;

-- 9. Төлем әдісі бойынша жиынтық төлем
SELECT payment_method,SUM(amount) AS total_paid
FROM payments WHERE payment_status='paid'
GROUP BY payment_method HAVING SUM(amount)>0;

-- 10. Филиал бойынша агенттердің орташа рейтингі
SELECT b.branch_name,ROUND(AVG(a.rating),2) AS avg_rating
FROM branches b JOIN agents a USING(branch_id)
GROUP BY b.branch_id,b.branch_name
HAVING COUNT(a.agent_id)>=1;
