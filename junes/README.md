# PropertyScout – Individuel aflevering

**Navn:** Junes El-Sayed  
**Fag:** Mobile Development  
**Semester:** 4. semester

## Projektbeskrivelse

PropertyScout er en mobilapp, der gør det nemmere for potentielle investorer at finde boligprojekter i Danmark. Brugeren kan se ejendomme på et kort, læse om projekterne og sende en interessetilkendegivelse.

Appen er udviklet med React Native, Expo og Supabase.

## Min del af projektet

Jeg har primært arbejdet med databaseintegration, hentning af ejendomsdata og billeder, interesseformularen, mailintegration og sikkerhed.

## Screenshots af appen

[Screenshots af PropertyScout](../docs/screenshots/app/)

## Kodeforklaringer

### 1. Forbindelse til Supabase

![Supabase-forbindelse](screenshots/01-supabase-forbindelse.webp)

Her opretter jeg forbindelsen til Supabase med `createClient()`. URL'en og den offentlige API-nøgle hentes fra miljøvariabler i `.env`-filen. Klienten eksporteres, så den kan bruges i resten af appen.

### 2. Hentning af ejendomme

![Hentning af ejendomme](screenshots/02-hent-ejendomme.webp)

Jeg bruger funktionen `getProperties()` til at hente ejendomme fra databasen. Med `select()` vælger jeg de relevante oplysninger som navn, adresse og koordinater. Koordinaterne bruges til at placere ejendommene på kortet.

### 3. Hentning af ejendomsdetaljer

![Ejendomsdetaljer](screenshots/03-hent-ejendomsdetaljer.png)

Når brugeren vælger en ejendom, bruger jeg dens ID til at hente oplysninger om det valgte projekt. Med `eq()` filtrerer jeg efter ID'et, så den rigtige ejendom vises.

### 4. Hentning af ejendomsmedier

![Ejendomsmedier](screenshots/04-hent-ejendomsmedier.png)

Her henter jeg billeder og plantegninger til den valgte ejendom. Jeg bruger `Promise.all()` til at hente mediernes URL'er asynkront. Medier uden en URL filtreres fra.

### 5. Interesseformular

![Interesseformular](screenshots/05-interesseformular.png)

Jeg bruger `TextInput` til at oprette felter til navn, e-mail og telefonnummer. Telefonnummeret er valgfrit. Send-knappen deaktiveres under afsendelsen for at undgå gentagne tryk.

### 6. Håndtering af formularen

![Formularhåndtering](screenshots/06-formular-haandtering.png)

Jeg bruger `useState` til at håndtere formularens tilstand. Når brugeren trykker på send-knappen, kaldes `onSubmit()`. Med `try`, `catch` og `finally` håndterer jeg succes, fejl og loading.

### 7. Afsendelse af interesse

![Afsendelse af interesse](screenshots/07-afsendelse-af-interesse.png)

Her sender jeg formularens oplysninger til en Supabase Edge Function. Jeg genererer også et request-ID, som bruges til at beskytte mod dobbeltindsendelser med samme ID.

### 8. Backend-validering

![Backend-validering](screenshots/08-backend-validering.png)

Jeg validerer oplysningerne på serveren, inden de gemmes i databasen. Her kontrollerer jeg navn, e-mail, telefonnummer og ID'er. Ved ugyldige oplysninger returneres HTTP-statuskode 400.

### 9. Rate limiting

![Rate limiting](screenshots/09-rate-limiting.png)

Jeg bruger rate limiting til at begrænse spam gennem interesseformularen. IP-adressen hashes med SHA-256 og bruges til at kontrollere antallet af henvendelser. Hvis grænsen overskrides, returneres HTTP-statuskode 429.

### 10. Gem interesse i databasen

![Gem interesse](screenshots/10-gem-interesse.png)

Her gemmer jeg brugerens kontaktoplysninger i tabellen `INTERESSETILKENDEGIVELSE`. Henvendelsen kobles til den valgte ejendom gennem dens ID. Et unikt request-ID beskytter mod gentagen lagring med samme ID.

### 11. Resend-mailintegration

![Resend-mailintegration](screenshots/11-resend-mail.png)

Jeg bruger Resends API til at sende en automatisk bekræftelsesmail til investoren. Mailen indeholder oplysninger om ejendommen. Mailstatus opdateres i databasen. Hvis mailen fejler, er interessen stadig gemt.

### 12. Row Level Security

![Row Level Security](screenshots/12-row-level-security.png)

Her aktiverer jeg Row Level Security (RLS) på de tre centrale tabeller. RLS bruges sammen med adgangspolitikker til at styre adgangen til data og beskytte investorernes kontaktoplysninger.

### 13. Spambeskyttelse i databasen

![Spambeskyttelse](screenshots/13-database-spambeskyttelse.png)

Jeg bruger en SQL-funktion til at begrænse antallet af henvendelser til fem inden for en timeperiode pr. IP-hash. Offentlige brugerroller har ikke adgang til funktionen, som kan kaldes fra backend med `service_role`.

## Test

Jeg har testet appen på min telefon gennem Expo Go. Jeg har testet hentning af ejendomme, visning af billeder, indsendelse af interesseformularen og modtagelse af en bekræftelsesmail.

Mailen er testet med en testadresse, da afsendelse til vilkårlige modtagere kræver domæneverificering hos Resend.

## Fremtidig udvikling

Appen kan senere udvides med administration af investorpladser og automatisk besked til JM, når en investor viser interesse.

## Konklusion

Gennem projektet har jeg fået mere erfaring med React Native, Supabase og API-integrationer. Jeg har især lært, hvordan frontend og backend kommunikerer, og hvordan jeg kan arbejde med validering, fejlhåndtering og databasesikkerhed.
