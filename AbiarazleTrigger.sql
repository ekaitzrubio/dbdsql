-- Erreserba soilik pista erabilgarria dagoenean
CREATE OR REPLACE TRIGGER trg_erreserba_blokeatu_pista_mantentze_egoeran
BEFORE INSERT ON ERRESERBA
FOR EACH ROW
DECLARE
  v_egoera PISTA.Egoera%TYPE;
BEGIN
  IF :NEW.Pista_Zbkia IS NOT NULL THEN
    SELECT Egoera INTO v_egoera
    FROM PISTA
    WHERE Zbkia = :NEW.Pista_Zbkia;

    IF v_egoera IN ('Mantentze-lanetan', 'Erabileratik kanpo') THEN
      RAISE_APPLICATION_ERROR(-20001,
        'Ezin da erreserbarik egin: pista ez dago erabilgarri.');
    END IF;
  END IF;
END;
/




-- Emaila ondo egotea. @ eta . izatea
CREATE OR REPLACE TRIGGER trg_pertsona_posta_elektronikoa_balidatu
BEFORE INSERT OR UPDATE OF mail ON PERTSONA
FOR EACH ROW
BEGIN
    IF :NEW.mail IS NOT NULL THEN
        IF INSTR(:NEW.mail, '@') = 0 OR INSTR(:NEW.mail, '.', INSTR(:NEW.mail, '@')) = 0 THEN
            RAISE_APPLICATION_ERROR(-20002, 'Posta elektronikoa ez da zuzena.');
        END IF;
    END IF;
END;


-- taldekoak kontatzeko

CREATE OR REPLACE TRIGGER trg_taldea_kide_kopurua_eguneratu
AFTER INSERT OR DELETE OR UPDATE OF Talde_ID ON EGON
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        UPDATE TALDEA
        SET kont = kont + 1
        WHERE taldeID = :NEW.Talde_ID;

    ELSIF DELETING THEN
        UPDATE TALDEA
        SET kont = kont - 1
        WHERE taldeID = :OLD.Talde_ID;

    ELSIF UPDATING('Talde_ID') THEN
        IF :OLD.Talde_ID != :NEW.Talde_ID THEN
            UPDATE TALDEA
            SET kont = kont - 1
            WHERE taldeID = :OLD.Talde_ID;

            UPDATE TALDEA
            SET kont = kont + 1
            WHERE taldeID = :NEW.Talde_ID;
        END IF;
    END IF;
END;


-- harrerakoak ezin dira bazkide izan eta bazkideak ezin dira harrerakoak izan
CREATE OR REPLACE TRIGGER trg_bazkidea_ez_izan_harrerako_langile
BEFORE INSERT OR UPDATE OF NAN ON BAZKIDEA
FOR EACH ROW
DECLARE
    v_kop NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_kop
    FROM HARRERAKOA
    WHERE NAN = :NEW.NAN;

    IF v_kop > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Harrerako langile bat ezin da bazkide izan.');
    END IF;
END;

CREATE OR REPLACE TRIGGER trg_harrerakoa_ez_izan_bazkide
BEFORE INSERT OR UPDATE OF NAN ON HARRERAKOA
FOR EACH ROW
DECLARE
    v_kop NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_kop
    FROM BAZKIDEA
    WHERE NAN = :NEW.NAN;

    IF v_kop > 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Bazkide bat ezin da harrerako langile izan.');
    END IF;
END;
