// Forrás: lesson0.html — 1. lecke: Kombinatorika (alapfeladatok)
= 1. lecke: Kombinatorika (alapfeladatok)

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 1.1. fejezet

== Elméleti összefoglaló

$n$ elem különböző sorrendjeinek (az $n$ elem #strong[permutáció]inak) a száma: $P_(n) = n! = n dot.c (n - 1) dot.c dots.c dot.c 2 dot.c 1$.

Ha az $n$ elem között $k_(1)$, $k_(2)$, ..., $k_(l)$$(k_(1) + k_(2) + dots.c + k_(l) = n)$ darab egyező van, akkor az $n$ elem #strong[ismétléses permutáció]inak száma: 
$ P_(n)^(k_(1), k_(2),..., k_(l)) = (n!)/(k_(1)! dot.c k_(2)! dot.c dots.c dot.c k_(l)!) $

$n$ különböző elemből $k$ különböző kiválasztunk $(k <= n)$ úgy, hogy az elemek sorrendje számít, az így keletkező #strong[variáció]k száma: 
$ V_(n, k) = n dot.c (n - 1) dot.c dots.c dot.c (n - k + 1) = (n!)/((n - k)!) $.

Ha egy elem többször is szerepelhet, akkor az #strong[ismétléses variáció]k száma: $V_(n, k)^("ism") = n^(k)$

Ha $n$ különböző elemből $k$ darabot kiválasztunk $(k <= n)$ úgy, hogy az elemek sorrendje nem számít, a keletkező #strong[kombináció]k száma: 
$ C_(n, k) = (V_(n, k))/(P_(k)) = (n dot.c (n - 1) dot.c dots.c dot.c (n - k + 1))/(k!) = (n!)/(k! dot.c (n - k)!) = binom((n), (k)) $, $0! = 1$.

Ha a kiválasztott elem ismétlődhet, akkor a felírható #strong[ismétléses kombináció]k száma: 
$ C_(n, k)^("ism") = binom((n + k - 1), (k)) $

== Kidolgozott feladatok

#strong[1. feladat] Hányféleképpen alakulhat a végső sorrend a 16 csapatos labdarúgó bajnokságban?

#strong[Megoldás:] 16 különböző elem (csapat) sorrendjének száma: 
$ 16! = 16 dot.c 15 dot.c dots.c dot.c 2 dot.c 1 approx "2,09" dot.c 10^(13) $

#strong[2. feladat] A fenti bajnokságban az utolsó kettő kiesik. Hányféle lehet a sorrend, ha az egyik kieső a Botláb FC?

#strong[Megoldás:] Ha a Botláb FC utolsó, akkor a csapatok 15!-féleképpen végezhetnek előtte. Ha a Botláb FC utolsó előtti, ekkor a többi csapatot megint csak 15!-féleképpen rakhatjuk sorba. Vagyis a lehetséges sorrendek száma: $15! + 15! approx "2,61" dot.c 10^(12)$

#strong[3. feladat] A 100 méteres gyorsúszás döntőjébe 3 egyesült államokbeli, 2 ausztrál, 1 orosz, 1 holland és 1 magyar versenyző került. Hányféle lehet a végső sorrend a nemzetek szempontjából, ha

a)

a magyar úszó győzött?

b)

a végén az amerikai himnuszt játszották?

#strong[Megoldás:] A kérdés a sorrend a nemzetek szempontjából, tehát az egy nemzetbeli versenyzőket nem tekintjük megkülönböztethetőnek. (Pl. ha az élen 2 amerikai végzett, akkor nekünk mindegy, hogy ki az első és ki a második.)

a)

Ha a magyar győzött, akkor a többiek a maradék hét helyen osztoznak. Így a lehetséges sorrendek száma a nemzetek szempontjából: 
$ P_(7)^("3,2,1,1") = (7!)/(3! dot.c 2! dot.c 1! dot.c 1!) = 420 $.

b)

Ha valamelyik amerikai győzött, akkor a maradék hét helyre: 
$ P_(7)^("2,2,1,1,1") = (7!)/(2! dot.c 2! dot.c 1! dot.c 1! dot.c 1!) = 1260 $.(Ha John Smith 1. és Joe Taylor 4. lett, akkor ez a nemzetek szempontjából ugyanaz, mintha fordítva történt volna.)

#strong[4. feladat] Hányféleképpen alakulhatott ki a legendás 6:3 végeredmény (pl. hat magyar gól után 3 angol gól, vagy 2 magyar után egy angol és így tovább stb.)?

