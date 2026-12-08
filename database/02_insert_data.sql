-- Case 17 test data. Run after 01_create_tables.sql.
INSERT INTO property_types (type_name, description, is_residential) VALUES
('Пәтер','Көпқабатты үйдегі пәтер',TRUE),
('Жеке үй','Жеке тұрғын үй',TRUE),
('Коммерциялық ғимарат','Бизнес ғимараты',FALSE),
('Жер телімі','Құрылысқа арналған жер',FALSE),
('Таунхаус','Көпдеңгейлі тұрғын үй',TRUE),
('Кеңсе','Коммерциялық кеңсе',FALSE),
('Қойма','Қойма ғимараты',FALSE),
('Дүкен','Сауда орны',FALSE),
('Коттедж','Жеке коттедж',TRUE),
('Өндірістік нысан','Өндіріс ғимараты',FALSE);

INSERT INTO branches (branch_name, city, address, phone, opened_date)
SELECT 'Филиал ' || g,
       (ARRAY['Алматы','Астана','Шымкент','Қарағанды','Ақтөбе'])[1 + ((g-1)%5)],
       'Орталық көше, ' || (10+g),
       '+7701000' || LPAD(g::text,4,'0'),
       DATE '2018-01-01' + g*45
FROM generate_series(1,10) g;

INSERT INTO sellers (full_name, phone, email, seller_type, registered_at)
SELECT 'Сатушы '||g, '+7702'||LPAD(g::text,7,'0'),
       'seller'||g||'@example.kz',
       CASE WHEN g%8=0 THEN 'company' ELSE 'individual' END,
       DATE '2023-01-01' + (g%900)
FROM generate_series(1,120) g;

INSERT INTO buyers (full_name, phone, email, budget_min, budget_max, registered_at)
SELECT 'Сатып алушы '||g, '+7703'||LPAD(g::text,7,'0'),
       'buyer'||g||'@example.kz',
       (g%20)*500000, 15000000+(g%30)*2500000,
       DATE '2023-03-01' + (g%900)
FROM generate_series(1,150) g;

INSERT INTO agents (branch_id, full_name, phone, email, hire_date, experience_years, rating)
SELECT 1+((g-1)%10), 'Риелтор '||g,
       '+7704'||LPAD(g::text,7,'0'), 'agent'||g||'@example.kz',
       DATE '2019-01-01' + g*20, 1+(g%15),
       (3.50+((g%16)*0.10))::NUMERIC(3,2)
FROM generate_series(1,20) g;

INSERT INTO properties
(seller_id, property_type_id, title, description, area_sqm, rooms, floor_number,
 total_floors, year_built, condition_status, created_at)
SELECT 1+((g-1)%120), 1+((g-1)%10),
       'Жылжымайтын мүлік нысаны '||g,
       'Сату немесе жалға беру үшін ұсынылған нысан №'||g,
       (35+((g*7)%220))::NUMERIC(10,2), 1+(g%6),
       CASE WHEN g%8=0 THEN NULL ELSE 1+(g%15) END,
       CASE WHEN g%8=0 THEN NULL ELSE 20 END,
       1995+(g%30),
       (ARRAY['new','excellent','good','needs_repair'])[1+(g%4)],
       DATE '2023-01-01' + (g%1000)
FROM generate_series(1,300) g;

INSERT INTO property_addresses
(property_id, city, district, street, building_number, apartment_number, postal_code, latitude, longitude)
SELECT g,
       (ARRAY['Алматы','Астана','Шымкент','Қарағанды','Ақтөбе'])[1+((g-1)%5)],
       (ARRAY['Алмалы','Бостандық','Медеу','Есіл','Әуезов'])[1+((g-1)%5)],
       'Абай даңғылы', (10+g)::text,
       CASE WHEN g%3=0 THEN (g%100+1)::text ELSE NULL END,
       LPAD((50000+g)::text,6,'0'),
       (43.20+((g%100)*0.001))::NUMERIC(9,6),
       (76.80+((g%100)*0.001))::NUMERIC(9,6)
FROM generate_series(1,300) g;

INSERT INTO property_features (property_id, feature_name, feature_value)
SELECT g, v.feature_name, v.feature_value
FROM generate_series(1,300) g
CROSS JOIN LATERAL (VALUES
 ('Жөндеу', CASE WHEN g%3=0 THEN 'Еуропалық' ELSE 'Стандартты' END),
 ('Тұрақ', CASE WHEN g%2=0 THEN 'Бар' ELSE 'Жоқ' END)
) v(feature_name,feature_value);

