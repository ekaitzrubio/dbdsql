-- 1. PERTSONA
INSERT INTO PERTSONA (NAN, izena, abizenak, jaiotze_data, mail, helbidea) VALUES
('12345678A', 'Aitziber', 'Agirre Etxeberria', TO_DATE('1990-05-12', 'YYYY-MM-DD'), 'aitziber.agirre@email.eus', 'Kale Nagusia 12, Donostia');

INSERT INTO PERTSONA (NAN, izena, abizenak, jaiotze_data, mail, helbidea) VALUES
('23456789B', 'Jon', 'Goikoetxea Mendizabal', TO_DATE('1985-08-23', 'YYYY-MM-DD'), 'jon.goikoi@email.eus', 'Askatasuna Etorbidea 4, Bilbo');

INSERT INTO PERTSONA (NAN, izena, abizenak, jaiotze_data, mail, helbidea) VALUES
('34567890C', 'Miren', 'Elustondo Urretxu', TO_DATE('1995-02-15', 'YYYY-MM-DD'), 'miren.elus@email.eus', 'Nafarroa Etorbidea 8, Irun');

INSERT INTO PERTSONA (NAN, izena, abizenak, jaiotze_data, mail, helbidea) VALUES
('45678901D', 'Inaki', 'Zubiaurre Arana', TO_DATE('1982-11-30', 'YYYY-MM-DD'), 'inaki.zubia@email.eus', 'San Frantzisko Kalea 19, Gasteiz');

INSERT INTO PERTSONA (NAN, izena, abizenak, jaiotze_data, mail, helbidea) VALUES
('78901234E', 'Malen', 'Agirre Etxeberria', TO_DATE('2010-06-15', 'YYYY-MM-DD'), 'malen.agirre@email.eus', 'Kale Nagusia 12, Donostia');

-- 2. TELEFONOA
INSERT INTO TELEFONOA (NAN, telefonoa) VALUES ('12345678A', '600111222');
INSERT INTO TELEFONOA (NAN, telefonoa) VALUES ('23456789B', '611333444');
INSERT INTO TELEFONOA (NAN, telefonoa) VALUES ('34567890C', '622555666');
INSERT INTO TELEFONOA (NAN, telefonoa) VALUES ('45678901D', '633777888');

-- 3. LANGILEA
INSERT INTO LANGILEA (NAN, kontratazio_data) VALUES ('12345678A', TO_DATE('2022-01-15', 'YYYY-MM-DD'));
INSERT INTO LANGILEA (NAN, kontratazio_data) VALUES ('45678901D', TO_DATE('2021-09-01', 'YYYY-MM-DD'));

-- 4. BAZKIDEA
INSERT INTO BAZKIDEA (NAN, alta_data, antzintasuna) VALUES ('23456789B', TO_DATE('2023-01-10', 'YYYY-MM-DD'), 3);
INSERT INTO BAZKIDEA (NAN, alta_data, antzintasuna) VALUES ('34567890C', TO_DATE('2024-03-15', 'YYYY-MM-DD'), 2);
INSERT INTO BAZKIDEA (NAN, alta_data, antzintasuna) VALUES ('78901234E', TO_DATE('2025-06-01', 'YYYY-MM-DD'), 1);

-- 5. HARRERAKOA
INSERT INTO HARRERAKOA (NAN) VALUES ('12345678A');

-- 6. ENTRENATZAILEA
INSERT INTO ENTRENATZAILEA (NAN, lizentzia_maila) VALUES ('45678901D', 'Maila Nagusia');

-- 7. BAZKIDE ENTRENATZAILE
INSERT INTO BAZKIDE_ENTRENATZAILE (NAN, deskontua) VALUES ('45678901D', 15.00);

-- 8. SAIO HARTZAILE (Lehenengo sortu behar da FK loturak egiteko)
INSERT INTO SAIO_HARTZAILE (harrID) VALUES (1);
INSERT INTO SAIO_HARTZAILE (harrID) VALUES (2);
INSERT INTO SAIO_HARTZAILE (harrID) VALUES (3);

-- 9. TALDEA (1:N sortu errelazioa entrenatzailearekin barne)
INSERT INTO TALDEA (taldeID, izena, sorrera_data, entrenatzaile_NAN, harrID) VALUES
(1, 'Goizeko Taldea', TO_DATE('2026-01-10', 'YYYY-MM-DD'), '45678901D', 1);

INSERT INTO TALDEA (taldeID, izena, sorrera_data, entrenatzaile_NAN, harrID) VALUES
(2, 'Arratsaldekoak', TO_DATE('2026-02-01', 'YYYY-MM-DD'), '45678901D', 2);

-- 10. BAZKIDE bakoitzari bere Saio Hartzaile ID-a esleitu (hala dagokionean)
UPDATE BAZKIDEA SET harrID = 3 WHERE NAN = '23456789B';

-- 11. PISTA
INSERT INTO PISTA (zbkia, egoera) VALUES (1, 'Erabilgarri');
INSERT INTO PISTA (zbkia, egoera) VALUES (2, 'Erabilgarri');
INSERT INTO PISTA (zbkia, egoera) VALUES (3, 'Mantentze-lanetan');

-- 12. MANTENU_LANAK
INSERT INTO MANTENU_LANAK (id_mantenu, zbkia, data, deskribapena, kostua) VALUES
(1, 3, TO_DATE('2026-05-10', 'YYYY-MM-DD'), 'Kristalaren ordezkapena eta garbiketa', 150.00);

INSERT INTO MANTENU_LANAK (id_mantenu, zbkia, data, deskribapena, kostua) VALUES
(2, 3, TO_DATE('2026-05-11', 'YYYY-MM-DD'), 'Sare berria jarri', 45.50);

-- 13. ERRESERBA
INSERT INTO ERRESERBA (id_erreserba, data, hasiera_ordua, amaiera_ordua, sortze_data, bazkide_NAN, pista_zbkia) VALUES
(1, TO_DATE('2026-06-05', 'YYYY-MM-DD'), TO_DATE('2026-06-05 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-05 18:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-01', 'YYYY-MM-DD'), '23456789B', 1);

INSERT INTO ERRESERBA (id_erreserba, data, hasiera_ordua, amaiera_ordua, sortze_data, bazkide_NAN, pista_zbkia) VALUES
(2, TO_DATE('2026-06-06', 'YYYY-MM-DD'), TO_DATE('2026-06-06 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-06 20:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-02', 'YYYY-MM-DD'), '34567890C', 2);

-- 14. PARTE_HARTU
INSERT INTO PARTE_HARTU (bazkide_NAN, erreserba_id, rola, asistentzia) VALUES
('23456789B', 1, 'Antolatzailea', 1);

INSERT INTO PARTE_HARTU (bazkide_NAN, erreserba_id, rola, asistentzia) VALUES
('34567890C', 2, 'Kidea', 0);

-- 15. EGON
INSERT INTO EGON (bazkide_NAN, talde_id) VALUES ('23456789B', 1);
INSERT INTO EGON (bazkide_NAN, talde_id) VALUES ('34567890C', 2);

-- 16. PROGRAMATU
INSERT INTO PROGRAMATU (zbkia, NAN, harrID, hasiera_ordua, iraupena, data) VALUES
(1, '45678901D', 1, TO_DATE('2026-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 60, TO_DATE('2026-06-01', 'YYYY-MM-DD'));

INSERT INTO PROGRAMATU (zbkia, NAN, harrID, hasiera_ordua, iraupena, data) VALUES
(2, '45678901D', 2, TO_DATE('2026-06-02 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 90, TO_DATE('2026-06-02', 'YYYY-MM-DD'));
