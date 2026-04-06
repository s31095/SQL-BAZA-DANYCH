-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2025-06-02 14:48:36.629

-- tables
-- Table: Branza
CREATE TABLE Branza (
    ID integer  NOT NULL,
    Nazwa varchar2(20)  NOT NULL,
    CONSTRAINT Branza_pk PRIMARY KEY (ID)
) ;

-- Table: Budzet
CREATE TABLE Budzet (
    ID integer  NOT NULL,
    Kampania_ID integer  NOT NULL,
    Kwota integer  NOT NULL,
    Waluta_ID integer  NOT NULL,
    CONSTRAINT Budzet_pk PRIMARY KEY (ID)
) ;

-- Table: Kampania
CREATE TABLE Kampania (
    ID integer  NOT NULL,
    Nazwa varchar2(20)  NOT NULL,
    Data_Startu date  NOT NULL,
    Data_zakonczenia date  NOT NULL,
    Klient_ID integer  NOT NULL,
    CONSTRAINT Kampania_pk PRIMARY KEY (ID)
) ;

-- Table: Kampania_Pracownik
CREATE TABLE Kampania_Pracownik (
    Kampania_ID integer  NOT NULL,
    Pracownik_ID integer  NOT NULL,
    CONSTRAINT Kampania_Pracownik_pk PRIMARY KEY (Kampania_ID,Pracownik_ID)
) ;

-- Table: Klient
CREATE TABLE Klient (
    ID integer  NOT NULL,
    Imie varchar2(20)  NOT NULL,
    Nazwisko varchar2(20)  NOT NULL,
    Telefon integer  NOT NULL,
    data_dolaczenia date  NOT NULL,
    Branza_ID integer  NOT NULL,
    CONSTRAINT Klient_pk PRIMARY KEY (ID)
) ;

-- Table: Material_Reklamowy
CREATE TABLE Material_Reklamowy (
    ID integer  NOT NULL,
    Nazwa_Pliku varchar2(20)  NOT NULL,
    Opis varchar2(20)  NOT NULL,
    Kampania_ID integer  NOT NULL,
    Medium_ID integer  NOT NULL,
    CONSTRAINT Material_Reklamowy_pk PRIMARY KEY (ID)
) ;

-- Table: Medium
CREATE TABLE Medium (
    ID integer  NOT NULL,
    Nazwa varchar2(20)  NOT NULL,
    Typ_Medium_ID integer  NOT NULL,
    CONSTRAINT Medium_pk PRIMARY KEY (ID)
) ;

-- Table: Pracownik
CREATE TABLE Pracownik (
    ID integer  NOT NULL,
    Imie varchar2(20)  NOT NULL,
    Naziwsko varchar2(20)  NOT NULL,
    Email varchar2(20)  NOT NULL,
    Data_zatrudnienia date  NOT NULL,
    Stanowisko_ID integer  NOT NULL,
    CONSTRAINT Pracownik_pk PRIMARY KEY (ID)
) ;

-- Table: Sprzet
CREATE TABLE Sprzet (
    ID integer  NOT NULL,
    Pracownik_ID integer  NOT NULL,
    Nazwa varchar2(20)  NOT NULL,
    Data_Zakupu date  NOT NULL,
    Typ_Sprzetu_ID integer  NOT NULL,
    CONSTRAINT Sprzet_pk PRIMARY KEY (ID)
) ;

-- Table: Stanowisko
CREATE TABLE Stanowisko (
    ID integer  NOT NULL,
    Nazwa varchar2(20)  NOT NULL,
    CONSTRAINT Stanowisko_pk PRIMARY KEY (ID)
) ;

-- Table: Typ_Medium
CREATE TABLE Typ_Medium (
    ID integer  NOT NULL,
    nazwa varchar2(20)  NOT NULL,
    CONSTRAINT Typ_Medium_pk PRIMARY KEY (ID)
) ;

-- Table: Typ_Sprzetu
CREATE TABLE Typ_Sprzetu (
    ID integer  NOT NULL,
    Nazwa varchar2(20)  NOT NULL,
    CONSTRAINT Typ_Sprzetu_pk PRIMARY KEY (ID)
) ;

-- Table: Umowa
CREATE TABLE Umowa (
    ID integer  NOT NULL,
    Klient_ID integer  NOT NULL,
    Data_Podpisania date  NOT NULL,
    Data_Waznosci date  NOT NULL,
    Opis varchar2(100)  NOT NULL,
    CONSTRAINT Umowa_pk PRIMARY KEY (ID)
) ;

