// Forrás: lesson19.html — 18. lecke: Egyszerűbb statisztikai mérőszámok meghatározása
= 18. lecke: Egyszerűbb statisztikai mérőszámok meghatározása

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 3.1., 3.2. és 3.3. fejezet

== Elméleti összefoglaló

A mintaelemek számtani középértékét #strong[mintaátlag]nak, vagy #strong[empirikus közép]nek nevezzük és $(hat(m))_(n)$-pal jelöljük, azaz 
$ (hat(m))_(n) = (1)/(n) dot.c sum_(i = 1)^(n) ξ_(i) $.

A mintaelemek közepüktől való eltérésnégyzeteinek átlagát a #strong[minta szórásnégyzeté]nek, vagy #strong[empirikus (tapasztalati) szórásnégyzet]ének nevezzük és $(hat(σ))_(n)^(2)$-tel jelöljük, azaz 
$ (hat(σ))_(n)^(2) = (1)/(n) dot.c sum_(i = 1)^(n) ((ξ_(i) - (hat(m))_(n)))^(2) $.

A #strong[korrigált tapasztalati szórásnégyzet]et az 
$ (hat(s))_(n)^(2) = (n)/(n - 1) dot.c (hat(σ))_(n)^(2) $
 formulával definiáljuk.

A valószínűség-számítás részben mondottakkal megegyezően igazolható, hogy az empirikus szórásnégyzet 
$ (hat(σ))_(n)^(2) = (1)/(n) dot.c sum_(i = 1)^(n) ξ_(i)^(2) - (((1)/(n) dot.c ξ_(i)))^(2) = (1)/(n) dot.c sum_(i = 1)^(n) ξ_(i)^(2) - (hat(m))_(n)^(2) $
 alakban is írható.

A $ξ_(1), ξ_(2),..., ξ_(n)$ mintavételi változók #strong[nagyság szerint növekvően rendezett értékei] közül az $i$-ediket $ξ_(i)^(times)$-vel ($i$= 1, ..., $n$) jelöljük.

A minta legkisebb és legnagyobb elemének számtani közepét, azaz 
$ (ξ_(1)^(times) + ξ_(n)^(times))/(2) $
-t a #strong[minta középpontjá]nak nevezzük.

A minta legnagyobb és legkisebb elemének különbségét, azaz $ξ_(n)^(times) - ξ_(1)^(times)$-t a #strong[minta terjedelmé]nek nevezzük.

A minta #strong[(empirikus) mediánja]$ξ_(m)^(times)$, ha $n$ = 2$m$-1, és 
$ (ξ_(m)^(times) + ξ_(m + 1)^(times))/(2) $, ha #strong[n] = 2$m$, azaz páratlan elemszám esetén a középső érték, páros elemszám esetén pedig a két középső érték átlaga.

A $ξ_(1), ξ_(2),..., ξ_(n)$ minta eloszlásfüggvénye (empirikus eloszlásfüggvény) 
$ F_(n) (x) = \{mat(delim: #none, ("0," "ha" x <= ξ_(1)^(times),); ((k)/(n), "ha" ξ_(k)^(times) < x < ξ_(k + 1)^(times), "ha" k = "1,2,...," n - 1); ("1," "ha" x >= ξ_(n)^(times))) $, \
ahol $ξ_(i)^(times)$ a minta növekvő nagyság szerint rendezett elemei közül az $i$-edik.

Legyen $ξ_(1), ξ_(2),..., ξ_(n)$ egy adott $n$elemű minta, az $a$,$b$számokra pedig teljesüljön az $a <= ξ_(1)^(times)$és a $ξ_(n)^(times) < b$ feltétel. Osszuk fel az $[a; b]$ intervallumot $m$részintervallumra (osztályra) az $a = x_(0) < x_(1) < dots.c < x_(m - 1) < x_(m) = b$ osztópontok segítségével. Az egyes $[x_(i - 1), x_(i))$ részintervallumba eső mintaelemek számát jelöljük $k_(i)$-vel ($i$ = 1, 2, ..., $m$).

A #strong[gyakorisági hisztogram]ot úgy kapjuk, hogy az $[x_(i - 1), x_(i))$intervallumra 
$ (k)/(x_(i) - x_(i - 1)) $
 magasságú téglalapot rajzolunk ($i$= 1, 2, ..., $m$).

A #strong[sűrűség hisztogram]ot úgy kapjuk, hogy az $[x_(i - 1), x_(i))$ intervallumra 
$ (k)/(n dot.c (x_(i) - x_(i - 1))) $
 magasságú téglalapot rajzolunk ($i$= 1, 2, ..., $m$).

== Kidolgozott feladatok

#strong[1. feladat] Egy focicsapat játékosainak cm-ben mért magasságai a következők: \
189, 191, 185, 188, 190, 175, 180, 178, 185, 179, 184. \
Határozzuk meg ezen adathalmaz jellemzőit:

a)

mintaátlag

b)

