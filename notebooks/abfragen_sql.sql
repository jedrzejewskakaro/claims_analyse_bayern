
/*
----- SCHADENSTRUKTUR -----

Für dieses Datenset wird nur die Tabelle mit den Schäden benötigt, da sie bereits alle relevanten Variablen enthält.

*/

SELECT 
	s.schaden_id,
	s.vertrags_id,
	s.anlagedatum,
	s.auszahlung_netto,
	s.auszahlungsdatum,
	s.meldedatum,
	s.meldekanal,
	s.schadenart_code,
	s.pruefergebnis_code,
	s.schadendatum,
	s.schliessungsdatum
FROM "public".schaeden AS s;


/*

----- SCHADENHÄUFIGKEIT -----

Da ein Schaden mehrere Rechnungen haben kann (1:N-Beziehung), wurde eine CTE verwendet. Zuerst wird pro Schaden genau ein eindeutiger Dienstleister ermittelt, um Duplikate beim anschließenden LEFT JOIN mit allen Verträgen zu vermeiden.

*/

WITH schaeden_clean AS (
	SELECT 
		s.schaden_id,
		s.vertrags_id,
		MIN(r.dienstleister_id) AS dienstleister_id,
		s.schadenort_stadt,
		s.auszahlung_netto,
		s.meldedatum
	FROM "public".schaeden AS s 
	LEFT JOIN "public".rechnungen AS r 
	ON r.schaden_id = s.schaden_id
	GROUP BY 
		s.schaden_id, 
		s.vertrags_id,
		s.schadenort_stadt,
		s.auszahlung_netto
) 

SELECT 
	v.vertrags_id,
	v.produktart,
	v.vertragsbeginn,
	v.vertragsende,
	sc.schaden_id,
	sc.dienstleister_id,
	sc.schadenort_stadt,
	sc.auszahlung_netto,
	sc.meldedatum
FROM "public".vertraege AS v 
LEFT JOIN schaeden_clean AS sc 
ON sc.vertrags_id = v.vertrags_id;

SELECT schaden_id, COUNT(*), COUNT(DISTINCT dienstleister_id)
FROM "public".rechnungen
GROUP BY schaden_id
HAVING COUNT(*) > 1;

/*

----- OPERATIVE EFFIZIENZ -----

Hier wird die Schadentabelle über einen LEFT JOIN mit der Tabelle der Sachbearbeiter verknüpft, um neben den Zeitstempeln auch die zuständige Abteilung auswerten zu können.

*/ 


SELECT
	s.schaden_id,
	s.sachbearbeiter_id,
	sb.abteilung,
	s.anlagedatum, 
	s.auszahlungsdatum,
	s.schliessungsdatum,
	s.meldekanal,
	s.gutachter_beauftragt,
	s.pruefergebnis_code
FROM "public".schaeden AS s 
LEFT JOIN "public".sachbearbeiter AS sb
ON sb.sachbearbeiter_id = s.sachbearbeiter_id;


/* 

----- RECHNUNGSPRÜFUNG -----

Zuerst werden die Rechnungen in einer CTE pro Schaden und Dienstleister aggregiert (Rechnungsanzahl, Summe der Kürzungen und Einspruchsstatus). Danach werden nur bereits ausgezahlte Schäden sowie die Stammdaten der Dienstleister hinzugefügt.

*/ 



WITH schaden_aggregation AS (
	SELECT 
		schaden_id,
		
		dienstleister_id,
		
		COUNT(beleg_id) AS anzahl_rechnungen,
		
		COALESCE(SUM(gekuerzter_betrag_gesamt), 0) AS summe_gekuerzter_betrag,
		
		BOOL_OR(einspruch_eingegangen) AS hatte_einspruch
		
	FROM "public".rechnungen
	GROUP BY schaden_id, dienstleister_id
)

SELECT 
	s.schaden_id,
	sa.dienstleister_id,
	d.stadt,
	d.ist_partnerbetrieb,
	sa.anzahl_rechnungen,
	sa.summe_gekuerzter_betrag,
	sa.hatte_einspruch,
	s.auszahlung_netto
FROM "public".schaeden AS s 

JOIN schaden_aggregation AS sa 
ON sa.schaden_id = s.schaden_id

JOIN "public".dienstleister AS d 
ON d.dienstleister_id = sa.dienstleister_id

WHERE s.auszahlungsdatum IS NOT NULL
AND s.anlagedatum IS NOT NULL;


SELECT schaden_id, COUNT(DISTINCT dienstleister_id)
FROM "public".rechnungen
GROUP BY schaden_id
HAVING COUNT(DISTINCT dienstleister_id) > 1;
