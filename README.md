# Dog Club

Kutyanyilvántartó gyakorló adatbázis és a hozzá tartozó lekérdezések (MySQL).

| Fájl | Tartalom |
| --- | --- |
| `dog_club.sql` | adatbázis szerkezet és adatok |
| `a_join_group_by.sql` | A) alapfeladatok (JOIN, GROUP BY, NULL), a feladatok sorrendjében |
| `b_allekerdezesek.sql` | B) allekérdezéses feladatok, a feladatok sorrendjében |
| `c_szamitott_mezok.sql` | C) számított mezős feladatok, a feladatok sorrendjében |

## Futtatás

```bash
docker compose up -d
docker compose exec -T db mysql -uroot < a_join_group_by.sql
docker compose down
```

A `dog_club.sql` az első indításkor automatikusan betöltődik (phpMyAdminból is importálható).

## B/5: mi történik NOT IN esetén, ha van NULL az owner_id oszlopban?

A `WHERE id NOT IN (SELECT owner_id FROM dogs)` lekérdezés egyetlen sort sem ad vissza.
Az `id <> NULL` összehasonlítás eredménye UNKNOWN, ezért a feltétel egyik gazdára sem lesz igaz.
Megoldás: `NOT EXISTS` használata, vagy a NULL értékek kiszűrése (`WHERE owner_id IS NOT NULL`).
