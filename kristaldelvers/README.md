# Kristaldelvers

Een origineel ondergronds mijnbouw-strategiespel in 3D voor de browser (three.js), geïnspireerd door het genre van de late jaren '90: je geeft opdrachten, je delvers voeren ze zelf uit.

Open `index.html` in een browser, meer is niet nodig. Het werkt met muis en toetsenbord en op een touchscreen.

## Spelen
- **Zelf werken**: zonder opdracht boren delvers zelf (kristaladers eerst) en ruimen ze puin op. In te stellen via het menu: Zelf boren Uit / Alleen aders / Alles, Puin zelf ruimen Aan / Uit.
- **Boren**: markeer muren. Jouw markeringen gaan altijd voor.
- **Ruimen**: puin opruimen levert erts op en maakt de vloer bebouwbaar.
- **Bouwen**: Opslagdepot, Luchtzuiveraar, Werkplaats (Turboboor), Voertuigdok, Wachttoren, Lichtmast.
- **Voertuigen** (via het Voertuigdok, een vrije delver stapt vanzelf in):
  - Boormachine: boort 3× zo snel, ook harde rots
  - Puinschuiver: ruimt puin in een paar tellen
  - Transportwagen: snel, 4 stuks lading
  - Verkenner: snelle buggy die zelf onbekend gebied opzoekt; een sonarpuls maakt verborgen grotten zichtbaar
  - Koelwagen: koelt lava af tot puin, tegen kruipende lava
  - Zwaar Dok (uitbreiding van het Voertuigdok) ontgrendelt:
    - Rotsvreter: zware boortank, 6× zo snel
    - Kristaltruck: zesbaks-vrachtwagen, 8 stuks lading
    - Kruiperjager: rupsvoertuig dat rotskruipers achtervolgt en wegzapt
- **Kies**: selecteer een delver en tik op een doel om die delver direct te sturen.
- Doel per missie staat bovenin. Haal het voordat de zuurstof (of de tijd) op is.

- **Grote ploegen**: tot 30 delvers, ook per vijf te teleporteren. Bij een bouwplaats worden meteen bouwers opgeroepen (tot drie tegelijk); is iedereen aan het rijden, dan stapt de dichtstbijzijnde bestuurder even uit.
- **Extra Basiskampen**: tot vier kampen, elk goed voor 30 delvers, met eigen teleporter en afleverpunt.
- **Upgradetoren**: kies een verbetering (motor, gereedschap, laadbak, drie niveaus; kost alleen erts) en alle voertuigen komen één voor één langs.
- **Gebouwen verbeteren**: elk gebouw heeft drie niveaus, te betalen met alleen erts. Je ziet het niveau aan de hoekpalen.
- **Briefing tijdens het spel**: tik op de balk linksboven of kies Briefing in het menu.
- **Automatisch opslaan**: een lopende missie wordt in de browser bewaard en staat op het startscherm klaar.
- **Terugsturen en slopen**: voertuigen en gebouwen geven alle kristallen en de helft van het erts terug. Zijn er echt te weinig kristallen over, dan schudt een aardschok nieuwe los.

## Grafisch
- Doorlopend rotslandschap (geen losse blokken), per stuk opnieuw opgebouwd waar de kaart verandert
- Eigen shaders voor stromende lava en water, HDR-weergave met bloom, zachte schaduwen
- Zeven gedetailleerde gebouwen met verlichte ramen en bewegende onderdelen, samengevoegd per materiaal
- Levende 3D-mijn achter het startscherm
- Beeldkwaliteit Mooi/Snel in het menu; op trage toestellen schakelt het spel zelf naar Snel

## Mechanics
- Taakwachtrij met automatische toewijzing en BFS-padvinding
- Fog of war: verborgen grotten worden zichtbaar zodra je erin doorbreekt
- Muren zonder steun storten vanzelf in, en brokkelsteen kan instorten
- Zuurstofverbruik per delver, het kamp heeft lucht voor 4 delvers, elke Luchtzuiveraar voor 8 extra
- Rotskruipers komen uit de wanden en stelen kristallen, Wachttorens zappen ze
- Verdwaalde delvers terugvinden in latere missies
- 10 missies met verschillende doelen: kristallen, erts, delvers redden, een buitenpost bouwen, met of zonder tijdslimiet
- 5 moeilijkheden voor alle missies: Ontspannen (geen zuurstofnood, geen kruipers, geen tijdsdruk), Makkelijk, Normaal, Zwaar en Nachtmerrie. Beste tijden per moeilijkheid.
- Kruipende lava in sommige missies, en taaiere rotskruipers in de latere
- **Vrij spel**: eindeloos nieuwe, willekeurig opgebouwde mijnen. Kies grootte, moeilijkheid, opdracht, rotskruipers, kruipende lava en tijdslimiet. Elke mijn heeft een mijncode (bijv. `E5QBAI-M1S101`) om hem opnieuw te spelen of te delen. Plus elke dag een vaste **Mijn van de dag**.
- Voortgang wordt bewaard in `localStorage`

## Besturing
| Actie | Muis/toetsenbord | Touch |
|---|---|---|
| Actie uitvoeren | linksklik | tik |
| Camera | rechts slepen / WASD / pijltjes | slepen |
| Zoom | scrollwiel / + - | knijpen |
| Camera draaien | Q / E / knoppen rechts | twee vingers draaien |
| Helderheid (3 standen) | L / zonnetje rechts | zonnetje rechts |
| Meerdere muren markeren | links slepen met Boren | — |
| Gereedschap | 1–5 | toolbar |
| Pauze / snelheid | spatie / F | knoppen rechtsboven |
