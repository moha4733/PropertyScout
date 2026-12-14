# PropertyScout – Mohameds kodeeksempler

## 01 – Navigation mellem skærme

[AppNavigator.js · linje 1–40](../src/navigation/AppNavigator.js#L1-L40)

![AppNavigator.js med de fire skærme i PropertyScout](screenshots/01-navigation.png)

Jeg har samlet appens fire skærme i `AppNavigator.js`, så jeg kan styre navigationen ét sted. Med `initialRouteName="Welcome"` har jeg valgt, at appen starter på velkomstskærmen.

Jeg valgte Native Stack Navigator, fordi brugeren skal kunne gå tilbage gennem de skærme, der er åbnet. Hvis brugeren åbner en ejendom fra kortet og derefter vælger **Vis interesse**, fører det første tryk på tilbageknappen til ejendommens detaljer og det næste tilbage til kortet.

## 02 – Ejendomsdetaljer og state

[PropertyDetailsScreen.js · linje 1–20](../src/screens/PropertyDetailsScreen.js#L1-L20)

![Import af React Hooks, komponenter og funktioner til at hente ejendomsdata](screenshots/02-ejendomsdetaljer.png)

Jeg har delt detaljesiden op i mindre komponenter. For eksempel viser `PhotoGallery` billederne, mens `InvestorSeatsCard` viser investorpladserne. Jeg har samlet forespørgslerne til Supabase i [properties.js](../src/services/properties.js), så detaljesiden kan hente data ved at kalde to funktioner.

![Ejendommens ID fra route.params og de fire useState-kald](screenshots/02-state.png)

I [linje 23–30](../src/screens/PropertyDetailsScreen.js#L23-L30) læser jeg `ejendom_id` fra `route.params`. På den måde kan jeg bruge samme skærm til alle ejendomme. Med `useState` holder jeg styr på ejendommen, medierne, indlæsningen og eventuelle fejl.

## 03 – Datahentning med useEffect

[PropertyDetailsScreen.js · linje 32–69](../src/screens/PropertyDetailsScreen.js#L32-L69)

![useEffect med parallel datahentning, fejlhåndtering og oprydning](screenshots/03-useeffect.png)

Jeg bruger `useEffect` til at hente data, når detaljesiden åbner, og når `ejendom_id` ændres. Med `Promise.all` kan jeg hente ejendommen og medierne samtidig. Hvis kun medierne fejler, bruger jeg en tom liste, så brugeren stadig kan se ejendommens oplysninger.

Når ID'et ændres, eller komponenten fjernes, sætter oprydningsfunktionen `active` til `false`. Det forhindrer et forsinket svar fra en tidligere forespørgsel i at overskrive oplysningerne om den nye ejendom.

## 04 – Den valgte ejendom i Supabase

[properties.js · linje 28–58](../src/services/properties.js#L28-L58)

![Forespørgsel på ejendommens ID med getPropertyById](screenshots/04-supabase.png)

Jeg vælger de felter, detaljesiden skal bruge, med `.select()` og filtrerer på ejendommens ID med `.eq()`. Med `.maybeSingle()` får jeg et objekt, hvis ejendommen findes, og `null`, hvis ingen række matcher. Jeg sender fejl videre med `throw error`, så detaljesiden kan skelne mellem en manglende ejendom og en mislykket forespørgsel.

## 05 – Før- og efterbilleder

[PhotoGallery.js · linje 17–48](../src/components/PhotoGallery.js#L17-L48)

![Sortering af billeder og navigation i galleriet](screenshots/05-billedgalleri.png)

Jeg sorterer en kopi af billedlisten, så førbilleder kommer først, uden at ændre den liste, som detaljesiden sender ind. Med `useRef` kan jeg rulle til et bestemt billede. Når brugeren selv swiper, dividerer jeg den vandrette forskydning med billedbredden og afrunder til nærmeste indeks. Jeg gemmer indekset i state, så galleriet kan vise, hvilket billede der er aktivt.

## 06 – Nøgletal og estimeret afkast

[KeyFiguresCard.js · linje 37–71](../src/components/KeyFiguresCard.js#L37-L71)

![KeyFiguresCard modtager props og beregner årligt afkast pr. plads](screenshots/06-noegletal.png)

Jeg sender investeringsbeløb, antal pladser og afkastprocenter ind som props, så jeg kan bruge samme komponent til alle ejendomme. Jeg fordeler beløbet ligeligt på pladserne og beregner det årlige afkast for begge procentsatser. Ved 20 mio. kr. fordelt på fire pladser giver et estimeret afkast på 5–7 % eksempelvis 250.000–350.000 kr. om året pr. plads.

## 07 – Ledige investorpladser

[InvestorSeatsCard.js · linje 36–58](../src/components/InvestorSeatsCard.js#L36-L58)

![Beregning af ledige pladser og visning af status](screenshots/07-investorpladser.png)

Jeg beregner antallet af ledige pladser ved at trække de optagede fra det samlede antal. Med `Math.max` og `Math.min` holder jeg antallet af optagede pladser mellem nul og det samlede antal i visningen. Hvis tre af fire pladser er optaget, viser kortet derfor én ledig plads. Udtrykket `ledige === 1 ? 'ledig' : 'ledige'` vælger den rigtige endelse.

## 08 – Fra ejendom til interesseformular

[PropertyDetailsScreen.js · linje 131–138](../src/screens/PropertyDetailsScreen.js#L131-L138)

![Detaljesiden sender ejendommen og en funktion til InterestBar](screenshots/08-navigation.png)

Jeg sender ejendommen og en callback-funktion til `InterestBar` som props. Funktionen åbner `Contact` og sender `property.id` med som `ejendom_id`. På den måde ved formularen, hvilken ejendom henvendelsen gælder.

[InterestBar.js · linje 23–44](../src/components/InterestBar.js#L23-L44)

![Knappen Vis interesse kalder den modtagne funktion](screenshots/08-interesseknap.png)

I `InterestBar` giver jeg funktionen videre til `Pressable` med `onPress={onPress}`. Den bliver først kaldt, når brugeren trykker på **Vis interesse**. Dermed kan jeg ændre, hvor knappen fører hen, i detaljesiden uden at ændre selve knappen.