tapasztalati szórásnégyzet

c)

korrigált tapasztalati szórásnégyzet

d)

a minta középpontja

e)

terjedelem

f)

medián

#strong[Megoldás:]

a)

a mintaátlag: 
$ (hat(m))_(n) = (1)/(n) dot.c sum_(i = 1)^(n) ξ_(i) $, azaz
$ (hat(m))_(n) = (1)/(11) dot.c (189 + 191 + 185 + 188 + 190 + 175 + 180 + 178 + 185 + 179 + 184) = 184 $

b)

tapasztalati szórásnégyzet: 
$ (hat(σ))_(n)^(2) = (1)/(n) dot.c sum_(i = 1)^(n) ((ξ_(i) - (hat(m))_(n)))^(2) $, azaz
$ (hat(σ))_(n)^(2) = (1)/(11) dot.c (25 + 49 + 1 + 16 + 36 + 81 + 16 + 36 + 1 + 25 + 0) = 26 $

c)

korrigált tapasztalati szórásnégyzet: 
$ (hat(s))_(n)^(2) = (n)/(n - 1) dot.c (hat(σ))_(n)^(2) $, azaz
$ (hat(s))_(n)^(2) = (11)/(10) dot.c 26 = "28,6" $

d)

a minta középpontja:Ehhez először nagyság szerint nem csökkenő sorrendben kell rendezni az adatokat:175, 178, 179, 180, 184, 185, 185, 188, 189, 190, 191.A minta középpontja a rendezett mintában az első és az utolsó elem átlaga, azaz
$ (175 + 191)/(2) = 183 $

e)

a minta terjedelme:A legnagyobb és a legkisebb elem különbsége, azaz$191 - 175 = 16$

f)

a minta mediánja:A rendezett mintában a középső érték (páros elemszámú minta esetén a két középső átlaga), azaz most a hatodik, tehát 185.

#strong[2. feladat] Egy középiskola végzős diákjai a következő eredményt érték el a matematika érettségin: \
jeles (5): 15 fő \
jó (4): 23 fő \
közepes (3): 38 fő \
elégséges (2): 32 fő \
elégtelen(1): 10 fő \
Készítsük el az érdemjegyek gyakorisági hisztogramját, határozzuk meg a mintaátlagot, a mediánt, a tapasztalati szórást és a korrigált tapasztalati szórást!

#strong[Megoldás:] Az egyes részintervallumok hossza megegyezik (egységnyi), az oszlopok magassága pedig a gyakorisági értékkel egyenlő.

#align(center)[#image("kepek/18_1.png", width: 72%)]

A mintaátlag: \
Az összes diák: $15 + 23 + 38 + 32 + 10 = 118 "fő"$ \
Így az átlag: 
$ (hat(m))_(n) = (1)/(118) dot.c (15 dot.c 5 + 23 dot.c 4 + 38 dot.c 3 + 32 dot.c 2 + 10 dot.c 1) = (355)/(118) approx "3,0084" $
 \
A medián: \
Páros elemszámú minta esetén a rendezett minta két középső elemátlaga, azaz most a 118 elemű mintánál az 59. és a 60. elem átlaga. \
A rendezett minta: \

