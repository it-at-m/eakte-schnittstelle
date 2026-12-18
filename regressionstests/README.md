# Integrationstests

Hier findet man die Schnittstellentests. Dazu gehören die Tests gegen REST-EAI Schnittstelle, aber auch die SOAP Schnittstelle gegen das DMS. Die Testfälle werden auf Basis vom Softwarenentwicklungsprozess Behavior Driven Development anhand von Cucumber geschrieben. 

## Behavior Driven Development
Vereint die Prinzipien von Domain-Driven Design und Test-Driven Development

**Domain-Driven Design**: Schwerpunkt liegt bei der Fachlogik der Anwendung. Fachliche Zusammenhänge werden in einer Geschäftslogiksicht abgebildet.​

**Test-Driven Development**: Entwicklung eines Tests, bevor die eigentliche Entwicklung der Software stattfindet. 

- Standardisierte Sprache für Abläufe
- Einfache Sprache

- Grundstruktur wird mithilfe eines Schlüsselworts vorgegeben

Die Testfälle werden in natürlicher Sprache verfasst und sind somit von gut für Menschen lesbar. 
Es gibt eine Syntax nach denen Testfälle geschrieben werden: die **Gherkin Syntax**.

Es gibt:
- **Given/Angenommen** - Vorbedingung eines Beispiels
- **When/Wenn** - Aktion die Ausgeführt wird
- **Then/Dann** - Erwartete Reaktion des Systems
- **But/Aber** - Erwartete Reaktion in negativer Weise
- **And/Und** - in Verbindung mit anderen Schlüsselworten um diese zu ergänzen


Für ausführliche Details zum Behavior Driven Development sei aus diese Webseite verwiesen:
[Ryte Wiki BDD](https://de.ryte.com/wiki/Behavior_Driven_Development)


## Cucumber
Cucumber ist ein Behavior Driven Development Tool. Mithilfe von Cucumber können automatisierte Tests erstellt werden. 
Dabei fungiert Cucumber Adapter-Framework, welches die einzelnen Schritte der Testszenarien der Featuredatei 
(ein Zusammenschluss aus mehreren Testszenarien) mit der zugehörigen Implementierung verknüpft.

[Webseite Cucumber](https://cucumber.io/)

## Rest Assured
Rest Assured ist eine Bibliothek zum testen von REST APIs in Cucumber. Sie bietet die Möglichkeit einfach Requests abzusenden und die Antwort direkt zu überprüfen.

[Dokumentation zur Verwendung von Restassured](https://github.com/rest-assured/rest-assured/wiki/Usage)

# Ausführung der Tests
Um alle Tests auszuführen, gibt es einen Testrunner. Dieser befindet sich hier: `src/test/java/RunCucumberTest.java`. 
Über Tags kann angegeben werden, welche Testfälle ausgeführt werden sollen. Es gibt die folgenden Tags:
* `@resteai`: Alle Testfälle für die REST EAI
* `@eakte`: Alle Testfälle für das DMS/eAkte
* tbc für SOAP EAI

Diese Tags müssen in dem Testrunner (`RunCumberTest.java`) in einer Konfiguration referenziert werden. Dann werden nur die Tests ausgeführt, die diesen Tag enthalten.
Unter dem Testrunner wurden 2 Konfigurationen eingefügt: Eine Ausführung für alle REST EAI Tests und eine Ausführung für alle eAkte/DMS Tests. 
Entsprechend müssen diese Konfigurationen einkommentiert werden.


Konfiguration um die Testfälle für die **eAkte/DMS** ausführen zu lassen:
```text
@ConfigurationParameter(key = FILTER_TAGS_PROPERTY_NAME, value = "@eakte and not @ignorieren")
```

Konfiguration um die Testfälle für die **REST EAI** ausführen zu lassen:
```text
@ConfigurationParameter(key = FILTER_TAGS_PROPERTY_NAME, value = "@resteai and not @ignorieren")
```
Nach der Konfiguration können die Tests über die Console über den folgenden Befehl ausgeführt werden:
```bash
  mvn test
```
Weiterhin gibt es die Möglichkeit den Testrunner direkt im IntelliJ auszuführen.

# Weitere Informationen
Detaillierte Informationen über das gesamte Projekt findet man auf der Confluence-Seite und den darunter liegenden Seiten: https://confluence.muenchen.de/x/sRIfGQ

# Verfügbare Testschritte 
Weitere Details und alle Testschritte gibt es auf der Confluence-Seite: https://confluence.muenchen.de/x/5hcfGQ

