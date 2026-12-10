// Forrás: lesson5.html — 6. lecke: A feltételes valószínűség, események függetlensége
= 6. lecke: A feltételes valószínűség, események függetlensége

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.7. és 2.8. fejezet

== Elméleti összefoglaló

Ha $A$ és $B$ egy kísérlettel kapcsolatos két tetszőleges esemény és $P (B) > 0$, akkor az $A$ esemény $B$-re vonatkozó #strong[feltételes valószínűség]ét a 
$ P (A | B) = (P (A dot.c B))/(P (B)) $
 kifejezéssel definiáljuk.

Egy más megfogalmazás: feltéve, hogy $B$ bekövetkezik, mi a valószínűsége, hogy $A$ bekövetkezik.

A fentiekből kifejezett $P (A dot.c B) = P (A | B) dot.c P (B)$ egyenlőséget a #strong[valószínűségek szorzási szabályá]nak nevezzük.

== Kidolgozott feladatok

#strong[1. feladat] Egy versenyen 4 magyar, 5 orosz és 3 amerikai állt rajthoz. Mekkora annak a valószínűsége, hogy az első helyezett magyar, a második orosz, a harmadik szintén magyar lett, ha a versenyzők azonos esélyekkel indultak?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
$A_(1)$: az első magyar lett \
$A_(2)$: a második orosz lett \
$A_(3)$: a harmadik magyar lett

A három esemény együttes bekövetkezésének valószínűségét kell kiszámítani, azaz $P (A_(1) dot.c A_(2) dot.c A_(3))$ értékét. A valószínűségek szorzási szabályát felhasználva: \

$ P (A_(1) dot.c A_(2) dot.c A_(3)) = P (A_(1) | A_(2) dot.c A_(3)) dot.c P (A_(2) dot.c A_(3)) = P (A_(1) | A_(2) dot.c A_(3)) dot.c P (A_(2) | A_(3)) dot.c P (A_(3)) $

Számítsuk ki a jobboldalon álló tényezőket!

Összesen 12 versenyző indult, ebből 4 magyar, vagyis 
$ P (A_(3)) = (4)/(12) = (1)/(3) $.

$ P ("a második orosz" ", feltéve" ", hogy a harmadik magyar") = P (A_(2) | A_(3)) = (5)/(11) $, mivel a jó esetek száma 5 (hiszen ennyi orosz versenyző indult), az összes eset pedig 11 (mivel feltételeztük, hogy a harmadik helyezett magyar lett, így már csak 11 versenyző közül választhatunk).

$ P ("az első magyar" ", feltéve" ", hogy a második orosz és a harmadik magyar") = P (A_(1) | A_(2) dot.c A_(3)) = (3)/(10) $, mert ekkor a jó esetek száma 3, az összes esetek száma pedig 10.

A fentiekből következik, hogy 
$ P (A_(1) dot.c A_(2) dot.c A_(3)) = (3)/(10) dot.c (5)/(11) dot.c (1)/(3) = (1)/(22) approx "0,045" $.

#strong[2. feladat] Igazoljuk, hogy tetszőleges $A$, $B$, $C$ eseményekre ($P (C)!= 0$ esetén) teljesül a következő egyenlőség: $P (A + B | C) = P (A | C) + P (B | C) - P (A B | C)$.

#strong[Megoldás:] Alakítsuk át a baloldali kifejezést: 
$ P (A + B | C) = (P ((A + B) dot.c C))/(P (C)) $.

A számláló: $P ((A + B) dot.c C) = P (A C + B C) = P (A C) + P (B C) - P (A B C)$.

Ezt felhasználva kapjuk: \

$ P (A + B | C) = (P (A C) + P (B C) - P (A B C))/(P (C)) = $

$ (P (A | C) dot.c P (C) + P (B | C) dot.c P (C) - P (A B | C) dot.c P (C))/(P (C)) = $
$P (A | C) + P (B | C) - P (A B | C)$, \
ami megegyezik a jobb oldalon álló kifejezéssel. Tehát az állítást igazoltuk.

#strong[3. feladat] Ismertek a következő valószínűségek: 
$ P (A | B) = (8)/(10) $, 
$ P (B | A) = (1)/(4) $
 és 
$ P (A | overline(B)) = (1)/(7) $. Határozzuk meg a $P (A)$ és $P (B)$ értékét!