$ (underbrace(("1," ""..., "" 1), "︸"))_(1 - "10."), "" (underbrace(("2," ""..., "2"), "︸"))_(11 - "42."), "" (underbrace(("3," ""..., "3"), "︸"))_(43 - "80."), "" (underbrace(("4," ""..., "4"), "︸"))_(81 - "103."), "" (underbrace(("5," ""..., "5"), "︸"))_(104 - "118.") $
 \
Mivel az 59. és 60. elem is 3, ezért a medián 
$ (3 + 3)/(2) = 3 $. \
A tapasztalati szórás: \
A tapasztalati szórás a tapasztalati szórásnégyzet négyzetgyöke. A tapasztalati szórásnégyzet meghatározására most célszerűbb a 
$ (hat(σ))_(n)^(2) = (1)/(n) dot.c sum_(i = 1)^(n) ξ_(i)^(2) - (hat(m))_(n)^(2) $
 formulát használni. Ebből $(hat(m))_(n)$ már ismert. \

$ (1)/(n) dot.c sum_(i = 1)^(n) ξ_(i)^(2) = (1)/(118) dot.c (15 dot.c 25 + 23 dot.c 16 + 38 dot.c 9 + 32 dot.c 4 + 10 dot.c 1) = (1223)/(118) approx "10,3644" $
 \
Így a tapasztalati szórásnégyzet: $(hat(σ))_(n)^(2) approx "10,3644" - ("3,0084")^(2) = "1,3139"$, \
a tapasztalati szórás pedig: $(hat(σ))_(n) approx "1,1462"$ \
A korrigált tapasztalati szórást természetesen a korrigált tapasztalati szórásnégyzetből fogjuk meghatározni, amelyről tudjuk, hogy 
$ (hat(s))_(n)^(2) = (n)/(n - 1) dot.c (hat(σ))_(n)^(2) $. \
Így a korrigált tapasztalati szórásnégyzet: 
$ (hat(s))_(n)^(2) approx (118)/(117) dot.c "1,3139" = "1,3251" $, \
a korrigált tapasztalati szórás pedig: $(hat(s))_(n) approx "1,1511"$ \
Látható, hogy a tapasztalati szórás és a korrigált tapasztalati szórás között nagy elemszámú mintánál igen csekély az eltérés (most kevesebb, mint 0,005).

#strong[3. feladat] Egy vállalat dolgozóinak bruttó fizetéseiről a következőket tudjuk: \
50 000-100 000 Ft: 3 fő \
100 000-150 000 Ft: 6 fő \
150 000-200 000 Ft: 5 fő \
200 000-250 000 Ft: 3 fő \
250 000-300 000 Ft: 2 fő \
Készítsük le a bruttó fizetések gyakorisági hisztogramját, tapasztalati eloszlásfüggvényét, továbbá a mintaátlag és a minta szórásnégyzetének becslését!

#strong[Megoldás:] A gyakorisági hisztogram: \
Az egyes részintervallumok hossza 50 000 egység (egyenletes felosztás), a téglalapok magassága pedig az adott intervallumba eső elemek számával egyenlő.

#align(center)[#image("kepek/18_2.png", width: 72%)]

A tapasztalati eloszlásfüggvény: \
Osztályokban (tól-ig) adott gyakoriságok esetén a tapasztalati eloszlásfüggvénynél az ugrásokat az osztályközepeknél jelöljük. Esetünkben az osztályok: $[50; 100)$, $[100; 150)$, $[150; 200)$, $[200; 250)$ és $[250; 300)$ (ezer Ft), így az osztályközepek pedig 75, 125, 175, 225, 275 (ezer Ft). \
A tapasztalati eloszlásfüggvény:

#align(center)[#image("kepek/18_3.png", width: 72%)]

Az egyes téglalapok magassága: \

$ (3)/(19) $, 
$ (3 + 6)/(19) = (9)/(19) $, 
$ (3 + 6 + 5)/(19) = (14)/(19) $, 
$ (3 + 6 + 5 + 3)/(19) = (17)/(19) $, 
$ (3 + 6 + 5 + 3 + 2)/(19) = (19)/(19) = 1 $

