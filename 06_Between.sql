USE ScuolaDb;

/*
	BETWEEN 
	Seve per filtrare tra valori
	compresi in un intervallo

	Es:
		SELECT
		     colonne
		FROM tabella
		where colonna BETWEEN valore 1 AND valore2
	
*/
--
SELECT
	*
FROM Corsi
WHERE Crediti = 7 AND Crediti = 10 OR Crediti = 30; 

--- MEGLIO FARE QUESTO---

SELECT
	*
FROM Corsi
WHERE Crediti BETWEEN 7 AND 30;

