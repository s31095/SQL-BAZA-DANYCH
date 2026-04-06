-- WYZWALACZE

--1 Before (INSERT)
CREATE OR REPLACE TRIGGER trg1
BEFORE INSERT ON Klient
FOR EACH ROW
BEGIN
    IF LENGTH(:NEW.Imie) < 2 THEN
        :NEW.Imie := 'Anonim';
        DBMS_OUTPUT.PUT_LINE('Imię było zbyt krótkie – ustawiono na "Anonim".');
    END IF;

    IF LENGTH(:NEW.Nazwisko) < 2 THEN
        :NEW.Nazwisko := 'BezNazwy';
        DBMS_OUTPUT.PUT_LINE('Nazwisko było zbyt krótkie – ustawiono na "BezNazwy".');
    END IF;

    IF :NEW.DATA_DOLACZENIA > SYSDATE THEN
        :NEW.data_Dolaczenia := SYSDATE;
        DBMS_OUTPUT.PUT_LINE('Data dołączenia była w przyszłości – skorygowano na dzisiaj.');
    END IF;
END;

select*from klient;

INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, Data_Dolaczenia, Branza_ID)
VALUES (101, 'A', 'Kowalski', '123456789', DATE '2024-01-01', 1);

INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, Data_Dolaczenia, Branza_ID)
VALUES (102, 'Jan', 'K', '123456789', DATE '2024-01-01', 1);

INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, Data_Dolaczenia, Branza_ID)
VALUES (103, 'Anna', 'Nowak', '123456789', DATE '2026-01-01', 1);


select*from KLIENT;
delete from klient
where ID=103;

-- 2 z before (update,delete)
-- Blokuje usuniecie budzetu powyzej 50 000, i jesli kwota mniejsza niz 1000 to blokuje aktualizacje
CREATE OR REPLACE TRIGGER trg2
BEFORE UPDATE OR DELETE ON Budzet
FOR EACH ROW
DECLARE

BEGIN
    -- Blokuje usunięcie budżetu powyżej 50000
    IF DELETING AND :OLD.Kwota > 50000 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Nie można usunąć budżetu przekraczającego 50 000!');
    END IF;

    -- Blokuje aktualizację, jeśli nowa kwota to mniej niż 1000
    IF UPDATING AND :NEW.Kwota < 1000 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Kwota budżetu nie może być mniejsza niż 1000!');
    END IF;

END;

-- DELETE – powinien zablokować, bo kwota > 50000
DELETE FROM Budzet WHERE ID = 6; -- Kwota 60000

-- UPDATE – powinien zablokować, bo nowa kwota < 1000
UPDATE Budzet SET Kwota = 999 WHERE ID = 1;

-- DELETE – powinno przejść bez błędu
DELETE FROM Budzet WHERE ID = 1; -- Kwota 10000

-- 1 z after insert
CREATE OR REPLACE TRIGGER trg3
AFTER INSERT ON Pracownik
FOR EACH ROW
DECLARE
    v_stanowisko VARCHAR2(20);
BEGIN
    -- Wypisuje informację o dodaniu nowego pracownika
    DBMS_OUTPUT.PUT_LINE('Dodano pracownika: ' || :NEW.Imie || ' ' || :NEW.Naziwsko);

    --  Sprawdza jego stanowisko
    SELECT Nazwa INTO v_stanowisko
    FROM Stanowisko
    WHERE ID = :NEW.Stanowisko_ID;

    DBMS_OUTPUT.PUT_LINE('Stanowisko: ' || v_stanowisko);

    -- Ostrzega  jeśli pracownik ma stanowisko "Dyrektor"
    IF v_stanowisko = 'Dyrektor' THEN
        DBMS_OUTPUT.PUT_LINE('Uwaga: Nowy dyrektor dodany do firmy!');
    END IF;
END;

--  Dodanie pracownika - normalne stanowisko
INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID)
VALUES (88, 'Ela', 'Nowicka', 'ela@example.com', DATE '2024-01-01', 1);

--  Dodanie pracownika - Dyrektor
INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID)
VALUES (9, 'Rafał', 'Dyrektorowicz', 'rafal@example.com', DATE '2024-01-01', 3);

select*from PRACOWNIK;

delete from PRACOWNIK
where ID=9;


-- Triger after update or delete 
CREATE OR REPLACE TRIGGER trg4
AFTER UPDATE OR DELETE ON Kampania
FOR EACH ROW
BEGIN
    IF UPDATING THEN
        DBMS_OUTPUT.PUT_LINE('Zaktualizowano kampanię: ' || :OLD.Nazwa || ' -> Nowa nazwa: ' || :NEW.Nazwa);
    ELSIF DELETING THEN
        DBMS_OUTPUT.PUT_LINE('Usunięto kampanię: ' || :OLD.Nazwa);
    END IF;
END;

UPDATE Kampania
SET Nazwa = 'Złota Kampania'
WHERE ID = 2;

DELETE FROM Kampania
WHERE ID = 2;