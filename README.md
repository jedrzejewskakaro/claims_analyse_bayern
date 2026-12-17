# claims_analyse_bayern

Analyse der Schadenabwicklung in der Kfz-Versicherung


Ziel des Projekts

Dieses Projekt zeigt eine strukturierte Datenanalyse der Schadenabwicklung in der Kfz-Versicherung. Ziel ist es, Muster bei Schadenhöhe, Durchlaufzeiten, Meldekanälen und Rechnungskürzungen zu erkennen und daraus praxisnahe Empfehlungen zur Prozessoptimierung und Automatisierung abzuleiten.

Daten (DSGVO)

Da reale Versicherungsdaten strengen Datenschutzvorgaben (DSGVO) unterliegen, wurden für diese Analyse realitätsnahe synthetische Datensätze mit rund 30.000 Schadenfällen generiert. Sie bilden typische Strukturen aus Schadenstruktur, Schadenfrequenz, operativer Effizienz und Rechnungsprüfung ab.

Verwendete Tools und Methoden

- Python: pandas, numpy, scipy.stats, matplotlib, seaborn
- PostgreSQL
- Methoden: Datenvalidierung und -bereinigung, explorative Datenanalyse (EDA), Ausreißeranalyse (IQR), nicht-parametrische Korrelationsanalyse, Visualisierung


Wichtigste Schlussfolgerungen

- Potenzial für Dunkelverarbeitung

Standardisierte Kleinschäden (vor allem in der Teilkasko sowie über App und Webseite) weisen die kürzesten Regulierungszeiten auf und eignen sich ideal für eine weitgehende Automatisierung.

- Prozess-Engpässe identifizieren

Telefonische und über Makler gemeldete Schäden sowie vereinzelte Laufzeit-Ausreißer in allen Abteilungen binden viele Ressourcen und erfordern klarere Vorgaben und optimierte digitale Formulare.

- Auffälligkeiten bei Dienstleistern und Regionen

Regionale Unterschiede bei Einsprüchen (z. B. Fürth) sowie zwei klar getrennte Gruppen bei den Rechnungskürzungen der Dienstleister bieten konkrete Ansatzpunkte für vertiefende Prüfungen.
