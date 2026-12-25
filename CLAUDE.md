# Kristaldelvers

3D-mijnbouwspel (real-time strategie) voor in de browser. Alles staat in `kristaldelvers/`.
Online: https://claude.ai/artifact/VAkdJXdjZeV7xbdu1VKxS7 (openbaar, dus elke update is meteen voor iedereen zichtbaar).

## Samenwerken
- Praat Nederlands, informeel en direct. Alle tekst in het spel is ook Nederlands.
- Ideeën komen vaak kort en met typefouten. Kies de logische uitleg, bouw het en zeg wat je hebt aangenomen. Vraag alleen iets als het echt twee kanten op kan.
- Snel kunnen spelen is het belangrijkste. Houd wijzigingen klein, en zeg na afloop kort wat er nieuw is en wat je hebt getest.
- Wees eerlijk over wat niet getest is. Snelheid op een echte telefoon is hier niet te meten.

## Eigen spel
Kristaldelvers is een eigen spel, geen remake. De speler houdt van oude mijnbouwspellen en zegt soms "raiders", maar in het spel heten ze **delvers**. Verzin eigen namen, figuren, machines, missies, beeld en geluid; neem niets over uit bestaande spellen.

## Techniek
- Eén bestand: `kristaldelvers/index.html` (HTML, CSS en JavaScript, geen bouwstap). three.js r128 komt van cdnjs.
- **Werk nooit met twee threads tegelijk in dit bestand**, dat geeft conflicten. Haal eerst de laatste versie op.
- De simulatie rekent op een raster en staat los van het beeld. `G` is de spelstaat, `update(dt)` één stap, `render3d()` tekent.
- Waar je wat vindt (zoek op naam):
  - Gegevens: `BT` gebouwen, `BLD` gebouwniveaus, `BUILD_GROUPS` bouwmenu, `VT` voertuigen, `UPG` vlootupgrades, `MISSIONS`, `CAMP_DIFF` en `FP_DIFF` moeilijkheid
  - Gedrag: `think` delvers, `vThink...` voertuigen, `dispatchBuilders`, `dispatchService`, `crystalCheck`
  - Beeld: `buildChunk` terrein, `makeBuilding`, `makeVehicle`, `makeMiner`, `initPost` bloom
  - Scherm: `updatePanel`, `openBuildMenu`, `showBriefing`, `goalList`
  - Opslaan: `packGame`, `loadGame`

## Regels die eerder fout gingen
- Panelen verversen gaat via `setLive`, nooit rechtstreeks met `innerHTML`: anders verdwijnt een knop onder de vinger.
- Nieuwe velden in `G` ook in `packGame` en `loadGame` zetten, en oude opgeslagen missies moeten blijven laden.
- Een missie moet altijd te winnen blijven. Kristallen zijn eindig: `crystalCheck` bewaakt dat en teruggave geeft alle kristallen terug.
- Alle doelen, ook kristallen, moeten zichtbaar zijn in de doelregel en de briefing.
- Upgrades kosten alleen erts. Machines doen altijd hun eigen werk; de schakelaars in het menu gelden alleen voor delvers.
- Een `InstancedMesh` krijgt altijd een kleurbuffer die net zo groot is als het aantal, anders wordt alles zwart of crasht het tekenen.
- Eerst telefoon (390 px breed, vingers), dan computer. Knoppen minstens 44 px hoog.

## Testen
```
cd kristaldelvers/tests && npm install && npm test
```
Playwright en Chromium staan al klaar in de cloudomgeving. Schermfoto's komen in `tests/uit/`; bekijk ze ook echt. Missie "Diepe Duisternis" is in de test na 700 seconden nog niet klaar; dat is geen fout. Voeg voor nieuw gedrag een test toe.

## Klaar?
1. Tests draaien en schermfoto's bekijken.
2. `kristaldelvers/README.md` bijwerken als er iets voor de speler verandert.
3. Committen en pushen, met een duidelijke Nederlandse omschrijving.
4. Na het samenvoegen de online pagina hierboven bijwerken met `index.html`: dezelfde pagina, geen nieuwe maken.
