USE ScuolaDb;

--Iscrizione di uno studente ad un corso
Select
	*
from Corsi; --CORSO (1 SQL, Base, 2 SQL Avanzato)

select * from Studenti where Nome = 'Nataly'; --42

insert into Studenti

	(Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
values
('Nathaly', 'Ornella', 'n.ornella@gmail.com', 'NTOL136569OPE0P', '1988/05/05', '+39325698741');

-- Iscrizione di uno studentead un corso (1 SQL Base, 2 SQL Avanzato)
INSERT INTO Iscrizioni
	(StudenteId, CorsoId, DataIscrizione)
Values
	(42, 1, GETDATE()),	
	(42, 2, GETDATE());

SELECT 
	s.StudenteId,
	s.Nome,
	s.Cognome,
	s.CodiceFiscale,
	c.NomeCorso,
	c.Descrizione
FROM Studenti as s
INNER JOIN Iscrizioni as i
	ON s.StudenteId = i.StudenteId
INNER JOIN Corsi as c
	ON i.CorsoId = c.CorsoId;
--where s.StudenteId = 42;

SELECT 
	s.StudenteId,
	s.Nome,
	s.Cognome,
	s.CodiceFiscale,
	ISNULL (CONVERT( NVARCHAR s.DataNascita, 103), 'N/D') AS DataNascita,
	ISNULL (c.NomeCorso,'N/S') AS NomeCorso,
	ISNULL (c.Descrizione,'N/S') AS Descrizione
FROM Studenti as s
LEFT JOIN Iscrizioni as i
	ON s.StudenteId = i.StudenteId
LEFT JOIN Corsi as c
	ON i.CorsoId = c.CorsoId
where c.NomeCorso IS NULL;





SELECT 
	s.StudenteId,
	s.Nome,
	s.Cognome,
	s.CodiceFiscale,
	ISNULL(CONVERT(NVARCHAR,i.dataIscrizione, 105), GetDate()) as DataIscrizione,
	ISNULL(CONVERT(NVARCHAR, s.DataNascita, 109), 'N/D') AS DataNascita,
	ISNULL(CONVERT(NVARCHAR, YEAR(s.DataNascita), 100), 'N/D') AS Anno,
	ISNULL(CONVERT(NVARCHAR, MONTH(s.DataNascita), 100), 'N/D') AS Mese,
	ISNULL(CONVERT(NVARCHAR, DAY(s.DataNascita), 100), 'N/D') AS Giorno,
	ISNULL(c.NomeCorso, 'N/S') AS NomeCorso,
	ISNULL(c.Descrizione, 'N/S') AS Descrizione
FROM Studenti as s
LEFT JOIN Iscrizioni as i
	ON s.StudenteId = i.StudenteId
LEFT JOIN Corsi as c
	ON i.CorsoId = c.CorsoId
ORDER BY s.Nome ASC;


-- DISTINCT  serve per rimuovere duplicati--

SELECT DISTINCT -- CorsoId,
	NomeCorso,
	Descrizione,
	Crediti,
	Dutata,
FROM Corsi;

INSERT INTO Corsi
	(NomeCorso, Descrizione, Crediti, Dutata)
VALUES
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120),	
	('SQL Server Base', 'Introduzione ai database e SQL', 9, 120);

-- UPDATE per modificare
/*
	update tabella
	set colonna = nuovo valore
	where = condizione
*/

SELECT * 
FROM Corsi
where CorsoId IN(32,60,61);

update Corsi
set NomeCorso = 'Corso Base R',
	Descrizione ='Corso programazione in ML' 
where CorsoId =32;

update Corsi
set NomeCorso= 'Corso informatico base',
	Descrizione = 'Installazione e configurazione del sistema operativo',
where CorsoId >=34;





-- Esercizio 1:
-- Modificare la durata del corso "Corso Informatico base" dove l'id =47

SELECT * FROM Corsi;

update Corsi
set Dutata = '100'
where CorsoId =47;


-- ESERCIZIO 2:
-- modificare un corso in base all'Id es: 50

update Corsi
set NomeCorso= 'Corso Informatico Avanzato'
Where CorsoId= 50

SELECT * FROM Corsi;



/*

	Delete per eliminare un record in base ad una condizione

	Esempio:
		DELETE FROM tabella
		WHERE Condizioni di ricerca

*/
-- Da non fare Solo così
DELETE FROM Corsi

 --ma

DELETE FROM Corsi
WHERE CorsoId = 61;


--store procedure