INSERT INTO listings (property_id, agent_id, listing_type, price, status, listed_at, expires_at)
SELECT g, 1+((g-1)%20),
       CASE WHEN g%4=0 THEN 'rent' ELSE 'sale' END,
       CASE WHEN g%4=0 THEN 150000+(g%20)*15000
            ELSE 12000000+(g%80)*1500000 END,
       CASE WHEN g%10=0 THEN 'withdrawn'
            WHEN g%7=0 THEN 'reserved' ELSE 'active' END,
       DATE '2024-01-01'+(g%700),
       DATE '2024-01-01'+(g%700)+90
FROM generate_series(1,300) g;

INSERT INTO viewing_appointments
(listing_id,buyer_id,agent_id,appointment_at,status,notes,created_at)
SELECT 1+((g-1)%300), 1+((g*7-1)%150), 1+((g-1)%20),
       TIMESTAMP '2025-01-01 10:00:00'+(g*INTERVAL '1 day'),
       (ARRAY['scheduled','completed','cancelled','no_show'])[1+(g%4)],
       'Нысанды көру кездесуі №'||g, DATE '2024-12-01'+(g%500)
FROM generate_series(1,400) g;

INSERT INTO deals (listing_id,agent_id,deal_type,deal_date,deal_amount,status,contract_number)
SELECT g, 1+((g-1)%20),
       CASE WHEN g%4=0 THEN 'rent' ELSE 'sale' END,
       DATE '2024-06-01'+(g%800),
       CASE WHEN g%4=0 THEN 150000+(g%20)*15000
            ELSE 11000000+(g%80)*1400000 END,
       CASE WHEN g%15=0 THEN 'cancelled'
            WHEN g%12=0 THEN 'pending' ELSE 'completed' END,
       'RE-'||LPAD(g::text,6,'0')
FROM generate_series(1,300) g;

-- Әр мәміледе сатып алушы мен сатушы жеке қатысушы ретінде сақталады.
INSERT INTO deal_participants (deal_id,buyer_id,seller_id,participant_role)
SELECT d.deal_id, 1+((d.deal_id*7-1)%150), NULL, 'buyer'
FROM deals d;
INSERT INTO deal_participants (deal_id,buyer_id,seller_id,participant_role)
SELECT d.deal_id, NULL, p.seller_id, 'seller'
FROM deals d
JOIN listings l ON l.listing_id=d.listing_id
JOIN properties p ON p.property_id=l.property_id;

INSERT INTO payments (deal_id,payment_date,amount,payment_method,payment_status,transaction_ref)
SELECT d.deal_id,d.deal_date+1,ROUND(d.deal_amount*0.30,2),
       (ARRAY['bank_transfer','card','mortgage','cash'])[1+(d.deal_id%4)],
       CASE WHEN d.status='cancelled' THEN 'refunded'
            WHEN d.deal_id%11=0 THEN 'pending' ELSE 'paid' END,
       'PAY-'||d.deal_id||'-A'
FROM deals d
UNION ALL
SELECT d.deal_id,d.deal_date+10,ROUND(d.deal_amount*0.70,2),
       (ARRAY['bank_transfer','card','mortgage','cash'])[1+((d.deal_id+1)%4)],
       CASE WHEN d.status='cancelled' THEN 'refunded'
            WHEN d.deal_id%11=0 THEN 'pending' ELSE 'paid' END,
       'PAY-'||d.deal_id||'-B'
FROM deals d;

INSERT INTO commissions (deal_id,agent_id,commission_rate,commission_amount,paid_status,paid_date)
SELECT d.deal_id,d.agent_id,
       CASE WHEN d.deal_type='sale' THEN 3.00 ELSE 5.00 END,
       ROUND(d.deal_amount*CASE WHEN d.deal_type='sale' THEN 0.03 ELSE 0.05 END,2),
       CASE WHEN d.deal_id%3=0 THEN 'unpaid' ELSE 'paid' END,
       CASE WHEN d.deal_id%3=0 THEN NULL ELSE d.deal_date+15 END
FROM deals d;

INSERT INTO reviews (buyer_id,agent_id,deal_id,rating,comment_text,review_date)
SELECT 1+((d.deal_id*7-1)%150),d.agent_id,d.deal_id,
       1+(d.deal_id%5),'Қызмет сапасына берілген пікір №'||d.deal_id,
       d.deal_date+20
FROM deals d
WHERE d.deal_id<=100;
