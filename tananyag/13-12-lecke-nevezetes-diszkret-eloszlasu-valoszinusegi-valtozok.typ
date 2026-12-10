// Forrás: lesson12.html — 12. lecke: Nevezetes diszkrét eloszlású valószínűségi változók
= 12. lecke: Nevezetes diszkrét eloszlású valószínűségi változók

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.10. fejezet

== Elméleti összefoglaló

#strong[Nevezetes diszkrét eloszlások]

#emph[1. Binomiális eloszlás]

Legyen az $A$ esemény bekövetkezésének valószínűsége $p$, az ellentett $overline(A)$ eseményé pedig $1 - p$. A kísérletet $n$-szer egymástól függetlenül megismételjük. Legyen a $ξ$ valószínűségi változó értéke az $A$ esemény bekövetkezéseinek száma. A $ξ$ az $x_(k)$=$k$ ($k$=0, 1,..., $n$) értékeket ekkor a következő valószínűségekkel veszi fel: 
$ P (ξ = k) = p_(k) = binom((n), (k)) dot.c p^(k) dot.c ((1 - p))^(n - k) $.

$ξ$ eloszlását binomiális eloszlásnak nevezzük. \
$ξ$ várható értéke#emph[:]$M (ξ) = n dot.c p$#emph[.]

#emph[2. Poisson-eloszlás]

Egy diszkrét $ξ$ valószínűségi változót $λ$\>0 paraméterű Poisson-eloszlásúnak nevezünk, ha az $x_(k)$#emph[=k] ($k$=0, 1, 2, ...) értékeket 
$ P (ξ = k) = p_(k) = (λ^(k))/(k!) dot.c e^(- λ) $, ($k$=0, 1, 2, ...) valószínűségekkel veheti fel. $M (ξ) = λ$

Poisson-eloszlással általában azt modellezhetjük, hogy sok, egymástól független, egyenként nagyon kis valószínűséggel bekövetkező esemény közül hány darab következik be (tehát nem az a fontos, hogy melyik, hanem az, hogy összesen mennyi). Ilyen lehet pl. egy augusztusi éjszakán látott hullócsillagok száma, időegység alatt kapott telefonhívások száma, sajtóhibák száma egy oldalon stb.

#emph[3. Hipergeometriai eloszlás]

Legyen $m$ elemünk, melyből $s$ darabot megkülönböztetünk a többi $m - s$ darabtól. Ezután találomra kiválasztunk az $m$ elemből $n$ darabot visszatevés nélkül, ahol $n <= s$ és $n <= m - s$. Legyen $ξ$ valószínűségi változó értéke az $n$ kiválasztott elem között levő megkülönböztetett elemek száma. A $ξ$ az $x_(k)$=$k$ ($k$=0, 1, ..., n) értékeket ekkor a következő valószínűségekkel veszi fel: 
$ P (ξ = k) = p_(k) = (binom((s), (k)) dot.c binom((m - s), (n - k)))/(binom((m), (n))) $.

$ξ$ eloszlását hipergeometriai eloszlásnak nevezzük. 
$ M (ξ) = n dot.c (s)/(m) $
#emph[.]

== Kidolgozott feladatok

#strong[1. feladat] Találomra kitöltünk egy totószelvényt. Mi a valószínűsége, hogy az első 13 meccsből legalább tízet eltalálunk?

#strong[Megoldás:] Az egy meccsre adható tippek: 1, 2, X. Ezeket egyenlő, 
$ (1)/(3) $
 valószínűséggel választjuk. \
Jelölje a $ξ$ valószínűségi változó a találatok számát. $P (ξ >= 10) =?$ \
$P (ξ >= "10") = P (ξ = 10) + P (ξ = 11) + P (ξ = 12) + P (ξ = 13)$. \

$ P (ξ = k) = ("ahányféleképpen kiválaszthatjuk a k db-ot") dot.c ("ezeket feltétlenül eltaláljuk") dot.c ("a többit nem") $
Ezek alapján:

$ P (ξ = 10) = binom((13), (10)) dot.c (((1)/(3)))^(10) dot.c (((2)/(3)))^(3) approx "1,435" dot.c 10^(- 3) $