#strong[Megoldás:] A feltételes valószínűségek definíciója alapján $P (A B)$ kétféleképpen is felírható: \
$P (A B) = P (A | B) dot.c P (B)$, illetve $P (A B) = P (B | A) dot.c P (A)$. \
Vagyis $P (A | B) dot.c P (B) = P (B | A) dot.c P (A)$.

Behelyettesítve a megadott értékeket: \

$ (8)/(10) dot.c P (B) = (1)/(4) dot.c P (A) $
 ( 
$ P (A) = (16)/(5) dot.c P (B) $.

Fejezzük ki $P (A)$-t $P (overline(B))$ segítségével! \
$P (A) = P (A B + A overline(B)) = P (A B) + P (A overline(B))$ (itt felhasználtuk, hogy $A B$ és $A overline(B)$ egymást kizáró események) \

$ = P (A | B) dot.c P (B) + P (A | overline(B)) dot.c P (overline(B)) = (8)/(10) dot.c P (B) + (1)/(7) dot.c (1 - P (B)) $

Ezt visszahelyettesítjük az előzőleg kapott összefüggésbe: \

$ mat(delim: #none, ((16)/(5) dot.c P (B) = (8)/(10) dot.c P (B) + (1)/(7) dot.c (1 - P (B))); ((16)/(5) dot.c P (B) = (8)/(10) dot.c P (B) + (1)/(7) - (1)/(7) dot.c P (B)); ((224)/(70) dot.c P (B) = (56)/(70) dot.c P (B) + (10)/(70) - (10)/(70) dot.c P (B)); ((178)/(70) dot.c P (B) = (1)/(7)); (P (B) = (5)/(89))) $
 \
Ebből 
$ P (A) = (16)/(5) dot.c P (B) = (16)/(5) dot.c (5)/(89) = (16)/(89) $
 \
Vagyis a kérdéses valószínűségek: 
$ P (A) = (16)/(89) $
 és 
$ P (B) = (5)/(89) $.

#strong[4. feladat] Feltéve, hogy egy háromgyerekes családban van fiú, mi a valószínűsége annak, hogy 1, 2, vagy 3 fiú van?

#strong[Megoldás:] Tegyük fel, hogy a fiúgyermek születésének valószínűsége 
$ (1)/(2) $
 (lányé szintén 
$ (1)/(2) $
). \
$A_(1)$: 1 fiú van \
$A_(2)$: 2 fiú van \
$A_(3)$: 3 fiú van \
$B$: van fiú

$ P (A_(1) | B) = (P (A_(1) B))/(P (B)) = (P ("1 fiú és 2 lány van"))/((1 - P ("nincs fiú"))) = $

$ (binom((3), (1)) dot.c (1)/(2) dot.c (((1)/(2)))^(2))/(1 - (((1)/(2)))^(3)) = ((3)/(8))/((7)/(8)) = (3)/(7) $

Ugyanis a 3 közül kell kiválasztani azt az egyet, amelyik fiú és ezt 
$ binom((3), (1)) $
-féleképpen tehetjük meg.

Hasonlóan \

$ P (A_(2) | B) = (P (A_(2) B))/(P (B)) = (binom((3), (2)) dot.c (((1)/(2)))^(2) dot.c (1)/(2))/((7)/(8)) = ((3)/(8))/((7)/(8)) = (3)/(7) $
 \

$ P (A_(3) | B) = (P (A_(3) B))/(P (B)) = ((((1)/(2)))^(3))/((7)/(8)) = ((1)/(8))/((7)/(8)) = (1)/(7) $

Vagyis a kapott valószínűségek: 
$ (3)/(7) $; 
$ (3)/(7) $; 
$ (1)/(7) $.

#strong[5. feladat] Az 52 lapos francia kártyát 4 játékos között osztják szét. Jancsi kezében 5 pikk van. Mekkora a valószínűsége annak, hogy a sorrendben előtte ülőnek is 5 pikk van a kezében? \
(Francia kártya: 4 szín (káró, pikk, treff, kör), minden színből 13 különböző lap.)

#strong[Megoldás:] Vezessük be a következő eseményeket: \
#emph[A:] Jancsi kezében 5 pikk van \
#emph[B:] az előtte ülő kezében is 5 pikk van

Ezek szerint keresett a $P (B | A)$ valószínűség. \

$ P (B | A) = (P (A B))/(P (A)) $

Az összes lehetséges leosztások száma: \

$ binom((52), (13)) dot.c binom((39), (13)) dot.c binom((26), (13)) dot.c binom((13), (13)) $
 (az első 52 lapból kap 13-at, a második a maradék 39-ből 13-at stb.)

Azon esetek száma, mikor Jancsinál 5 pikk van: \

$ [binom((13), (5)) dot.c binom((39), (8))] dot.c binom((39), (13)) dot.c binom((26), (13)) dot.c binom((13), (13)) $
 (Jancsi a 13 pikkből kap 5-öt, majd a 39 nem pikkből még 8-at, a többiek a maradék 39 lapon osztozkodnak)

Vagyis annak a valószínűsége, hogy Jancsi kezében 5 pikk van: \

$ P (A) = (binom((13), (5)) dot.c binom((39), (8)))/(binom((52), (13))) approx "0,1247" $.

Azon esetek száma, mikor Jancsinál is és az előtte ülőnél is 5 pikk van: \

$ [binom((13), (5)) dot.c binom((39), (8))] dot.c [binom((8), (5)) dot.c binom((31), (8))] dot.c binom((26), (13)) dot.c binom((13), (13)) $
 (A 13 pikk közül 5-öt kap Jancsi és még 8-at a nem pikkekből; a maradék 8 pikkből 5-öt megkap az előtte ülő és még 8 lapot kap a nem pikkekből; a másik két játékosnak a maradék 26 lapot osztják ki)

Vagyis így 
$ P (A B) = (binom((13), (5)) dot.c binom((39), (8)) dot.c binom((8), (5)) dot.c binom((31), (8)))/(binom((52), (13)) dot.c binom((39), (13))) approx "0,0068" $.

Ezzel 
$ P (B | A) = (P (A B))/(P (A)) approx "0,0545" $.

Tehát a kérdéses esemény valószínűsége 0,0545.

#strong[6. feladat] Hasonlóan az előző feladathoz most is kiosztjuk a francia kártya 52 lapját négy játékos között. Feltéve, hogy Jancsinál van pikk, mi a valószínűsége, hogy 2-nél több van nála?

#strong[Megoldás:] Vezessük be a következő eseményeket: \
$A$: Jancsinál van pikk; \
$overline(A)$: Jancsinál nincs pikk. \
$B$: Jancsinak 2-nél több pikkje van \
Így a keresett valószínűség: $P (B | A)$.

$ P (A) = 1 - P (overline(A)) = 1 - (binom((39), (13)) dot.c binom((39), (13)) dot.c binom((26), (13)) dot.c binom((13), (13)))/(binom((52), (13)) dot.c binom((39), (13)) dot.c binom((26), (13)) dot.c binom((13), (13))) = 1 - (binom((39), (13)))/(binom((52), (13))) approx "0,987" $.

(Ugyanis Jancsi csak a 39 nem pikk közül kaphat lapot, majd a többiek a megmaradt 39 lapon osztozhatnak.) \
$P (A B) = P (B)$ \
(Ugyanis $P (A B)$ jelentése Jancsinál van pikk ($A$) és 2-nél több van nála ($B$), ha $B$ esemény teljesül (2-nél több van nála), akkor az $A$ esemény is biztosan teljesül).

$P (B) = 1 - P (overline(B)) = 1 - P ("legfeljebb 2 pikk van nála")$

$P ("legfeljebb 2 pikk van nála") =$
$ P ("nincs pikk nála") + P ("1 pikk van nála") + P ("2 pikk van nála") = $

$ (binom((39), (13)))/(binom((52), (13))) + (binom((13), (1)) dot.c binom((39), (12)))/(binom((52), (13))) + (binom((13), (2)) dot.c binom((39), (11)))/(binom((52), (13))) approx $
$"0,0127" + "0,08" + "0,2" approx "0,298"$.

Azaz $P (overline(B)) = "0,298"$, így $P (B) = P (A B) = "0,702"$

Ezzel 
$ P (B | A) = (P (A B))/(P (A)) = ("0,702")/("0,987") approx "0,711" $.

Tehát a kérdéses esemény valószínűsége 0,711.

#strong[7. feladat] $A$ és $B$ legyenek független események, $P (A) = "0,6"$ és $P (B) = "0,3"$. Határozzuk meg az alábbiakat:

a)

$P (A dot.c B) =?$

b)

