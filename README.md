# Time. Out.

👉 **Projektseite mit Anleitung & Features:** https://alxwll.github.io/timeout/about/

Countdown-Timer als PowerPoint-Add-in. Er sitzt direkt auf der Folie und lässt sich in der Bildschirmpräsentation bedienen.

## Online stellen (GitHub Pages)
1. Neues Repo `alxwll/timeout` anlegen und alle Dateien hochladen.
2. *Settings → Pages → Deploy from branch → main / root*.
3. Prüfen: https://alxwll.github.io/timeout/ zeigt den Timer.

(Bei einem anderen Repo-Namen müssen die URLs in `manifest.xml` angepasst werden.)

## In PowerPoint installieren (Windows)
1. `manifest.xml` und `installieren.cmd` in denselben Ordner legen und `installieren.cmd` doppelklicken.
   Das Skript kopiert das Manifest nach `%LOCALAPPDATA%\TimeOut` und legt dafür einen Registry-Eintrag für deinen Benutzer an (`HKCU\Software\Microsoft\Office\16.0\WEF\Developer`).
2. PowerPoint komplett schließen und neu öffnen.
3. *Start → Add-Ins → Meine Add-Ins / Weitere Add-Ins → Entwickler-Add-Ins → Time. Out. Alex*

Entfernen geht mit `deinstallieren.cmd`.

**Falls das Add-in nicht auftaucht (Alternative über einen freigegebenen Ordner):**
1. Einen Ordner anlegen, z. B. `C:\AddIns`, und `manifest.xml` hineinlegen.
2. Rechtsklick auf den Ordner → *Eigenschaften → Freigabe → Freigeben*. Den Netzwerkpfad notieren (z. B. `\\DEIN-PC\AddIns`).
3. PowerPoint → *Datei → Optionen → Trust Center → Einstellungen für das Trust Center → Vertrauenswürdige Add-In-Kataloge*.
4. Den Pfad eintragen, *Katalog hinzufügen* wählen, *Im Menü anzeigen* anhaken, mit OK bestätigen und PowerPoint neu starten.
5. *Add-Ins → Weitere Add-Ins → FREIGEGEBENER ORDNER → Time. Out.*

## Bedienung
- **Klick** auf die Zeit: Start/Pause
- **Eingabefeld „__:__“** in der Leiste (oder Doppelklick auf die Zeit): Zeit eintippen + Enter, z. B. `60`, `7:30`, `1:30:00` oder `90s`
- **Mausrad** über der Zeit oder **↑/↓**: ±1 Minute, auch während der Timer läuft
- Schnellwahl 1/3/5/10/15/20 Minuten, **R** = Zurücksetzen
- ⚙: Modus (Countdown / Count-up / Uhrzeit), Überschrift, Text am Ende, Stil (Ring/Balken/Nur Zahlen/Scheibe), Zahlen ausblenden, Farben, Warnfarbe in der letzten Minute, Gong, Überziehung hochzählen
- Die Steuerleiste blendet sich aus, solange der Timer läuft, und kommt bei Mausbewegung zurück.
- Jeder Timer auf einer Folie speichert seine Einstellungen in der Präsentation.
- Die Seite funktioniert auch allein im Browser: `…/timeout/?min=10&label=Pause`