$ P (ξ = 11) = binom((13), (11)) dot.c (((1)/(3)))^(11) dot.c (((2)/(3)))^(2) approx "1,957" dot.c 10^(- 4) $

$ P (ξ = 12) = binom((13), (12)) dot.c (((1)/(3)))^(12) dot.c (((2)/(3)))^(1) approx "1,631" dot.c 10^(- 5) $

$ P (ξ = 13) = binom((13), (13)) dot.c (((1)/(3)))^(13) dot.c (((2)/(3)))^(0) approx "6,272" dot.c 10^(- 7) $

Így 
$ P (ξ >= "10") approx "1,435" dot.c 10^(- 3) + "1,957" dot.c 10^(- 4) + "1,631" dot.c 10^(- 5) + "6,272" dot.c 10^(- 7) approx "1,648" dot.c 10^(- 3) $. \
Tehát annak valószínűsége, hogy legalább 10 találatunk lesz: 0,001648.

#strong[2. feladat] Egy szabályos pénzérmét hatszor feldobunk egymás után. Jelentse $ξ$ a fejek számát. Írjuk fel $ξ$ eloszlását! Mekkora annak a valószínűsége, hogy legalább két fejet dobunk?

#strong[Megoldás:] A feladat szövege alapján $ξ$ binomiális eloszlású valószínűségi változó. \
Mivel az érme szabályos, ezért 
$ P (f e j) = P (í r á s) = (1)/(2) $. \
Így $ξ$eloszlása: \

$ P (ξ = "0") = binom((6), (0)) dot.c (((1)/(2)))^(6) dot.c (((1)/(2)))^(0) = (1)/(2^(6)) $
 \

$ P (ξ = "1") = binom((6), (1)) dot.c (((1)/(2)))^(5) dot.c (((1)/(2)))^(1) = (6)/(2^(6)) $
 \

$ P (ξ = "2") = binom((6), (2)) dot.c (((1)/(2)))^(4) dot.c (((1)/(2)))^(2) = (15)/(2^(6)) $
 \

$ P (ξ = "3") = binom((6), (3)) dot.c (((1)/(2)))^(3) dot.c (((1)/(2)))^(3) = (20)/(2^(6)) $
 \

$ P (ξ = "4") = binom((6), (4)) dot.c (((1)/(2)))^(2) dot.c (((1)/(2)))^(4) = (15)/(2^(6)) $
 \

$ P (ξ = "5") = binom((6), (5)) dot.c (((1)/(2)))^(1) dot.c (((1)/(2)))^(5) = (6)/(2^(6)) $
 \

$ P (ξ = "6") = binom((6), (6)) dot.c (((1)/(2)))^(0) dot.c (((1)/(2)))^(6) = (1)/(2^(6)) $