-- Table: Waluta
CREATE TABLE Waluta (
    ID integer  NOT NULL,
    Nazwa varchar2(20)  NOT NULL,
    CONSTRAINT Waluta_pk PRIMARY KEY (ID)
) ;

-- foreign keys
-- Reference: Budzet_Kampania (table: Budzet)
ALTER TABLE Budzet ADD CONSTRAINT Budzet_Kampania
    FOREIGN KEY (Kampania_ID)
    REFERENCES Kampania (ID);

-- Reference: Budzet_Waluta (table: Budzet)
ALTER TABLE Budzet ADD CONSTRAINT Budzet_Waluta
    FOREIGN KEY (Waluta_ID)
    REFERENCES Waluta (ID);

-- Reference: Kampania_Klient (table: Kampania)
ALTER TABLE Kampania ADD CONSTRAINT Kampania_Klient
    FOREIGN KEY (Klient_ID)
    REFERENCES Klient (ID);

-- Reference: Kampania_Pracownik_Kampania (table: Kampania_Pracownik)
ALTER TABLE Kampania_Pracownik ADD CONSTRAINT Kampania_Pracownik_Kampania
    FOREIGN KEY (Kampania_ID)
    REFERENCES Kampania (ID);

-- Reference: Kampania_Pracownik_Pracownik (table: Kampania_Pracownik)
ALTER TABLE Kampania_Pracownik ADD CONSTRAINT Kampania_Pracownik_Pracownik
    FOREIGN KEY (Pracownik_ID)
    REFERENCES Pracownik (ID);

-- Reference: Klient_Branza (table: Klient)
ALTER TABLE Klient ADD CONSTRAINT Klient_Branza
    FOREIGN KEY (Branza_ID)
    REFERENCES Branza (ID);

-- Reference: Material_Reklamowy_Kampania (table: Material_Reklamowy)
ALTER TABLE Material_Reklamowy ADD CONSTRAINT Material_Reklamowy_Kampania
    FOREIGN KEY (Kampania_ID)
    REFERENCES Kampania (ID);

-- Reference: Material_Reklamowy_Medium (table: Material_Reklamowy)
ALTER TABLE Material_Reklamowy ADD CONSTRAINT Material_Reklamowy_Medium
    FOREIGN KEY (Medium_ID)
    REFERENCES Medium (ID);

-- Reference: Medium_Typ_Medium (table: Medium)
ALTER TABLE Medium ADD CONSTRAINT Medium_Typ_Medium
    FOREIGN KEY (Typ_Medium_ID)
    REFERENCES Typ_Medium (ID);

-- Reference: Pracownik_Stanowisko (table: Pracownik)
ALTER TABLE Pracownik ADD CONSTRAINT Pracownik_Stanowisko
    FOREIGN KEY (Stanowisko_ID)
    REFERENCES Stanowisko (ID);

-- Reference: Sprzet_Pracownik (table: Sprzet)
ALTER TABLE Sprzet ADD CONSTRAINT Sprzet_Pracownik
    FOREIGN KEY (Pracownik_ID)
    REFERENCES Pracownik (ID);

-- Reference: Sprzet_Typ_Sprzetu (table: Sprzet)
ALTER TABLE Sprzet ADD CONSTRAINT Sprzet_Typ_Sprzetu
    FOREIGN KEY (Typ_Sprzetu_ID)
    REFERENCES Typ_Sprzetu (ID);

-- Reference: Umowa_Klient (table: Umowa)
ALTER TABLE Umowa ADD CONSTRAINT Umowa_Klient
    FOREIGN KEY (Klient_ID)
    REFERENCES Klient (ID);

-- End of file.



INSERTY 

INSERT INTO Branza (ID, Nazwa) VALUES (1, 'IT');
INSERT INTO Branza (ID, Nazwa) VALUES (2, 'Finanse');
INSERT INTO Branza (ID, Nazwa) VALUES (3, 'Marketing');
INSERT INTO Branza (ID, Nazwa) VALUES (4, 'Medycyna');
INSERT INTO Branza (ID, Nazwa) VALUES (5, 'Edukacja');
INSERT INTO Branza (ID, Nazwa) VALUES (6, 'Transport');
INSERT INTO Branza (ID, Nazwa) VALUES (7, 'Moda');


