--Create Database ScuolaDb;
--go

USE SCUOLADb

/*
      Tipi di dati comuni SQL

      |tipo     | valore    |
      |---------|-----------|
      | INT     |  INTERO   |può arrivare fino a 9 milioni di caratteri
      |VARCHAR  |  TESTO    |hanno lunghezza diversa
      |NVARCHAR |  TESTO    |per comodità si usa questo
      |DATE     |  DATA     |
      |FLOAT    |  DECIMALE |
      |CHAR   v | CARATTERE | es- cod fiscale

      	sono tipi di dati utilizzati frequentemente in SQL Server.
*/
-- nome della colonna con il tipo di dati (intero), chiave primaria, 
     -- campo obl. non vuoto, progressione chiave parte da. e si incemneta di 1, 1,2,3,4,5 

-- CREAZIONE DELLA TABELLA 
CREATE TABLE Studenti
(
    StudenteId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(50) NOT NULL,
    Cognome NVARCHAR(50) NOT NULL,
    Email NVARCHAR(150) UNIQUE NULL,
    CodiceFiscale CHAR(16) UNIQUE NOT NULL,
    DataNascita DATE NULL,
    Telefono NVARCHAR(20) UNIQUE NULL
);

--  select per visualizzare il record di una tabella

--  SELEZIONARE TUTTE LE COLONNE DELLA TABELLA STUDENTI
SELECT * FROM Studenti;

/*
CREATE LA TABELLA Corsi (

CorsoId ........ univoco
	NomeCorso testo(100) non nullabile
	Descicrizione testo(256) nullabile
	Crediti Intero nullabile
	Durata Intero nullabile
 );
 */

CREATE TABLE Corsi(

 CorsoId INT primary key IDENTITy(1,1) not null,
 NomeCorso NVARCHAR(100) NOT NULL, 
 DESCRIZIONE NVARCHAR(256) NULL,
 CREDITI INT NULL,
 DUTATA INT NULL
);
SELECT * FROM Corsi;

-- Creazione della tabella dei Docenti
 CREATE TABLE Docenti(
	DocentiId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Nome NVARCHAR(50) NOT NULL,
	Cognome NVARCHAR(50) NOT NULL,
	Email NVARCHAR(50) UNIQUE NULL,
	Specializzazione NVARCHAR(50) NOT NULL
 );

 SELECT * FROM Docenti;

 -- Creazione della tabella Aule
 CREATE TABLE Aule(
	AulaId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	NomeAula NVARCHAR(150) NOT NULL,
	Capacita INT NOT NULL 
 );

 SELECT * FROM Aule;



 -- Inserimento dei dati 
-- INSERISCO NELLA TABLE STUDENTI

SELECT *
FROM Studenti;

INSERT INTO Studenti
   (Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
-- Rapresentano i valori da inserire
VALUES
    ('Marialourdes', 'Messa', 'm.messa@gmail.com', 'MSSML964125PAI5P', '1978/03/29', '+393475397216');

INSERT INTO Studenti
    (Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
-- Rapresentano i valori da inserire
VALUES
    ('Antonella', 'Risi', 'risi.antonella@gmail.com', 'ANTONELLA012365', '1982/11/09', '+391234569870'),
    ('Lucia', 'Cicala', 'cicala.l@gmail.com', 'LUCIACICALA01225', '2000/02/06', '+390321455697');
