# INTERLIS Lab

Fünf Übungen mit Startmodell, Hinweisen und Musterlösung unter `docs-src/labs`.
Die Prüfung läuft im Browser. Für lokale Änderungen die benachbarten Checkouts
`interlis-web`, `interlis-lab-web-component`, `docs_interlis_guru` und `thoth` verwenden.
Zuerst die Buildvoraussetzungen im README der Komponente erfüllen.

Mit `./scripts/build.sh` die lokale Ausgabe unter `build/site` erzeugen.
`./scripts/serve.sh 8092` startet die Vorschau. Änderungen an der Komponente
erfordern einen neuen Build. Die fünf Seiten werden einzeln geprüft.

Der CI-Build bezieht das gemeinsame Archiv über `COMPONENT_RELEASE_BASE`.
Die Datei `components.lock.json` muss derjenigen im Portal entsprechen.
Für einen Build ohne Werkzeug-Checkouts das geprüfte Archiv mit
`./scripts/install.sh /pfad/zum/archiv.tar.gz` installieren und anschliessend
`java -jar build/biblios.jar build --config biblios.yml` starten.