#strong[Megoldás:] A meccsen 9 gól született (6 magyar és 3 angol) ezek lehetséges sorrendjeinek számát kell meghatározni (ismétléses permutáció) 
$ P_(9)^("6,3") = (9!)/(6! dot.c 3!) = 84 $

#strong[5. feladat] Közép-Languszta királya végre zászlót szeretett volna adni népének. Tanácsadóira hallgatva háromsávos, különböző színekből álló lobogót választott. Hányféleképpen tehette ezt meg, ha a rendelkezésre álló színek a következők voltak: piros, kék, sárga, zöld, fehér, fekete?

#strong[Megoldás:] 6 színből kell választani hármat úgy, hogy a színek sorrendje is számít (variáció) 
$ V_("6,3") = 6 dot.c 5 dot.c 4 = (6!)/((6 - 3)!) = (6!)/(3!) = 120 $.

#strong[6. feladat] Néhány év múlva a forradalom elsöpörte a királyságot, az ország új zászlót szeretett volna. A demokratikus pártok megegyeztek abban, hogy a lobogó középső sávja a citromfa-ültetvényekre való tekintettel sárga lesz. Most hányféle lehetőség van?

#strong[Megoldás:] A maradék öt színből kell kettőt kiválasztani úgy, hogy a sorrend is számít: 
$ V_("5,2") = 5 dot.c 4 = (5!)/((5 - 2)!) = (5!)/(3!) = 20 $.

#strong[7. feladat] Hányféleképpen fordulhat elő ultiban, hogy a kezdetben kapott 10 lap közül 5 piros és 5 zöld? (A játékot természetesen 32 lapos magyar kártyával játsszák.)

#strong[Megoldás:] A pakliban minden színből (piros, zöld, makk, tök) 8 lap található. A pakliban levő 8 piros közül "választódik ki" az az 5, ami hozzánk kerül. Az osztás után csak az számít, hogy mit osztottak nekünk, de az nem fontos, hogy milyen sorrendben, ezért #strong[kombináció]ról van szó. Ezek lehetséges száma: 
$ binom((8), (5)) $. Az 5 zöld lapra hasonló érvelés áll.

Összegezve: minden egyes piros ötöshöz 
$ binom((8), (5)) $
-féleképpen választhatunk öt zöldet, vagyis a lehetséges esetek száma: 
$ binom((8), (5)) dot.c binom((8), (5)) = 3136 $

#strong[8. feladat] Egy hagyományos lottószelvény ára 175 Ft (2005. november 20-án). Mekkora összeget kell befektetnünk, hogy biztos 5 találatunk legyen?

#strong[Megoldás:] A húzáskor 90 számból választanak ki ötöt. Nem számít, hogy milyen sorrendben húzzák ki ezeket, csak az számít, hogy végül is mik lesznek a nyerő számok (tehát kombinációról van szó). 
$ C_("90,5") = binom((90), (5)) = 43949268 $. Ennyi lottószelvény ára: 
$ 175 dot.c binom((90), (5)) = 7691121900 $
 Ft.

#strong[9. feladat] A tornász vb-n 30 ország csapata indult. Hányféleképpen alakulhat ki a hatos döntő mezőnye, ha a rendező ország csapata biztosan ott lesz?

#strong[Megoldás:] A döntőbe jutás ténye számít, a 6 közötti sorrend még nem. Vagyis a rendezőt leszámítva a maradék 29 csapatból kell kiválasztani másik öt továbbjutót (kombináció). 
$ C_("29,5") = binom((29), (5)) = 118755 $.

#strong[10. feladat] Hányféle négyjegyű szám állítható elő az 1, 2, 3, 4, 5, 6, 7 számjegyekből, ha:

a)

minden számjegy csak egyszer szerepelhet;

b)

a számjegyek többször is szerepelhetnek?

#strong[Megoldás:]

a)

Ebben az esetben 7 különböző elemből kell kiválasztani négyet úgy, hogy a sorrend is számít (hiszen egy számban számít a számjegyek sorrendje). Vagyis ismétlés nélküli variációról van szó, tehát a lehetséges sorrendek száma: 
$ (7!)/((7 - 4)!) = (7!)/(3!) = 7 dot.c 6 dot.c 5 dot.c 4 = 840 $. Így ebben az esetben 840 különböző számot állíthatunk elő.Úgy is megszámolhattuk volna a lehetőségeket, hogy a következőképp gondolkodunk:az 1. helyre 7-féle szám kerülhet;a 2. helyre 6-féle;a 3. helyre 5-féle;a 4. helyre pedig 4-féle szám kerülhet, így a lehetőségek száma: $7 dot.c 6 dot.c 5 dot.c 4 = 840$.