$ ξ = \{mat(delim: #none, (0), (1), (2), (3), (4), (5), (6); ((1)/(2^(6))), ((6)/(2^(6))), ((15)/(2^(6))), ((20)/(2^(6))), ((15)/(2^(6))), ((6)/(2^(6))), ((1)/(2^(6)))) $

A valószínűségek ábrázolása:

#align(center)[#image("kepek/12_1.png", width: 72%)]

Az eloszlásfüggvény: \
$P (ξ < 0) = 0$ \

$ P (ξ < 1) = P (ξ = 0) = (1)/(2^(6)) $
 \

$ P (ξ < 2) = P (ξ = 0) + P (ξ = 1) = (7)/(2^(6)) $
 \

$ P (ξ < 3) = P (ξ = 0) + P (ξ = 1) + P (ξ = 2) = (22)/(2^(6)) $
 \

$ P (ξ < 4) = P (ξ < 3) + P (ξ = 3) = (42)/(2^(6)) $
 \

$ P (ξ < 5) = P (ξ < 4) + P (ξ = 4) = (57)/(2^(6)) $
 \

$ P (ξ < 6) = P (ξ < 5) + P (ξ = 5) = (63)/(2^(6)) $
 \
$P (ξ < 7) = 1$

$ P (ξ >= 2) = P (ξ = 2) + P (ξ = 3) + P (ξ = 4) + P (ξ = 5) + P (ξ = 6) = $

$ 1 - (P (ξ = 0) + P (ξ = 1)) = 1 - (7)/(2^(6)) = (57)/(64) = "0,890625" $

Tehát annak a valószínűsége, hogy hat dobás alkalmával legalább 2 fejet dobunk 0,890625.

#strong[3. feladat] Egy kéziratban 200 oldalon 400 sajtóhiba található. Mekkora annak a valószínűsége, hogy egy oldalon 0, 1 vagy 3-nál több hiba van?

#strong[Megoldás:] Egy oldalon minden egyes karakter igen kis valószínűséggel lesz hibás, ezek a hibák egymástól függetlenül következnek be, így az egy oldalon levő hibák száma Poisson-eloszlású valószínűségi változónak tekinthető (jelöljük $ξ$-vel). Tudjuk, hogy a Poisson-eloszlás paramétere megegyezik az eloszlás várható értékével. Egy oldalon átlagosan 
$ (400)/(200) = 2 $
 sajtóhiba található, így az eloszlás paramétere: $λ = 2$.

Ez alapján: \

$ P (ξ = "0") = (2^(0))/(0!) dot.c e^(- 2) = (1)/(e^(2)) approx "0,135" $
 \

$ P (ξ = "1") = (2^(1))/(1!) dot.c e^(- 2) = (2)/(e^(2)) approx "0,271" $
 \
$P (ξ > "3") = 1 - P (ξ <= "3") =$$1 - (P (ξ = "0") + P (ξ = "1") + P (ξ = "2") + P (ξ = "3")) =$
$ 1 - ((1)/(e^(2)) + (2)/(e^(2)) + (2^(2))/(2!) dot.c (1)/(e^(2)) + (2^(3))/(3!) dot.c (1)/(e^(2))) = $

$ 1 - (19)/(3 dot.c e^(2)) approx "0,143" $

#strong[4. feladat] A tapasztalat azt mutatja, hogy óránként egyszer csörög a telefon az irodában. Mi a valószínűsége annak, hogy fél óra alatt 2 hívás érkezik?

#strong[Megoldás:] A fél óra alatt befutó hívások száma Poisson-eloszlásúnak tekinthető (az egyes hívások kis valószínűséggel, egymástól függetlenül következnek be). Óránként átlagosan egy, vagyis félóránként átlagosan fél hívás érkezik be, így a valószínűségi változó várható értéke 0,5, ami megegyezik az eloszlás paraméterével, tehát $λ = "0,5"$.

A keresett valószínűség pedig: 
$ (("0,5")^(2))/(2!) dot.c e^(- "0,5") = (1)/(8 dot.c sqrt(e)) approx "0,0758" $.

#strong[5. feladat] Ellentmondó-e az alábbi két kijelentés?

1.

"A valószínűség-számítás jegyzetben oldalanként átlagosan kétszer annyi sajtóhiba található, mint az analízis jegyzetben."

2.

"Az analízis jegyzetben átlagosan háromszor annyi hibátlan oldal van, mint a valószínűség-számítás jegyzetben."

#strong[Megoldás:] Az oldalankénti sajtóhibák eloszlását itt is tekinthetjük Poisson-eloszlásúnak. Az első kijelentés szerint $λ_(1) = 2 dot.c λ_(2)$, ahol $λ_(1)$ a valószínűség-számítás jegyzetben, $λ_(2)$ az analízis jegyzetben található hibák átlagos száma oldalanként.

A második állítás szerint ha átlagosan 3-szor annyi hibátlan oldal van, akkor annak esélye, hogy az oldal hibátlan, 3-szor annyi, vagyis \

$ 3 dot.c (λ_(1)^(0))/(0!) dot.c e^(- λ_(1)) = (λ_(2)^(0))/(0!) dot.c e^(- λ_(2)) $, így 
$ (3)/(e^(λ_(1))) = (1)/(e^(λ_(2))) $.

A kapott egyenletrendszer: \

$ binom((λ_(1) = 2 dot.c λ_(2)), (3 dot.c e^(- λ_(1)) = e^(- λ_(2)))) \} $

Ebből: \

$ mat(delim: #none, (3 dot.c e^(- 2 dot.c λ_(2)) = e^(- λ_(2))); (e^(λ_(2)) = 3); (λ_(2) = ln 3 approx "1,0986")) $

Visszahelyettesítve: \
$λ_(1) = 2 dot.c ln 3 approx "2,1972"$

Tehát létezik olyan $λ_(1)$ és $λ_(2)$ paraméter-pár, amelyek esetén mindkét állítás igaz.

#strong[6. feladat] Egy osztályban 16 fiú és 10 lány van. Közülük találomra kiválasztunk egy 4 fős csoportot. A $ξ$ valószínűségi változó értéke legyen a csoportban lévő lányok száma. Adjuk meg a $ξ$ eloszlását és várható értékét!

#strong[Megoldás:] A $ξ$ valószínűségi változó hipergeometrikus eloszlású, mert a 26 ember között van 10 kitüntetett, hiszen azt nézzük, hogy ebből a kitüntetett csoportból (vagyis a lányok közül) hányat választunk ki.

Így 
$ P (ξ = k) = p_(k) = (binom((s), (k)) dot.c binom((m - s), (n - k)))/(binom((m), (n))) $, ahol $s$=10, $m$=26, $n$=4; 
$ M (ξ) = n dot.c (s)/(m) $
#emph[.]

A feladatot másképp, a kombinatorikai ismereteinkre támaszkodva is megoldhatjuk.

Az összes lehetőségek száma: 
$ binom((26), (4)) $; azon esetek száma, amikor pontosan k db lány van a kiválasztottak között: 
$ binom((10), (k)) dot.c binom((16), (4 - k)) $.

Így a megoldás: \

$ P (ξ = 0) = (binom((16), (4)) dot.c binom((10), (0)))/(binom((26), (4))) approx "0,122" $; \

$ P (ξ = 1) = (binom((16), (3)) dot.c binom((10), (1)))/(binom((26), (4))) approx "0,375" $; \

$ P (ξ = 2) = (binom((16), (2)) dot.c binom((10), (2)))/(binom((26), (4))) approx "0,361" $; \

$ P (ξ = 3) = (binom((16), (1)) dot.c binom((10), (3)))/(binom((26), (4))) approx "0,128" $
 \

$ P (ξ = 4) = (binom((16), (0)) dot.c binom((10), (4)))/(binom((26), (4))) approx "0,014" $
 \

$ M (ξ) = 4 dot.c (10)/(26) = (20)/(13) approx "1,538" $

#strong[7. feladat] Adjuk meg az ötös lottón elért találatainkat jellemző valószínűségi változó eloszlását és várható értékét!

#strong[Megoldás:] A keresett $ξ$ valószínűségi változó hipergeometrikus eloszlású, ugyanis 90 számból 5 nyerő, 85 nem nyerő (selejt), ezek közül választunk ki visszatevés nélkül ötöt, úgy, hogy a kiválasztás sorrendje nem számít.

A találatok valószínűségei: 
$ P (ξ = k) = (binom((5), (k)) dot.c binom((85), (5 - k)))/(binom((90), (5))) $.

Így: \

$ P (ξ = 0) = (binom((5), (0)) dot.c binom((85), (5)))/(binom((90), (5))) approx "0,746" $; \

$ P (ξ = 1) = (binom((5), (1)) dot.c binom((85), (4)))/(binom((90), (5))) approx "0,23" $; \

$ P (ξ = 2) = (binom((5), (2)) dot.c binom((85), (3)))/(binom((90), (5))) approx "0,022" $; \

$ P (ξ = 3) = (binom((5), (3)) dot.c binom((85), (2)))/(binom((90), (5))) approx "0,0008" $; \

$ P (ξ = 4) = (binom((5), (4)) dot.c binom((85), (1)))/(binom((90), (5))) approx "0,000009" $; \

$ P (ξ = 5) = (binom((5), (5)) dot.c binom((85), (0)))/(binom((90), (5))) approx "0,00000002" $.

A találatok számának várható értéke, mivel $ξ$ hipergeometriai eloszlású: 
$ 5 dot.c (5)/(90) = (5)/(18) approx "0,277" $.

#strong[8. feladat] Egy binomiális eloszlású valószínűségi változó szórásnégyzete 2,4, várható értéke 4. Mekkora annak a valószínűsége, hogy a valószínűségi változó értéke

a)

2;

b)

