-- PropertyScout: Udkast til salgsindhold (fiktivt eksamensindhold – ret frit).
-- Kør i SQL Editor for at opdatere teksterne.

UPDATE public."EJENDOM" SET
    overskrift = 'Fra slidt murstensejendom til moderne byhus',
    salgstekst = 'En klassisk murstensejendom på hjørnegrund totalrenoveres til lyse boliger med store vinduespartier og tagterrasse.',
    fordele = ARRAY[
        'Tydeligt værdiløft gennem totalrenovering',
        'Roligt boligkvarter tæt på Esbjerg centrum',
        'Moderne boliger med altaner og tagterrasse'
    ],
    boligtype = 'Ejerlejligheder', antal_boliger = 6, areal_m2 = 85, forventet_faerdig = 2028
WHERE navn = 'Boligprojekt Esbjerg';

UPDATE public."EJENDOM" SET
    overskrift = 'Byliv ved åen i hjertet af Aarhus',
    salgstekst = 'Kompakte byboliger på Åboulevarden med cafeer, butikker og uddannelsessteder lige uden for døren.',
    fordele = ARRAY[
        'Centralt beliggende ved Aarhus Å',
        'Små boliger, der er nemme at udleje',
        'Stor efterspørgsel fra studerende og unge'
    ],
    boligtype = 'Ejerlejligheder', antal_boliger = 10, areal_m2 = 55, forventet_faerdig = 2027
WHERE navn = 'Boligprojekt Aarhus';

UPDATE public."EJENDOM" SET
    overskrift = 'Midt i Aalborgs puls',
    salgstekst = 'Moderniserede lejligheder i gåafstand til Jomfru Ane Gade, havnefronten og byens uddannelser.',
    fordele = ARRAY[
        'Gåafstand til centrum og havnefront',
        'Attraktiv for studerende og unge par',
        'Renovering, der løfter boligernes standard'
    ],
    boligtype = 'Ejerlejligheder', antal_boliger = 10, areal_m2 = 60, forventet_faerdig = 2027
WHERE navn = 'Boligprojekt Aalborg';

UPDATE public."EJENDOM" SET
    overskrift = 'Moderne boliger på Islands Brygge',
    salgstekst = 'Lyse lejligheder tæt på havnebadet, metroen og Amager Fælled – en af Københavns mest efterspurgte bydele.',
    fordele = ARRAY[
        'Eftertragtet beliggenhed tæt på vandet',
        'Kort vej til metro og indre by',
        'Stabil efterspørgsel på boliger i København'
    ],
    boligtype = 'Ejerlejligheder', antal_boliger = 12, areal_m2 = 70, forventet_faerdig = 2028
WHERE navn = 'Boligprojekt København';

UPDATE public."EJENDOM" SET
    overskrift = 'Klassisk bygård i Odense centrum',
    salgstekst = 'En karakterfuld bygård på Nørregade moderniseres med nye køkkener, bad og energiforbedringer.',
    fordele = ARRAY[
        'Central placering tæt på banegården',
        'Karakterfuld ejendom med moderne standard',
        'Energiforbedringer, der sænker driftsudgifterne'
    ],
    boligtype = 'Ejerlejligheder', antal_boliger = 8, areal_m2 = 75, forventet_faerdig = 2027
WHERE navn = 'Boligprojekt Odense';

UPDATE public."EJENDOM" SET
    overskrift = 'Havneliv tæt på Roskilde Fjord',
    salgstekst = 'Nye boliger ved havnen med udsigt mod fjorden og kort afstand til domkirken og stationen.',
    fordele = ARRAY[
        'Naturskøn beliggenhed ved fjorden',
        'Kort togtur til København',
        'Populært område for familier og pendlere'
    ],
    boligtype = 'Ejerlejligheder', antal_boliger = 9, areal_m2 = 90, forventet_faerdig = 2028
WHERE navn = 'Boligprojekt Roskilde';

UPDATE public."EJENDOM" SET
    overskrift = 'Søernes by med boliger i centrum',
    salgstekst = 'Rummelige lejligheder midt i Silkeborg, tæt på gågaden, Langsøen og naturen omkring byen.',
    fordele = ARRAY[
        'Centralt i en by med høj livskvalitet',
        'Rummelige boliger til familier',
        'Natur og søer lige uden for døren'
    ],
    boligtype = 'Ejerlejligheder', antal_boliger = 7, areal_m2 = 100, forventet_faerdig = 2028
WHERE navn = 'Boligprojekt Silkeborg';

UPDATE public."EJENDOM" SET
    overskrift = 'Byboliger ved Vejles gågade',
    salgstekst = 'Moderniserede lejligheder i Vejles handelsliv med kort vej til fjorden og stationen.',
    fordele = ARRAY[
        'Beliggenhed midt i byens handelsliv',
        'Vækstby i Trekantområdet',
        'Kort vej til fjorden og stationen'
    ],
    boligtype = 'Ejerlejligheder', antal_boliger = 8, areal_m2 = 65, forventet_faerdig = 2027
WHERE navn = 'Boligprojekt Vejle';