b)

Ha egy számjegy többször is szerepelhet, akkor 7 különböző elemből kell 4-et kiválasztani úgy, hogy egy elem többször is szerepelhet, továbbá számít a kiválasztás sorrendje, tehát itt ismétléses variációról van szó. A lehetséges sorrendek száma tehát: $7^(4) = 2401$.Gondolkodhattunk volna az a) részhez hasonlóan úgy is, hogyaz 1. helyre 7-féle szám kerülhet;a 2. helyre szintén 7-féle;a 3. helyre szintén 7-féle;a 4. helyre pedig ismét 7-féle szám kerülhet, így a lehetőségek száma: $7 dot.c 7 dot.c 7 dot.c 7 = 7^(4) = 2401$.

== Ellenőrző feladatok

#strong[1. Hányféle nyolcjegyű szám állítható elő az 1, 2, 3, 4, 5, 6, 7, 8 számjegyekből, ha minden számjegy csak egyszer szerepelhet?]

#emph[a)]8

#emph[b)]$8^(8)$

#emph[c)]8!

#emph[d)]88

#emph[Helyes válasz: c)]

#strong[2. Hányféle nyolcjegyű szám állítható elő az 1, 2, 3, 4, 5, 6, 7, 8 számjegyekből, ha minden számjegy többször is szerepelhet?]

#emph[a)]$8^(8)$

#emph[b)]8!

#emph[c)]8

#emph[d)]88

#emph[Helyes válasz: a)]

#strong[3. Hányféle jelsorozat állítható elő 4 darab "$-$" 3 darab "$dot.c$" jelből?]

#emph[a)]12

#emph[b)]7!

#emph[c)]120

#emph[d)]35

#emph[Helyes válasz: d)]

#strong[4. Lékó Péter egy sakkversenyen 8 játszmából négyet nyert, kétszer remizett, kétszer veszített. Hányféleképpen történhetett ez, ha csak az egyes partik kimenetele számít?]

#emph[a)]$8^(4)$

#emph[b)]8!

#emph[c)]720

#emph[d)]420

#emph[Helyes válasz: d)]

#strong[5. Hányféle négyjegyű szám állítható elő az 1, 2, 3, 4, 5, 6, 7, 8 számjegyekből, ha minden számjegy csak egyszer szerepelhet?]

#emph[a)]$8^(4)$

#emph[b)]1680

#emph[c)]2400

#emph[d)]720

#emph[Helyes válasz: b)]

#strong[6. Ha többször is szerepelhet?]

#emph[a)]$8^(4)$

#emph[b)]1680

#emph[c)]720

#emph[d)]2400

#emph[Helyes válasz: a)]

#strong[7. Egy vasútállomásról 10 vagonból álló tehervonat-szerelvényeket indítanak. Minden szerelvény 5 zöld, 2 kék és 3 piros vagonból áll. Hány különböző összeállítás lehetséges?]

#emph[a)]30

#emph[b)]2520

#emph[c)]$5! dot.c 3! dot.c 2!$

#emph[d)]1680

#emph[Helyes válasz: b)]

#strong[8. Egy fagyizóban 12-féle fagylalt közül választhatunk. Hányféle háromgombócos fagyit vehetünk, ha minden gombóc különböző, és tölcsérbe kapjuk (számít a sorrend)?]

#emph[a)]12!

#emph[b)]1320

#emph[c)]$12^(3)$

#emph[d)]36

#emph[Helyes válasz: b)]

#strong[9. Egy fagyizóban 12-féle fagylalt közül választhatunk. Hányféle háromgombócos fagyit vehetünk, ha minden gombóc különböző, és kehelybe kapjuk (nem számít a sorrend)?]

#emph[a)]220

#emph[b)]12!

#emph[c)]$12^(3)$

#emph[d)]36

#emph[Helyes válasz: a)]

#strong[10. A 0, 1, 2, 3, 4, 5 számjegyekből hányféle 45-re végződő ötjegyű szám készíthető, ha minden számjegy csak egyszer szerepelhet?]

#emph[a)]18

#emph[b)]24

#emph[c)]120

#emph[d)]720

#emph[Helyes válasz: a)]

A leckét befejeztem.