2-nél nagyobb;

c)

10-nél nagyobb?

#strong[Megoldás:] Jelöljük a valószínűségi változót $ξ$-vel. Ekkor $M (ξ) = 4$ és $D^(2) (ξ) = "2,4"$. Tudjuk, hogy binomiális eloszlású valószínűségi változóról van szó, tehát $M (ξ) = n dot.c p$ és $D^(2) (ξ) = n dot.c p dot.c (1 - p)$. \
Vagyis az alábbi egyenleteket kapjuk: \
$n dot.c p = 4$ \
$n dot.c p dot.c (1 - p) = "2,4"$ \
A második egyenletet az elsővel osztva: \
$(1 - p) = "0,6"$ $arrow.r.double$ $p = "0,4"$ \
Ezt visszahelyettesítve az első egyenletbe: \
$n dot.c "0,4" = 4$ $arrow.r.double$ $n = 10$ \
Ezek felhasználásával válaszolhatunk a kérdésekre:

a)

$ P (ξ = 2) = binom((10), (2)) dot.c ("0,4")^(2) dot.c ("0,6")^(8) approx 45 dot.c "0,16" dot.c "0,017" approx "0,121" $

b)

$P (ξ > 2) = 1 - P (ξ <= 2) = 1 - [P (ξ = 0) + P (ξ = 1) + P (ξ = 2)] =$
$ 1 - [binom((10), (0)) dot.c ("0,4")^(0) dot.c ("0,6")^(10) + binom((10), (1)) dot.c ("0,4")^(1) dot.c ("0,6")^(9) + binom((10), (2)) dot.c ("0,4")^(2) dot.c ("0,6")^(8)] approx $
$1 - ["0,006" + "0,004" + "0,121"] approx$$1 - "0,131" approx "0,869"$