INSERT INTO Stanowisko (ID, Nazwa) VALUES (1, 'Specjalista');
INSERT INTO Stanowisko (ID, Nazwa) VALUES (2, 'Manager');
INSERT INTO Stanowisko (ID, Nazwa) VALUES (3, 'Dyrektor');
INSERT INTO Stanowisko (ID, Nazwa) VALUES (4, 'Asystent');
INSERT INTO Stanowisko (ID, Nazwa) VALUES (5, 'Analityk');
INSERT INTO Stanowisko (ID, Nazwa) VALUES (6, 'Konsultant');
INSERT INTO Stanowisko (ID, Nazwa) VALUES (7, 'Grafik');


INSERT INTO Typ_Medium (ID, nazwa) VALUES (1, 'Online');
INSERT INTO Typ_Medium (ID, nazwa) VALUES (2, 'TV');
INSERT INTO Typ_Medium (ID, nazwa) VALUES (3, 'Radio');
INSERT INTO Typ_Medium (ID, nazwa) VALUES (4, 'Druk');
INSERT INTO Typ_Medium (ID, nazwa) VALUES (5, 'Social Media');
INSERT INTO Typ_Medium (ID, nazwa) VALUES (6, 'Email');
INSERT INTO Typ_Medium (ID, nazwa) VALUES (7, 'Outdoor');

INSERT INTO Waluta (ID, Nazwa) VALUES (1, 'PLN');
INSERT INTO Waluta (ID, Nazwa) VALUES (2, 'USD');
INSERT INTO Waluta (ID, Nazwa) VALUES (3, 'EUR');
INSERT INTO Waluta (ID, Nazwa) VALUES (4, 'GBP');
INSERT INTO Waluta (ID, Nazwa) VALUES (5, 'JPY');
INSERT INTO Waluta (ID, Nazwa) VALUES (6, 'CHF');
INSERT INTO Waluta (ID, Nazwa) VALUES (7, 'NOK');


INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID) VALUES (1, 'Anna', 'Kowalska', 'anna@example.com', DATE '2020-01-01', 1);
INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID) VALUES (2, 'Jan', 'Nowak', 'jan@example.com', DATE '2020-02-01', 2);
INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID) VALUES (3, 'Kasia', 'Wiśniewska', 'kasia@example.com', DATE '2021-03-15', 3);
INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID) VALUES (4, 'Tomasz', 'Wójcik', 'tomasz@example.com', DATE '2021-04-10', 4);
INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID) VALUES (5, 'Paweł', 'Krawczyk', 'pawel@example.com', DATE '2022-05-20', 5);
INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID) VALUES (6, 'Agnieszka', 'Lewandowska', 'aga@example.com', DATE '2023-06-30', 6);
INSERT INTO Pracownik (ID, Imie, Naziwsko, Email, Data_zatrudnienia, Stanowisko_ID) VALUES (7, 'Marek', 'Zieliński', 'marek@example.com', DATE '2024-07-07', 7);


INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, data_dolaczenia, Branza_ID) VALUES (1, 'Krzysztof', 'Nowak', 500100100, DATE '2021-01-01', 1);
INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, data_dolaczenia, Branza_ID) VALUES (2, 'Magda', 'Kowal', 500200200, DATE '2021-02-01', 2);
INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, data_dolaczenia, Branza_ID) VALUES (3, 'Dominik', 'Lis', 500300300, DATE '2022-03-10', 3);
INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, data_dolaczenia, Branza_ID) VALUES (4, 'Justyna', 'Mazur', 500400400, DATE '2022-04-15', 4);
INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, data_dolaczenia, Branza_ID) VALUES (5, 'Tadeusz', 'Baran', 500500500, DATE '2023-05-20', 5);
INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, data_dolaczenia, Branza_ID) VALUES (6, 'Patrycja', 'Zając', 500600600, DATE '2023-06-25', 6);
INSERT INTO Klient (ID, Imie, Nazwisko, Telefon, data_dolaczenia, Branza_ID) VALUES (7, 'Wojciech', 'Bąk', 500700700, DATE '2024-07-30', 7);

INSERT INTO Umowa (ID, Klient_ID, Data_Podpisania, Data_Waznosci, Opis)
VALUES (1, 1, DATE '2023-01-01', DATE '2023-12-31', 'Roczna umowa na kampanie online');

INSERT INTO Umowa (ID, Klient_ID, Data_Podpisania, Data_Waznosci, Opis)
VALUES (2, 2, DATE '2023-02-15', DATE '2024-02-15', 'Umowa na kampanię telewizyjną');

INSERT INTO Umowa (ID, Klient_ID, Data_Podpisania, Data_Waznosci, Opis)
VALUES (3, 3, DATE '2023-03-01', DATE '2024-03-01', 'Reklama edukacyjna do lat 8 ');

