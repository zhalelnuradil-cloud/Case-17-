# Database Documentation

## ДҚБЖ және модель
- ДҚБЖ: PostgreSQL 14+
- Модель: реляциялық, негізгі құрылым 3NF қағидаларына сай бөлінген.
- Негізгі кілттер: әр кестеде `PRIMARY KEY`.
- Сыртқы кілттер: `REFERENCES` арқылы байланысқан.
- Шектеулер: `NOT NULL`, `UNIQUE`, `DEFAULT`, `CHECK`.

## Кестелер сөздігі (15 кесте)

| Кесте | Мақсаты | Негізгі байланысы |
|---|---|---|
| sellers | Мүлік сатушылары | properties |
| buyers | Сатып алушылар | viewing_appointments, deal_participants |
| agents | Риелторлар | branches, listings, appointments, deals |
| properties | Жылжымайтын мүлік нысандары | sellers, property_types |
| property_types | Мүлік түрлерінің анықтамалығы | properties |
| property_addresses | Нысан мекенжайлары | properties (1:1) |
| property_features | Нысан ерекшеліктері | properties (1:M) |
| listings | Сату/жалға беру хабарландырулары | properties, agents |
| viewing_appointments | Нысанды көру кездесулері | listings, buyers, agents |
| deals | Сату/жалға беру мәмілелері | listings, agents |
| deal_participants | Мәміле қатысушылары | deals, buyers, sellers |
| payments | Мәміле төлемдері | deals |
| commissions | Агент комиссиясы | deals, agents |
| branches | Агенттік филиалдары | agents |
| reviews | Клиент пікірлері | buyers, agents, deals |

## Байланыстар
- `branches 1:M agents`
- `sellers 1:M properties`
- `property_types 1:M properties`
- `properties 1:1 property_addresses`
- `properties 1:M property_features`
- `properties 1:M listings`
- `agents 1:M listings`
- `listings 1:M viewing_appointments`
- `buyers 1:M viewing_appointments`
- `listings 1:M deals`
- `deals 1:M payments`
- `deals 1:1 commissions`
- `deals M:M buyers/sellers` байланысы `deal_participants` аралық кестесі арқылы көрсетіледі.