$P (overline(A) dot.c B) =?$

c)

$P (overline(A) dot.c overline(B)) =?$

d)

$P (A | B) =?$

e)

$P (overline(B) | A) =?$

#strong[Megoldás:]

a)

Mivel A és B függetlenek, ezért $P (A dot.c B) = P (A) dot.c P (B)$, így $P (A dot.c B) = "0,6" dot.c "0,3" = "0,18"$.

b)

Tudjuk, hogy ha A és B függetlenek, akkor $overline(A)$ és B is függetlenek, így 
$ P (overline(A) dot.c B) = P (overline(A)) dot.c P (B) = (1 - P (A)) dot.c P (B) = "0,4" dot.c "0,3" = "0,12" $.

c)

Hasonlóan az előzőhöz $overline(A)$ és $overline(B)$ is függetlenek, így 
$ P (overline(A) dot.c overline(B)) = P (overline(A)) dot.c P (overline(B)) = (1 - P (A)) dot.c (1 - P (B)) = "0,4" dot.c "0,7" = "0,28" $.

d)

Definíció szerint 
$ P (A | B) = (P (A dot.c B))/(P (B)) $, a függetlenség miatt pedig 
$ (P (A dot.c B))/(P (B)) = (P (A) dot.c P (B))/(P (B)) = P (A) = "0,6" $.

