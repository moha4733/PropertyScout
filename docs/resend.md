# Resend-kvittering for interesse

Interesseformularen kalder `src/services/interests.js`, som sender indholdet til Supabase Edge Function `submit-interest`. Funktionen validerer input, gemmer i `INTERESSETILKENDEGIVELSE`, henter ejendommens data og vælger først et medie af typen `foto` med `fase='efter'`. Hvis ejendommen ikke har et efter-renoveringsfoto, bruges den eksisterende sorteringsbaserede fotoudvælgelse. Funktionen sender derefter en dansk HTML-kvittering via Resend. Mailen bruger et inline SVG-brandmærke, der matcher det tegnede PropertyScout-logo i appens velkomstskærm. Ejendommens `filsti` skal være en HTTPS URL eller en sti i en offentlig Supabase Storage bucket med navnet `ejendomsmedier`. Hvis ejendommen ikke har et foto, sendes kvitteringen stadig uden ejendomsbilledet.

Migrationen `202612070001_interest_protection.sql` tilføjer et unikt request-id og en server-side grænse på fem indsendelser pr. IP pr. time. En Resend-fejl bevarer interessen og sætter `investor_mailstatus` til `fejlet`.

## Deploy

Kør fra projektroden:

```bash
supabase login
supabase link --project-ref <projekt-ref>
supabase db push
supabase secrets set RESEND_API_KEY=<Resend-nøgle> EMAIL_FROM="PropertyScout <kontakt@dit-verificerede-domæne.dk>"
supabase functions deploy submit-interest
```

`EMAIL_FROM` skal være på et domæne, der er verificeret hos Resend. Supabase stiller `SUPABASE_URL` og `SUPABASE_SERVICE_ROLE_KEY` til rådighed for funktionen automatisk. Ingen mail- eller service-role-nøgler skal ind i appen eller GitHub. Appens offentlige værdier `EXPO_PUBLIC_SUPABASE_URL` og `EXPO_PUBLIC_SUPABASE_ANON_KEY` sættes lokalt i `.env.local`.

## Test

Kontrollér at tabellerne `EJENDOM`, `EJENDOMSMEDIE` og `INTERESSETILKENDEGIVELSE` findes. Indsend formularen fra appen med en testadresse, du kontrollerer. Bekræft interesse-rækken, `investor_mailstatus='sendt'` og e-mailen i Resend. Hvis ejendommen har et `foto` med `fase='efter'`, skal det vises; ellers bruges det første foto efter den eksisterende sortering. Kontrollér også, at kvitteringen stadig sendes, når ejendommen ikke har et foto. Hvis Resend fejler, skal rækken stadig findes med `investor_mailstatus='fejlet'`.

Lokal kørsel:

```bash
supabase functions serve submit-interest --env-file supabase/.env.local
```

POST til `http://localhost:54321/functions/v1/submit-interest` med header `Content-Type: application/json` og JSON-felterne `ejendom_id`, `navn`, `email`, `telefon` (valgfri) og `request_id` (UUID v4). Supabase CLI kræver normalt også `Authorization: Bearer <anon-key>` for lokal kørsel. Gentag samme `request_id` for at kontrollere idempotens. Seks indsendelser fra samme IP inden for en time skal give HTTP 429 på den sjette.
