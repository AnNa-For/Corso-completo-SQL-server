use ScuolaDb



/*
    Lista di JOIN in sql
        JOIN / INNER JOIN
        LEFT JOIN
        RIGTH JOIN 
        FULL JOIN
*/

SELECT 
    s.Nome + ' ' + s.Cognome  AS [Nome completo dello studente],
    c.NomeCorso AS [Nome del corso],
    c.Descrizione AS [Descrizione del corso],
    c.Dutata,
    d.Nome + ' ' + d.Cognome  AS [Nome completo del docente]
FROM Studenti s, Corsi c, Iscrizioni i, Lezioni l, Docenti d,

Where s.DataNascita is null;



-- JOIN / INNER JOIN
/*
SELECT
	colonne
FROM tabella1
JOIN tabella2
	ON tabella1.colonna_tabella1_Id = tabella2.colonna_tabella2_Id

	Studenti
		sudenteId = 1;

	Iscrizioni
		studenteId = 1;

*/

-- ESEMPIO


SELECT 
	*
FROM Studenti AS s
JOIN Iscrizioni AS i
	ON s.StudenteId = i.StudenteId;


-- ES: Restituire la lista degli studenti scritti senza data di nascita

SELECT
    *
FROM Studenti AS s
    JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
WHERE s.DataNascita is NULL; -- STUDENTI SENZA ATA DI NASCITA


-- ES: Restituire la lista degli studenti scritti senza data di nascita
SELECT
    *
FROM Studenti AS s
    JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
WHERE s.DataNascita is NOT NULL;


-- Restituire la lista degli studenti scritti almeno ad un corso 
-- Campi da visualizzare: 
-- (Nome completo dello studente, Codice Fiscale, Data di Nascita, Nome del Corso e la descrizione del corso

SELECT
    s.Nome + ' ' + s.Cognome AS [Nome completo dello studente],
    s.CodiceFiscale AS [Codice Fiscale], 
    s.DataNascita AS [Data di Nascita], 
    --CORSI--
    c.NomeCorso AS [Nome del Corso], 
    c.Descrizione AS [descrizione del corso]
FROM Studenti AS s
INNER JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
INNER JOIN Corsi AS c
    ON c.CorsoId = i.CorsoId;


-- Restituire la lista dei docenti con i corsi e l'aula

SELECT
    d.Nome + ' ' + d.Cognome AS [Nome completo del docente],
    d.Specializzazione AS [Materia],
    c.NomeCorso AS [Nome del corso],
    c.Descrizione,
    a.NomeAula,
    c.Dutata
FROM Docenti AS d 
INNER JOIN DocentiCorso AS dc
    ON d.DocenteId = dc.DocenteId
INNER JOIN Corsi AS c
    ON c.CorsoId = dc.CorsoId
INNER JOIN Lezioni AS l
    ON l.CorsoId = c.CorsoId
INNER JOIN Aule a
    ON l.AulaId = a.AulaId
ORDER BY [Nome completo del docente] ASC;