INSERT INTO Umowa (ID, Klient_ID, Data_Podpisania, Data_Waznosci, Opis)
VALUES (4, 4, DATE '2023-04-10', DATE '2023-10-10', 'Krótka kampania sezonowa');

INSERT INTO Umowa (ID, Klient_ID, Data_Podpisania, Data_Waznosci, Opis)
VALUES (5, 5, DATE '2023-05-20', DATE '2024-05-20', 'Umowa na działania w social media');

INSERT INTO Umowa (ID, Klient_ID, Data_Podpisania, Data_Waznosci, Opis)
VALUES (6, 6, DATE '2023-06-01', DATE '2024-06-01', 'Reklama edukacyjna do lat 5 ');

INSERT INTO Umowa (ID, Klient_ID, Data_Podpisania, Data_Waznosci, Opis)
VALUES (7, 7, DATE '2023-06-02', DATE '2024-06-02', 'Reklama edukacyjna do lat 3');

INSERT INTO Typ_Sprzetu (ID, Nazwa) VALUES (1, 'Laptop');
INSERT INTO Typ_Sprzetu (ID, Nazwa) VALUES (2, 'Telefon');
INSERT INTO Typ_Sprzetu (ID, Nazwa) VALUES (3, 'Tablet');
INSERT INTO Typ_Sprzetu (ID, Nazwa) VALUES (4, 'Monitor');
INSERT INTO Typ_Sprzetu (ID, Nazwa) VALUES (5, 'Kamera');
INSERT INTO Typ_Sprzetu (ID, Nazwa) VALUES (6, 'Drukarka');


INSERT INTO Sprzet (ID, Pracownik_ID, Nazwa, Data_Zakupu, Typ_Sprzetu_ID)
VALUES (1, 1, 'Dell XPS 13', DATE '2022-01-10', 1);

INSERT INTO Sprzet (ID, Pracownik_ID, Nazwa, Data_Zakupu, Typ_Sprzetu_ID)
VALUES (2, 2, 'iPhone 13', DATE '2022-03-15', 2);

INSERT INTO Sprzet (ID, Pracownik_ID, Nazwa, Data_Zakupu, Typ_Sprzetu_ID)
VALUES (3, 3, 'iPad Pro', DATE '2023-04-05', 3);

INSERT INTO Sprzet (ID, Pracownik_ID, Nazwa, Data_Zakupu, Typ_Sprzetu_ID)
VALUES (4, 4, 'Samsung Monitor 27"', DATE '2021-09-30', 4);

INSERT INTO Sprzet (ID, Pracownik_ID, Nazwa, Data_Zakupu, Typ_Sprzetu_ID)
VALUES (5, 5, 'Logitech Kamera HD', DATE '2023-07-01', 5);

INSERT INTO Sprzet (ID, Pracownik_ID, Nazwa, Data_Zakupu, Typ_Sprzetu_ID)
VALUES (6, 6, 'HP LaserJet', DATE '2022-12-20', 6);

INSERT INTO Sprzet (ID, Pracownik_ID, Nazwa, Data_Zakupu, Typ_Sprzetu_ID)
VALUES (7, 7, 'samsung 12', DATE '2022-12-21', 2);

INSERT INTO Kampania (ID, Nazwa, Data_Startu, Data_zakonczenia, Klient_ID) VALUES (1, 'Kampania A', DATE '2023-01-01', DATE '2023-01-31', 1);
INSERT INTO Kampania (ID, Nazwa, Data_Startu, Data_zakonczenia, Klient_ID) VALUES (2, 'Kampania B', DATE '2023-02-01', DATE '2023-02-28', 2);
INSERT INTO Kampania (ID, Nazwa, Data_Startu, Data_zakonczenia, Klient_ID) VALUES (3, 'Kampania C', DATE '2023-03-01', DATE '2023-03-31', 3);
INSERT INTO Kampania (ID, Nazwa, Data_Startu, Data_zakonczenia, Klient_ID) VALUES (4, 'Kampania D', DATE '2023-04-01', DATE '2023-04-30', 4);
INSERT INTO Kampania (ID, Nazwa, Data_Startu, Data_zakonczenia, Klient_ID) VALUES (5, 'Kampania E', DATE '2023-05-01', DATE '2023-05-31', 5);
INSERT INTO Kampania (ID, Nazwa, Data_Startu, Data_zakonczenia, Klient_ID) VALUES (6, 'Kampania F', DATE '2023-06-01', DATE '2023-06-30', 6);
INSERT INTO Kampania (ID, Nazwa, Data_Startu, Data_zakonczenia, Klient_ID) VALUES (7, 'Kampania G', DATE '2023-07-01', DATE '2023-07-31', 7);
INSERT INTO Kampania (ID, Nazwa, Data_Startu, Data_zakonczenia, Klient_ID)
VALUES (8, 'Kampania H', DATE '2023-09-01', DATE '2023-12-01', 1);