c)

Mivel $n = 10$, ezért a valószínűségi változó által felvehető maximális érték 10, így $P (ξ > 10) = 0$.

#strong[9. feladat] Egy 300 oldalas könyvben 250 hibátlan oldalt találtunk. Körülbelül hány oldalon lehet 2 hiba?

#strong[Megoldás:] Jelentse $ξ$ az egy oldalon levő sajtóhibák számát. Mivel ezek a hibák egyenként kis valószínűséggel és függetlenül következnek be, ezért eloszlásuk modellezhető Poisson-eloszlással.

Annak valószínűsége, hogy egy oldalon k db hiba található: 
$ P (ξ = k) = λ^(k) dot.c (e^(- λ))/(k!) $

A megadottak szerint 300 oldalból 250 hibátlan, tehát a hibátlan oldal valószínűsége kb. 
$ (250)/(300) = (5)/(6) approx "0,83" $.

A Poisson-eloszlás szerint: \

$ P (ξ = 0) = λ^(0) dot.c (e^(- λ))/(0!) = e^(- λ) approx "0,83" $
 \
Ebből $- λ = ln "0,83"$$arrow.r.double$$λ = - ln "0,83" approx "0,186"$.

A paraméter ismeretében már válaszolhatunk a kérdésre. \
Annak valószínűsége, hogy egy oldalon pontosan 2 hiba van: \

$ P (ξ = 2) = λ^(2) dot.c (e^(- λ))/(2!) approx ("0,186")^(2) dot.c (e^(- "0,186"))/(2!) approx "0,014" $. \
Mivel $300 dot.c "0,014" = "4,2"$ , ezért a 300 oldalból kb. 4 oldalon lehet két hiba.

#strong[10. feladat] Egy 30 fős osztályból húszan beszélnek angolul. Véletlenszerűen kiválasztunk az osztályból 6 embert. Mi a valószínűsége annak, hogy

a)

van közöttük angolul tudó;

b)

mindannyian beszélnek angolul?

#strong[Megoldás:] A feladat modellezhető hipergeometriai eloszlással. \
Összes ember: 30 fő \
Angolul beszélők: 20 fő \
Angolul nem beszélők: 10 fő \
Kiválasztottak száma: 6 fő

Jelentse $ξ$ a kiválasztottak között az angolul tudók számát: \

$ P (ξ = k) = (binom((20), (k)) dot.c binom((10), (6 - k)))/(binom((30), (6))) $, ($k$=0, 1, ..., 6) \
Ezzel már meghatározhatók a kérdéses valószínűségek.

a)