A mintaátlag becslése: \

$ (hat(m))_(n) approx (1)/(n) dot.c sum_(i = 1)^(m) (x_(i) + x_(i - 1))/(2) dot.c k_(i) $, ahol $n$ a minta elemszáma, $m$ az osztályok száma, $k_(i)$ az i-edik osztályba eső elemek száma, 
$ (x_(i) + x_(i - 1))/(2) $
 pedig az osztályközép. \
Így a mintaátlag becslése: \

$ (hat(m))_(n) approx (1)/(19) dot.c (75 dot.c 3 + 125 dot.c 6 + 175 dot.c 5 + 225 dot.c 3 + 275 dot.c 2) dot.c 1000 = (3075000)/(19) approx "161842,1" $

A tapasztalati szórásnégyzet becslése: \

$ (hat(σ))_(n)^(2) approx (1)/(n) dot.c (sum_(i = 1)^(m) (((x_(i) + x_(i - 1))/(2)))^(2) dot.c k_(i) - ((1)/(n) dot.c sum_(i = 1)^(m) (x_(i) + x_(i - 1))/(2) dot.c k_(i)))^(2) = $

$ (1)/(19) dot.c (75^(2) dot.c 3 + 125^(2) dot.c 6 + 175^(2) dot.c 5 + 225^(2) dot.c 3 + 275^(2) dot.c 2) dot.c 1000^(2) - (((3075000)/(19)))^(2) = 3642659280 $
 \
A szórás becslése így $(hat(σ))_(n) approx "60354,4"$

== Ellenőrző feladatok

#strong[1. Adott a következő minta: \
8,22; 6,42; 7,53; 6,55; 8,07; 7,37; 7,56; 9,02; 8,55; 7,93. \
A mintaátlag:]

#emph[a)]7,702

#emph[b)]7,722

#emph[c)]7,227

#emph[d)]7,272

#emph[Helyes válasz: b)]

#strong[2. A fenti minta tapasztalati szórása:]

#emph[a)]0,6709

#emph[b)]0,8191

#emph[c)]0,6038

#emph[d)]0,7770

#emph[Helyes válasz: d)]

#strong[3. A fenti minta korrigált tapasztalati szórása:]

#emph[a)]0,6709

#emph[b)]0,8191

#emph[c)]0,6038

#emph[d)]0,7770

#emph[Helyes válasz: b)]

#strong[4. A fenti minta mediánja:]

#emph[a)]7,745

#emph[b)]7,56

#emph[c)]7,93

#emph[d)]8,075

#emph[Helyes válasz: a)]

#strong[5. A fenti minta terjedelme:]

#emph[a)]2,6

#emph[b)]1,65

#emph[c)]2,13

#emph[d)]2,3

#emph[Helyes válasz: a)]

#strong[6. Ha egy 9 elemű minta tapasztalati szórása 1,24, akkor korrigált tapasztalati szórásnégyzete:]

#emph[a)]13,8384

#emph[b)]1,395

#emph[c)]1,7298

#emph[d)]1,24

#emph[Helyes válasz: c)]

#strong[7. Ha egy statisztikai minta minden eleme 12, akkor tapasztalati szórása]

#emph[a)]nem létezik

#emph[b)]0

#emph[c)]1,2

#emph[d)]1,44

#emph[Helyes válasz: b)]

#strong[8. A tapasztalati eloszlásfüggvény]

#emph[a)]folytonos függvény.

#emph[b)]deriváltja a tapasztalati sűrűségfüggvény.

#emph[c)]lépcsős függvény.

#emph[d)]grafikonja alatti terület 1.

#emph[Helyes válasz: c)]

#strong[9. Az alábbiak közül melyik hamis:]

#emph[a)]Az átlag a várható érték torzítatlan becslése.

#emph[b)]A tapasztalati szórás a szórás torzítatlan becslése.

#emph[c)]A korrigált tapasztalati szórás a szórás torzítatlan becslése.

#emph[d)]A relatív gyakoriság a valószínűség torzítatlan becslése.

#emph[Helyes válasz: b)]

A leckét befejeztem.
