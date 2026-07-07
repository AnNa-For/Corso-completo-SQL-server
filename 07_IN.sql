USE ScuolaDb;

/*
	IN (LISTA)

	LISTA (PANE, POMODORO, UOVA, SALAME, CARCIOFO, CAVOLO...)

*/;

SELECT
    *
FROM Corsi 
WHERE Crediti IN(5, 10, 7, 8, 30); 

SELECT
    *
FROM Corsi 
WHERE NomeCorso IN ('Angular', 'MySQL', 'Web HTML CSS', 'Git e Versioning');  ;