e)

Az előző mintájára 
$ P (overline(B) | A) = (P (overline(B) dot.c A))/(P (A)) = (P (overline(B)) dot.c P (A))/(P (A)) = P (overline(B)) = "0,7" $.

== Ellenőrző feladatok

#strong[1. Egy kockával háromszor dobunk egymás után. Feltéve, hogy dobunk hatost, mi a valószínűsége, hogy pontosan kétszer dobunk hatost?]

#emph[a)]0,1648

#emph[b)]0,1388

#emph[c)]0,0277

#emph[d)]0,2276

#emph[Helyes válasz: a)]

#strong[2. Jancsi 0,7 valószínűséggel visz virágot Juliskának. Ha Juliska virágot kap, 0,6 valószínűséggel puszit ad érte. Mi a valószínűsége, hogy Jancsi virágot visz és puszit is kap érte?]

#emph[a)]0,18

#emph[b)]0,42

#emph[c)]0,85

#emph[d)]0,46

#emph[Helyes válasz: b)]

#strong[3. Holnap 0,8 valószínűséggel esni fog az eső. Annak valószínűsége, hogy esik az eső és kirándulni megyünk 0,6. Feltéve, hogy holnap esik az eső, mekkora valószínűséggel megyünk kirándulni?]

#emph[a)]0,75

#emph[b)]0,5

#emph[c)]0,48

#emph[d)]0,6

#emph[Helyes válasz: a)]

#strong[4. Egy osztályban 10 fiú és 12 lány van. Három tanuló felel egy órán. Mi a valószínűsége, hogy az első fiú, a második lány, a harmadik ismét fiú, ha mindenki ugyanakkora valószínűséggel felel (egy tanuló legfeljebb egyszer felehet az órán)?]

#emph[a)]0,0183

#emph[b)]0,3381

#emph[c)]0,1168

#emph[d)]0,3506

#emph[Helyes válasz: c)]

#strong[5. A fenti osztályban mi annak a valószínűsége, hogy egymás után három fiú felel (egy tanuló legfeljebb egyszer felelhet)?]

#emph[a)]0,0779

#emph[b)]0,0922

#emph[c)]0,2315

#emph[d)]0,0632

#emph[Helyes válasz: a)]

#strong[6. Egy bajnokságban 4 budapesti és 12 vidéki csapat játszik. Mi a valószínűsége, hogy az első helyezett budapesti, a második vidéki, és a harmadik is vidéki csapat lesz? (Feltételezzük, hogy a csapatok azonos eséllyel versenyeznek a bajnoki címért.)]

#emph[a)]0,0740

#emph[b)]0,1406

#emph[c)]0,1289

#emph[d)]0,1571

#emph[Helyes válasz: d)]

#strong[7. $A$ és $B$ legyenek független események, $P (A) = "0,5"$ és $P (B) = "0,4"$. Ekkor $P (A dot.c overline(B)) =?$]

#emph[a)]0,2

#emph[b)]0,3

#emph[c)]0,4

#emph[d)]0,5

#emph[Helyes válasz: b)]

#strong[8. Ha$A$ és $B$ független események, és $P (A) = "0,1"$, $P (B) = "0,7"$, akkor $P (overline(A) | overline(B)) =?$]

#emph[a)]0,1

#emph[b)]0,7

#emph[c)]0,9

#emph[d)]0,27

#emph[Helyes válasz: c)]

A leckét befejeztem.