INSERT INTO Budzet (ID, Kampania_ID, Kwota, Waluta_ID) VALUES (1, 1, 10000, 1);
INSERT INTO Budzet (ID, Kampania_ID, Kwota, Waluta_ID) VALUES (2, 2, 20000, 2);
INSERT INTO Budzet (ID, Kampania_ID, Kwota, Waluta_ID) VALUES (3, 3, 30000, 3);
INSERT INTO Budzet (ID, Kampania_ID, Kwota, Waluta_ID) VALUES (4, 4, 40000, 4);
INSERT INTO Budzet (ID, Kampania_ID, Kwota, Waluta_ID) VALUES (5, 5, 50000, 5);
INSERT INTO Budzet (ID, Kampania_ID, Kwota, Waluta_ID) VALUES (6, 6, 60000, 6);
INSERT INTO Budzet (ID, Kampania_ID, Kwota, Waluta_ID) VALUES (7, 7, 70000, 7);


INSERT INTO Medium (ID, Nazwa, Typ_Medium_ID) VALUES (1, 'Facebook', 1);
INSERT INTO Medium (ID, Nazwa, Typ_Medium_ID) VALUES (2, 'TVN', 2);
INSERT INTO Medium (ID, Nazwa, Typ_Medium_ID) VALUES (3, 'Radio Zet', 3);
INSERT INTO Medium (ID, Nazwa, Typ_Medium_ID) VALUES (4, 'Gazeta Wyborcza', 4);
INSERT INTO Medium (ID, Nazwa, Typ_Medium_ID) VALUES (5, 'Instagram', 5);
INSERT INTO Medium (ID, Nazwa, Typ_Medium_ID) VALUES (6, 'Mailchimp', 6);
INSERT INTO Medium (ID, Nazwa, Typ_Medium_ID) VALUES (7, 'Billboard', 7);


INSERT INTO Material_Reklamowy (ID, Nazwa_Pliku, Opis, Kampania_ID, Medium_ID) VALUES (1, 'plik1.jpg', 'Baner kampanii A', 1, 1);
INSERT INTO Material_Reklamowy (ID, Nazwa_Pliku, Opis, Kampania_ID, Medium_ID) VALUES (2, 'plik2.mp4', 'Spot TV B', 2, 2);
INSERT INTO Material_Reklamowy (ID, Nazwa_Pliku, Opis, Kampania_ID, Medium_ID) VALUES (3, 'plik3.mp3', 'Reklama radiowa C', 3, 3);
INSERT INTO Material_Reklamowy (ID, Nazwa_Pliku, Opis, Kampania_ID, Medium_ID) VALUES (4, 'plik4.pdf', 'Reklama prasowa D', 4, 4);
INSERT INTO Material_Reklamowy (ID, Nazwa_Pliku, Opis, Kampania_ID, Medium_ID) VALUES (5, 'plik5.jpg', 'Post IG E', 5, 5);
INSERT INTO Material_Reklamowy (ID, Nazwa_Pliku, Opis, Kampania_ID, Medium_ID) VALUES (6, 'plik6.html', 'Mail F', 6, 6);
INSERT INTO Material_Reklamowy (ID, Nazwa_Pliku, Opis, Kampania_ID, Medium_ID) VALUES (7, 'plik7.jpg', 'Plakat G', 7, 7);


INSERT INTO Kampania_Pracownik (Kampania_ID, Pracownik_ID) VALUES (1, 1);
INSERT INTO Kampania_Pracownik (Kampania_ID, Pracownik_ID) VALUES (2, 2);
INSERT INTO Kampania_Pracownik (Kampania_ID, Pracownik_ID) VALUES (3, 3);
INSERT INTO Kampania_Pracownik (Kampania_ID, Pracownik_ID) VALUES (4, 4);
INSERT INTO Kampania_Pracownik (Kampania_ID, Pracownik_ID) VALUES (5, 5);
INSERT INTO Kampania_Pracownik (Kampania_ID, Pracownik_ID) VALUES (6, 6);
INSERT INTO Kampania_Pracownik (Kampania_ID, Pracownik_ID) VALUES (7, 7);

commit;
