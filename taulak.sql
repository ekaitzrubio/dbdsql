-- 1. PERTSONA (Entitate nagusia)
CREATE TABLE PERTSONA (
    NAN VARCHAR2(20) PRIMARY KEY,
    izena VARCHAR2(50) NOT NULL,
    abizenak VARCHAR2(100) NOT NULL,
    jaiotze_data DATE,
    mail VARCHAR2(100),
    helbidea VARCHAR2(150)
);

-- 2. TELEFONOA (Atributu balioaniztuna)
CREATE TABLE TELEFONOA (
    NAN VARCHAR2(20),
    telefonoa VARCHAR2(20),
    PRIMARY KEY (NAN, telefonoa),
    CONSTRAINT fk_telefonoa_pers FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN) ON DELETE CASCADE
);

-- 3. LANGILEA (Pertsonaren azpiklasea)
CREATE TABLE LANGILEA (
    NAN VARCHAR2(20) PRIMARY KEY,
    kontratazio_data DATE,
    CONSTRAINT fk_langilea_pers FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN) ON DELETE CASCADE
);

-- 4. BAZKIDEA (Pertsonaren azpiklasea)
CREATE TABLE BAZKIDEA (
    NAN VARCHAR2(20) PRIMARY KEY,
    alta_data DATE,
    antzintasuna NUMBER,
    CONSTRAINT fk_bazkidea_pers FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN) ON DELETE CASCADE
);

-- 5. HARRERAKOA (Langilearen azpiklasea)
CREATE TABLE HARRERAKOA (
    NAN VARCHAR2(20) PRIMARY KEY,
    CONSTRAINT fk_harrerakoa_lang FOREIGN KEY (NAN) REFERENCES LANGILEA(NAN) ON DELETE CASCADE
);

-- 6. ENTRENATZAILEA (Langilearen azpiklasea)
CREATE TABLE ENTRENATZAILEA (
    NAN VARCHAR2(20) PRIMARY KEY,
    lizentzia_maila VARCHAR2(50),
    CONSTRAINT fk_entrenatzailea_lang FOREIGN KEY (NAN) REFERENCES LANGILEA(NAN) ON DELETE CASCADE
);

-- 7. BAZKIDE ENTRENATZAILEA (Espezializazioa / Rol konbinatua)
CREATE TABLE BAZKIDE_ENTRENATZAILE (
    NAN VARCHAR2(20) PRIMARY KEY,
    deskontua NUMBER(5, 2),
    CONSTRAINT fk_bazkide_entrenatzaile_pers FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN) ON DELETE CASCADE
);

-- 8. SAIO HARTZAILE (Kategoria / Batuketa entitatea)
CREATE TABLE SAIO_HARTZAILE (
    harrID NUMBER PRIMARY KEY
);

-- 9. TALDEA (1:N sortu errelazioa barne hartzen du Entrenatzailearekin)
CREATE TABLE TALDEA (
    taldeID NUMBER PRIMARY KEY,
    izena VARCHAR2(50) NOT NULL,
    sorrera_data DATE,
    entrenatzaile_NAN VARCHAR2(20) NOT NULL,
    harrID NUMBER UNIQUE,
    kont NUMBER DEFAULT 0 NOT NULL,
    CONSTRAINT fk_taldea_entrenatzailea FOREIGN KEY (entrenatzaile_NAN) REFERENCES ENTRENATZAILEA(NAN),
    CONSTRAINT fk_taldea_saio_hart FOREIGN KEY (harrID) REFERENCES SAIO_HARTZAILE(harrID)
);

-- 10. BAZKIDEA - SAIO HARTZAILE lotura (Unio bidezko GA)
ALTER TABLE BAZKIDEA ADD (
    harrID NUMBER UNIQUE,
    CONSTRAINT fk_bazkidea_saio_hart FOREIGN KEY (harrID) REFERENCES SAIO_HARTZAILE(harrID)
);

-- 11. PISTA (Entitate nagusia)
CREATE TABLE PISTA (
    zbkia NUMBER PRIMARY KEY,
    egoera VARCHAR2(50)
);

-- 12. MANTENU LANAK (Entitate ahula, gako konposatua)
CREATE TABLE MANTENU_LANAK (
    id_mantenu NUMBER,
    zbkia NUMBER,
    data DATE,
    deskribapena CLOB,
    kostua NUMBER(10, 2),
    PRIMARY KEY (id_mantenu, zbkia),
    CONSTRAINT fk_mantenu_pista FOREIGN KEY (zbkia) REFERENCES PISTA(zbkia) ON DELETE CASCADE
);

-- 13. ERRESERBA (1:N Bazkidea eta Pista loturekin)
CREATE TABLE ERRESERBA (
    id_erreserba NUMBER PRIMARY KEY,
    data DATE,
    hasiera_ordua DATE,
    amaiera_ordua DATE,
    egoera VARCHAR2(50) DEFAULT 'Konfirmatuta' NOT NULL,
    sortze_data DATE,
    bazkide_NAN VARCHAR2(20) NOT NULL,
    pista_zbkia NUMBER NOT NULL,
    CONSTRAINT fk_erreserba_bazkidea FOREIGN KEY (bazkide_NAN) REFERENCES BAZKIDEA(NAN),
    CONSTRAINT fk_erreserba_pista FOREIGN KEY (pista_zbkia) REFERENCES PISTA(zbkia)
);

-- 14. PARTE HARTU (N:M Bazkidea eta Erreserba artean)
CREATE TABLE PARTE_HARTU (
    bazkide_NAN VARCHAR2(20),
    erreserba_id NUMBER,
    rola VARCHAR2(50),
    asistentzia NUMBER(1) CHECK (asistentzia IN (0, 1)),
    PRIMARY KEY (bazkide_NAN, erreserba_id),
    CONSTRAINT fk_parte_bazkidea FOREIGN KEY (bazkide_NAN) REFERENCES BAZKIDEA(NAN),
    CONSTRAINT fk_parte_erreserba FOREIGN KEY (erreserba_id) REFERENCES ERRESERBA(id_erreserba) ON DELETE CASCADE
);

-- 15. EGON (N:M Bazkidea eta Taldea artean)
CREATE TABLE EGON (
    bazkide_NAN VARCHAR2(20),
    talde_id NUMBER,
    PRIMARY KEY (bazkide_NAN, talde_id),
    CONSTRAINT fk_egon_bazkidea FOREIGN KEY (bazkide_NAN) REFERENCES BAZKIDEA(NAN),
    CONSTRAINT fk_egon_taldea FOREIGN KEY (talde_id) REFERENCES TALDEA(taldeID) ON DELETE CASCADE
);

-- 16. PROGRAMATU (Erlazio ternarioa: Pista, Entrenatzailea, Saio Hartzaile)
CREATE TABLE PROGRAMATU (
    zbkia NUMBER,
    NAN VARCHAR2(20),
    harrID NUMBER,
    hasiera_ordua DATE,
    iraupena NUMBER,
    data DATE,
    PRIMARY KEY (zbkia, NAN, harrID, data, hasiera_ordua),
    CONSTRAINT fk_prog_pista FOREIGN KEY (zbkia) REFERENCES PISTA(zbkia),
    CONSTRAINT fk_prog_entrenatzailea FOREIGN KEY (NAN) REFERENCES ENTRENATZAILEA(NAN),
    CONSTRAINT fk_prog_hartzaile FOREIGN KEY (harrID) REFERENCES SAIO_HARTZAILE(harrID)
);
