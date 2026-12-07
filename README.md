# PropertyScout

PropertyScout er en mobilapplikation, der skal gøre det nemmere for potentielle ejendomsinvestorer at opdage og vise interesse for ejendomsprojekter i Danmark. Projektet er inspireret af Fairhomes og udvikles som eksamensprojekt på 4. semester.

## Status

Appen har de funktioner, der er beskrevet i [kravene](docs/krav.md):

- Velkomstskærm med udvalgte projekter
- Danmarkskort med en pin pr. ejendomsprojekt
- Detaljeside med før/efter-billeder, plantegninger, salgstekst, nøgletal, estimeret afkast og investorpladser
- Interesseformular, der gemmer henvendelsen og sender en dansk kvittering til investoren via Resend

Data, billeder og adgangsregler ligger i Supabase. Ejendommene, tallene og teksterne er fiktive og udgør ikke et reelt investeringstilbud.

Mangler stadig: besked til JM, når der kommer en ny interesse. Se [arkitekturen](docs/arkitektur.md#stadig-åbent).

## Opstart

Projektet bruger Expo 58, React Native, React Navigation, Supabase og react-native-maps. Versionerne er fastlagt i `package-lock.json`.

1. Kopiér `.env.example` til `.env` og udfyld Supabase-projektets URL og offentlige nøgle.
2. Installér og start:

```bash
npm ci
```

```bash
npm start
```

3. Scan QR-koden med Expo Go på telefonen.

Appen er beregnet til iOS og Android; web er ikke verificeret. Edge-funktionen og mailopsætningen er beskrevet i [Resend-vejledningen](docs/resend.md). Mail- og service-role-nøgler opbevares kun som Supabase secrets og må aldrig i appen eller i git.

## Dokumentation

- [Krav og projektbeskrivelse](docs/krav.md)
- [Brugerflow](docs/brugerflow.md)
- [Arkitektur](docs/arkitektur.md)
- [ER-diagram](docs/er-diagram.md)
- [Teknisk status og dependencies](docs/teknisk-plan.md)
- [Resend-kvittering og deploy af Edge-funktionen](docs/resend.md)

## Licens

Projektet er udgivet under [MIT-licensen](LICENSE). Den eksisterende copyright-notits fra Expo-templaten er bevaret.

## Versionstags

`v0.1.0` markerer projektets klargjorte grundopsætning, ikke en færdig app. Fremtidige versioner tagges som `vMAJOR.MINOR.PATCH`: patch til rettelser, minor til nye funktioner og major til inkompatible ændringer. Opret kun et tag, når den tilhørende commit er klar; eksisterende tags flyttes ikke.
