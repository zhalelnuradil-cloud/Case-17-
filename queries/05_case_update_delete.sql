-- CASE 1: баға сегменті
SELECT listing_id,price,
 CASE WHEN price >= 80000000 THEN 'Premium'
      WHEN price >= 40000000 THEN 'Standard'
      ELSE 'Affordable' END AS price_segment
FROM listings;

-- CASE 2: кездесу мәртебесін түсіндіру
SELECT appointment_id,status,
 CASE status WHEN 'completed' THEN 'Өтті'
             WHEN 'scheduled' THEN 'Жоспарланған'
             WHEN 'cancelled' THEN 'Бас тартылды'
             ELSE 'Келмеді' END AS status_kz
FROM viewing_appointments;

-- CASE 3: комиссия мөлшерлемесі
SELECT deal_id,deal_type,
 CASE WHEN deal_type='sale' THEN 3.00 ELSE 5.00 END AS commission_percent
FROM deals;

-- CASE 4: рейтинг деңгейі
SELECT agent_id,full_name,rating,
 CASE WHEN rating >= 4.7 THEN 'Жоғары'
      WHEN rating >= 4.0 THEN 'Орташа'
      ELSE 'Жақсарту қажет' END AS rating_level
FROM agents;

-- UPDATE 1
UPDATE agents SET rating=LEAST(rating+0.05,5.00) WHERE agent_id=1;

-- UPDATE 2
UPDATE listings SET status='reserved'
WHERE listing_id=2 AND status='active';

-- DELETE: тек сынақ жазбасын шартпен өшіру
INSERT INTO reviews (buyer_id,agent_id,deal_id,rating,comment_text)
VALUES (150,20,NULL,5,'Уақытша тест пікірі');
DELETE FROM reviews
WHERE buyer_id=150 AND deal_id IS NULL AND comment_text='Уақытша тест пікірі';

-- ALTER TABLE 1 және 2
ALTER TABLE properties ADD COLUMN IF NOT EXISTS energy_class VARCHAR(5);
ALTER TABLE properties ADD COLUMN IF NOT EXISTS renovated BOOLEAN NOT NULL DEFAULT FALSE;

-- DROP TABLE демонстрациясы: уақытша кесте құрып, кейін жою
CREATE TABLE IF NOT EXISTS temp_case17_demo (demo_id INTEGER PRIMARY KEY, note VARCHAR(50));
DROP TABLE IF EXISTS temp_case17_demo;
