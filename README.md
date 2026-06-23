# Urlaubsplaner

Eine minimalistische Web-App zur gemeinsamen Urlaubsplanung — ohne Accounts.
Eine Person erstellt ein Event, teilt den Link, alle anderen tragen ihre
verfügbaren Reisezeiträume ein. Ein Dashboard zeigt automatisch die besten
gemeinsamen Zeiträume.

Diese Anleitung führt dich Schritt für Schritt durchs Deployment — auch ohne
Programmiererfahrung. Du brauchst dafür **zwei kostenlose Konten**:
[Supabase](https://supabase.com) (Datenbank) und [Vercel](https://vercel.com)
(Hosting).

Dauer: ca. 15–20 Minuten, einmalig.

---

## Schritt 1: Supabase-Projekt anlegen

1. Gehe zu [supabase.com](https://supabase.com) und erstelle ein kostenloses Konto
   (Anmeldung z. B. mit GitHub-Account möglich).
2. Klicke auf **"New project"**.
3. Vergib einen beliebigen Projektnamen (z. B. "urlaubsplaner"), wähle ein
   Datenbank-Passwort (merken musst du es dir nicht extra, es wird hier nicht
   mehr benötigt) und eine Region in deiner Nähe (z. B. Frankfurt).
4. Warte, bis das Projekt erstellt ist (dauert ca. 1–2 Minuten).

## Schritt 2: Datenbank-Tabellen anlegen

1. Klicke im linken Menü auf **"SQL Editor"**.
2. Klicke auf **"New query"**.
3. Öffne die Datei `supabase-schema.sql` aus diesem Projekt, kopiere den
   **gesamten Inhalt** und füge ihn in das Eingabefeld ein.
4. Klicke auf **"Run"** (oder Strg/Cmd + Enter).
5. Du solltest eine Erfolgsmeldung sehen. Damit sind alle Tabellen, Sicherheits-
   regeln und Live-Update-Funktionen eingerichtet.

## Schritt 3: API-Zugangsdaten kopieren

1. Klicke im linken Menü auf das Zahnrad-Symbol **"Project Settings"**.
2. Klicke auf **"API"**.
3. Du siehst dort zwei Werte, die du gleich brauchst:
   - **Project URL** (sieht aus wie `https://xxxxxxxxxxxx.supabase.co`)
   - **anon public** Key (ein langer Text unter "Project API keys")

Halte diese beiden Werte bereit — du fügst sie in Schritt 5 bei Vercel ein.

## Schritt 4: Projekt zu GitHub hochladen

Vercel deployt am einfachsten direkt aus einem GitHub-Repository.

1. Erstelle ein kostenloses Konto auf [github.com](https://github.com), falls
   noch nicht vorhanden.
2. Erstelle ein neues, **leeres** Repository (z. B. "urlaubsplaner").
3. Lade den gesamten Inhalt dieses Projektordners in das Repository hoch.
   Falls du dich mit der Kommandozeile nicht auskennst, geht das auch bequem
   über die GitHub-Weboberfläche: Im Repository auf **"uploading an existing
   file"** klicken und alle Dateien/Ordner per Drag & Drop hochladen.

   _Tipp: Falls du Git auf der Kommandozeile nutzt:_
   ```bash
   cd urlaubsplaner-app
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/DEIN-NUTZERNAME/urlaubsplaner.git
   git push -u origin main
   ```

## Schritt 5: Bei Vercel deployen

1. Gehe zu [vercel.com](https://vercel.com) und melde dich an (am einfachsten
   mit deinem GitHub-Konto).
2. Klicke auf **"Add New..." → "Project"**.
3. Wähle dein GitHub-Repository "urlaubsplaner" aus und klicke auf **"Import"**.
4. Vercel erkennt automatisch, dass es sich um ein Next.js-Projekt handelt.
5. Klappe **"Environment Variables"** auf und trage genau diese zwei Werte ein
   (aus Schritt 3):
   - Name: `NEXT_PUBLIC_SUPABASE_URL` → Wert: deine Project URL
   - Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY` → Wert: dein anon public Key
6. Klicke auf **"Deploy"**.
7. Nach ca. 1 Minute ist die App live, und du bekommst eine URL wie
   `https://urlaubsplaner-deinname.vercel.app`.

Das ist deine permanente, eigene Web-Adresse. Diese kannst du als Startseite
verschicken (zum Event erstellen) — jedes erstellte Event bekommt dann automatisch
seinen eigenen Unterlink wie `https://urlaubsplaner-deinname.vercel.app/e/AB12CD`,
den du mit deiner Reisegruppe teilst.

---

## Lokal testen (optional, für Entwickler)

Falls du das Projekt vor dem Deployment lokal ausprobieren möchtest:

```bash
npm install
cp .env.local.example .env.local
# .env.local öffnen und die beiden Supabase-Werte eintragen
npm run dev
```

Die App läuft dann unter `http://localhost:3000`.

---

## Wie die App funktioniert

- **Keine Accounts**: Teilnehmer:innen geben nur ihren Namen ein. Eine
  zufällige ID wird lokal im Browser gespeichert, damit man bei Rückkehr zum
  selben Link wiedererkannt wird.
- **Geteilter Link**: Jedes Event bekommt einen 6-stelligen Code (z. B.
  `AB12CD`), der Teil der URL ist (`/e/AB12CD`). Wer den Link öffnet, sieht
  automatisch das richtige Event.
- **Live-Updates**: Über Supabase Realtime werden alle offenen Browserfenster
  automatisch aktualisiert, sobald jemand einen Zeitraum eintragt — ganz ohne
  Neuladen der Seite.
- **Datenschutz-Hinweis**: Da kein Login existiert, ist der Zugriff auf ein
  Event durch den geheimen Link-Code geschützt. Jede:r mit dem Link kann die
  Daten sehen und eigene Zeiträume eintragen. Für eine private Reiseplanung
  in einer Freundes-/Familiengruppe ist das ausreichend; für hochsensible
  Daten ist diese Architektur nicht gedacht.

## Kosten

Sowohl Supabase als auch Vercel bieten kostenlose Tarife ("Free Plan") an,
die für dieses Projekt (kleine Gruppen, gelegentliche Nutzung) komfortabel
ausreichen. Es fällt keine Kreditkarte und keine Zahlung an, solange du im
kostenlosen Tarif bleibst.
