-- Wyświetlenie listy materiałów reklamowych, które są przypisane do kampanii i wyświetlane przez medium należące do typu Online lub TV.
SELECT mr.Nazwa_Pliku, k.Nazwa AS Kampania, m.Nazwa AS Medium
FROM Material_Reklamowy mr
JOIN Kampania k ON mr.Kampania_ID = k.ID
JOIN Medium m ON mr.Medium_ID = m.ID
JOIN Typ_Medium tm ON m.Typ_Medium_ID = tm.ID
WHERE tm.nazwa = 'Online'
UNion
SELECT mr.Nazwa_Pliku, k.Nazwa AS Kampania, m.Nazwa AS Medium
FROM Material_Reklamowy mr
JOIN Kampania k ON mr.Kampania_ID = k.ID
JOIN Medium m ON mr.Medium_ID = m.ID
JOIN Typ_Medium tm ON m.Typ_Medium_ID = tm.ID
WHERE tm.nazwa = 'TV';


-- Wyswietla pracowników i kampanie, przy których pracowali, a także kampanie bez przypisanych pracowników
SELECT k.Nazwa AS Kampania, NVL(p.Imie, 'brak') || ' ' || NVL(p.Naziwsko, 'pracownika') AS Pracownik
FROM Kampania k
LEFT JOIN Kampania_Pracownik kp ON k.ID = kp.Kampania_ID
LEFT JOIN Pracownik p ON kp.Pracownik_ID = p.ID;


-- Łączny budżet kampanii w różnych walutach
-- Co robi? - Grupuje kampanie według waluty i pokazuje łączny budzet
SELECT w.Nazwa AS Waluta, SUM(b.Kwota) AS Laczy_Budzet
FROM Budzet b
JOIN Waluta w ON b.Waluta_ID = w.ID
GROUP BY w.Nazwa;


-- Klienci, którzy mają wiecej niz jedna kampanie
SELECT kl.Imie, kl.NAZWISKO, COUNT(k.ID) AS Liczba_Kampanii
FROM Klient kl
JOIN Kampania k ON kl.ID = k.Klient_ID
GROUP BY kl.Imie, kl.Nazwisko
HAVING COUNT(k.ID) > 1;

-- Znajdz pracowników, którzy pracują przy kampaniach klientów z branży "IT"
SELECT  p.Imie, p.Naziwsko
FROM Pracownik p
WHERE p.ID in(
        SELECT kp.Pracownik_ID
        FROM Kampania_Pracownik kp
        JOIN Kampania k ON kp.Kampania_ID = k.ID
        JOIN Klient kl ON k.Klient_ID = kl.ID
        JOIN Branza b ON kl.Branza_ID = b.ID
        WHERE b.Nazwa = 'IT'
    );

-- Wyswietl nazwiska/o pracownikówm ktorzy pracuja przy kampanii o najwiekszym budzecie
SELECT p.Naziwsko
FROM Pracownik p
WHERE p.ID IN (
    SELECT kp.Pracownik_ID
    FROM Kampania_Pracownik kp
    WHERE kp.Kampania_ID = (
        SELECT b.Kampania_ID
        FROM Budzet b
        WHERE b.Kwota = (
            SELECT MAX(Kwota)
            FROM Budzet
        )
    )
);

-- Pracownicy ktorzy maja przypisany sprzet typu Laptop
SELECT p.Imie, p.NAZIWSKO
FROM Pracownik p
WHERE EXISTS (
    SELECT 1
    FROM Sprzet s
    JOIN Typ_Sprzetu sts ON s.ID = sts.ID
    WHERE s.Pracownik_ID = p.ID AND sts.Nazwa = 'Laptop'
);