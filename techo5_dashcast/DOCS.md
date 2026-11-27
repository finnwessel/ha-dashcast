# TECHO5 dashcast

Rendert Home-Assistant-Dashboards in einem Headless-Chrome und streamt sie verschlüsselt auf
TECHO5-Geräte (Echo Show mit [TECHO5](https://github.com/HuskerMinion/techo5)). Eigene Karten
und Themes erscheinen genau wie im Browser.

## Einrichten

1. In HA einen eigenen Benutzer **ohne Administratorrechte** anlegen (Einstellungen → Personen →
   Benutzer), einmal damit anmelden und im Profil unter *Sicherheit* ein langlebiges Zugriffstoken
   erstellen. Dashboards erscheinen so, wie dieser Benutzer sie sieht.
2. Optionen setzen:
   - `ha_url`: wie der Browser in der App HA erreicht – Standard `http://homeassistant:8123`.
     Läuft HA auf Port 80, **ohne Port** eintragen (`http://homeassistant`): mit `:80` passt die
     gespeicherte Anmeldung nicht zur Adresse der Seite, und es erscheint der Login-Bildschirm.
   - `ha_token`: das Token aus Schritt 1.
   - `dashcast_key`: ein langer Zufallstext. Derselbe Schlüssel kommt am Gerät in die Einrichtung.
   - `warm_for` / `warm_count`: wie lange und wie viele Dashboards nach dem Ausschalten eines Screens
     bereitgehalten werden (je ca. 150–250 MB RAM).
3. App starten.
4. Am Gerät (Setup-Seite → *Connections*): **Dashboard server** = `<IP von HA>:9555` und denselben
   Schlüssel. In HA am Gerät **Dashboard** = *Streamed* und **Dashboard to show** wählen.

Port 9555 nie im Router freigeben. Custom Cards laufen im Browser der App mit den Rechten des
Token-Benutzers – nur vertrauenswürdige Karten installieren.