Van közöttük angolul tudó:Vezessük be a következő jelöléseket:A: van közöttük angolul tudó$overline(A)$: nincs közöttük angolul tudó
$ P (A) = 1 - P (overline(A)) = 1 - P (ξ = 0) = 1 - (binom((20), (0)) dot.c binom((10), (6)))/(binom((30), (6))) = 1 - (binom((10), (6)))/(binom((30), (6))) = 1 - (210)/(593775) approx "0,9996" $
Vagyis 0,9996 valószínűséggel van közöttük angolul tudó.

b)

Vezessük be a következő jelölést:B: mindannyian beszélnek angolul
$ P (B) = P (ξ = 6) = (binom((20), (6)) dot.c binom((10), (0)))/(binom((30), (6))) = (binom((20), (6)))/(binom((30), (6))) = (38760)/(593775) approx "0,065" $
Tehát annak a valószínűsége, hogy mind a hat kiválasztott tanuló beszél angolul: 0,065.

== Ellenőrző feladatok

#strong[1. Hatszor feldobunk egy kockát. Mi a valószínűsége, hogy pontosan egyszer dobunk hatost?]

#emph[a)]0,402

#emph[b)]0,167

#emph[c)]0,066

#emph[d)]0,327

#emph[Helyes válasz: a)]

#strong[2. Egy pakli magyar kártyából négyszer húzunk visszatevéssel. Mi a valószínűsége, hogy a kihúzott lapok fele piros?]

#emph[a)]0,035

#emph[b)]0,187

#emph[c)]0,211

#emph[d)]0,164

#emph[Helyes válasz: c)]

#strong[3. Mi a valószínűsége, hogy a fenti módon húzva legalább két pirosat húzunk?]

#emph[a)]0,422

#emph[b)]0,789

#emph[c)]0,211

#emph[d)]0,261

#emph[Helyes válasz: d)]

#strong[4. Egy nyolcfős bizottságból mindenki azonos, 20%-os valószínűséggel hiányzik. A bizottság döntésképes, ha a tagok fele + 1 fő jelen van. Mi a valószínűsége, hogy a bizottság döntésképtelen lesz?]

#emph[a)]0,056

#emph[b)]0,224

#emph[c)]0,001

#emph[d)]0,216

#emph[Helyes válasz: a)]

#strong[5. Találomra kitöltünk egy lottószelvényt. Mi a valószínűsége, hogy 2 páros és 3 páratlan számot jelöltünk be?]

#emph[a)]0,062

#emph[b)]0,319

#emph[c)]0,250

#emph[d)]0,303

#emph[Helyes válasz: b)]

#strong[6. Egy vizsgán 60 jelentkezőből 18-an kaptak jelest, de a dolgozatok közül később négyet elveszített a szórakozott vizsgáztató. Mi a valószínűsége, hogy a négyből pontosan egy volt jeles?]

#emph[a)]0,423

#emph[b)]0,023

#emph[c)]0,411

#emph[d)]0,022

#emph[Helyes válasz: a)]

#strong[7. A dolgozatok később előkerültek és kiderült, hogy mind a négy jeles volt. Mekkora volt ennek a valószínűsége?]

#emph[a)]0,006

#emph[b)]0,008

#emph[c)]0,229

#emph[d)]0,032

#emph[Helyes válasz: a)]

#strong[8. Egy Poisson-eloszlású valószínűségi változó 0,3 valószínűséggel vesz fel 0 értéket. Mekkora valószínűséggel lesz az értéke 2?]

#emph[a)]0,065

#emph[b)]0,432

#emph[c)]0,216

#emph[d)]0,130

#emph[Helyes válasz: c)]

#strong[9. Ha egy feladatban átlagosan 0,2 hiba található, akkor mekkora valószínűséggel lehet hibátlan egy feladat?]

#emph[a)]0,800

#emph[b)]0,818

#emph[c)]0,872

#emph[d)]0,834

#emph[Helyes válasz: b)]

#strong[10. A COEDU rendszerben átlagosan hetente (sajnos) csak 3 levelet kapok. Mi a valószínűsége, hogy valamelyik héten 6 levél érkezik?]

#emph[a)]0,005

#emph[b)]0,505

#emph[c)]0,050

#emph[d)]0,055

#emph[Helyes válasz: c)]

A leckét befejeztem.
