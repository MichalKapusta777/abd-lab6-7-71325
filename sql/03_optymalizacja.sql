-- Indeks dla zamówień powyżej 400 zł pozwala wyszukać zakres dat.
CREATE INDEX IF NOT EXISTS idx_zamowienia_data_kwota
    ON zamowienia (data_zam) WHERE kwota > 400;
CREATE INDEX IF NOT EXISTS idx_klienci_miasto ON klienci (miasto);
CREATE INDEX IF NOT EXISTS idx_zamowienia_klient ON zamowienia (klient_id);

ANALYZE klienci;
ANALYZE zamowienia;

-- 1. Przedział obejmuje cały rok 2025, także ułamki sekund w ostatnim dniu.
EXPLAIN ANALYZE
SELECT id, klient_id, kwota, data_zam
FROM zamowienia
WHERE data_zam >= TIMESTAMP '2025-01-01'
  AND data_zam <  TIMESTAMP '2026-01-01'
  AND kwota > 400;

-- 2. LEFT JOIN zachowuje klientów bez zamówień. COUNT(z.klient_id) zwraca dla nich 0.
EXPLAIN ANALYZE
SELECT k.email, COUNT(z.klient_id) AS ile_zamowien
FROM klienci k
LEFT JOIN zamowienia z ON z.klient_id = k.id
WHERE k.miasto = 'Rzeszów'
GROUP BY k.id, k.email;
