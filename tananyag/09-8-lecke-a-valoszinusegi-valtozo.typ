// Forrás: lesson8.html — 8. lecke: A valószínűségi változó
= 8. lecke: A valószínűségi változó

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.9. fejezet

== Elméleti összefoglaló

Ha egy kísérlettel kapcsolatos elemi események mindegyikéhez egyértelműen hozzárendelünk egy-egy valós számot, akkor az elemi események $Ω$ halmazán egy $ξ: Ω arrow.r I R$ függvényt értelmezünk. Ezt a függvényt #strong[valószínűségi változó]nak nevezzük.

Ha egy kísérlet során az $a_(i)$ elemi esemény következik be és a valószínűségi változó megadásakor ehhez az $x_(i)$ értéket rendeltük, akkor azt mondjuk, hogy a $ξ$ valószínűségi változó az $x_(i)$ #strong[értéket] #strong[veszi] #strong[fel], az $x_(i)$-t pedig a $ξ$ egy #strong[lehetséges] #strong[érték]ének nevezzük.

Egy valószínűségi változót#strong[diszkrét]nek nevezünk, ha az véges sok értéket vesz fel, vagy értékei sorozatba rendezhetők (a lehetséges értékeinek halmaza megszámlálható).

Egy valószínűségi változót#strong[folytonosnak]nevezünk, ha a lehetséges értékei egy vagy több intervallumot alkotnak (lehet nem korlátos is).

Ha egy $Ω$ eseménytéren értelmezett $ξ$ diszkrét valószínűségi változó lehetséges értékei az $x_(k)$, $(k = "1,2," dots.c)$ valós számok, és egy esemény bekövetkezésekor a $ξ$ értéke $x_(i)$, akkor azt mondjuk, hogy a $\{ξ = x_(i) \}$ esemény következik be és az esemény bekövetkezési valószínűségét $p_(i) = P (ξ = x_(i))$-vel jelöljük.

Egy $ξ$ diszkrét valószínűségi változó lehetséges értékeihez tartozó bekövetkezési valószínűségek összességét a $ξ$ #strong[eloszlásá]nak nevezzük. Azaz ha a $ξ$ lehetséges értékei az $x_(k)$, $(k = "1,2," dots.c)$ számok, akkor a $ξ$ eloszlása a $p_(k) = P (ξ = x_(k))$, $(k = "1,2," dots.c)$ bekövetkezési valószínűségek összessége.

== Kidolgozott feladatok

#strong[1. feladat] Egy szabályos dobókockát elgurítunk. Adjunk meg ezzel kapcsolatban legalább három valószínűségi változót!

#strong[Megoldás:] Nyilván rengeteg lehetőségünk van, a leírtaktól eltérő megoldások is lehetnek. \
A valószínűségi változó legyen a dobott szám. Ekkor a lehetséges értékek: 1, 2, 3, 4, 5, 6. \
$ξ$ értéke legyen 0, ha a dobott szám páros, és 1, ha páratlan. \
$ξ$ értéke legyen 2, ha a kocka a dobás után az asztalon marad, és 1, ha nem. \
#emph[Stb.]

A fentiekből látszik, hogy egy kísérlethez nagyon sokféle valószínűségi változót rendelhetünk. A feladat jellege dönti el, hogy mikor milyen valószínűségi változót érdemes vizsgálni.

#strong[2. feladat] 8 és 9 óra között valamikor beérek a munkahelyemre. Adjunk meg ezzel kapcsolatban egy diszkrét és egy folytonos valószínűségi változót!

#strong[Megoldás:] Az előzőhöz hasonlóan itt is több (végtelen sok) megoldás létezik. \
Példa folytonos valószínűségi változóra: \
A valószínűségi változó legyen a beérkezés időpontja, tehát egy szám a $[8; 9]$ intervallumból. \
Példa diszkrét valószínűségi változóra: \
A valószínűségi változó értéke legyen 1, ha fél kilenc előtt beérek, és legyen -1, ha nem.

#strong[3. feladat] Két szabályos dobókockát elgurítunk, és azt vizsgáljuk, hogy a dobott számok szorzata páros vagy páratlan. Adjunk meg egy megfelelő valószínűségi változót és írjuk fel az eloszlását!

#strong[Megoldás:] A két kockával kapcsolatos események közül minket most csak a dobott számok szorzatának paritása érdekel, így a valószínűségi változónk csupán két értékkel rendelkezik. Pl.: 
$ ξ: = \{binom(("0," "ha a szorzat páros"), ("1," "ha a szorzat páratlan")) $. (Természetesen más számértékek is lehetnek.) \
$ξ$ eloszlásának felírásához ismernünk kell az egyes kimenetelek valószínűségét.

Annak valószínűsége, hogy a szorzat páratlan: a szorzat akkor lesz páratlan, ha mindkét tényezője páratlan. Vagyis az egyik és a másik kockával is 3-3-féle lehetőségünk van, így $3 dot.c 3 = 9$ lehetőség. Az összes esetek száma pedig $6 dot.c 6 = 36$. Így annak valószínűsége, hogy a szorzat páratlan: 
$ (9)/(36) = (1)/(4) $.

Ebből következően annak valószínűsége, hogy a szorzat páros: 
$ 1 - (1)/(4) = (3)/(4) $

Így $ξ$ eloszlása: 
$ ξ: \{mat(delim: #none, (0), (1); (), (); ((3)/(4)), ((1)/(4))) $

#strong[4. feladat] Egy pakli magyar kártyából kétszer húzunk úgy, hogy a kihúzott lapot visszatesszük. Jelentse $ξ$ a kihúzott pirosak számát. Írjuk fel $ξ$ eloszlását!

#strong[Megoldás:] Mivel kétszer húzunk, ezért a kihúzott pirosak száma lehet 0, 1, 2. A pakliban 32 lap van, ebből 8 piros (24 nem piros). Tehát annak valószínűsége, hogy egy húzás alkalmával pirosat húzunk: 
$ (8)/(32) = (1)/(4) $. Nyilván a nem piros valószínűsége 
$ (3)/(4) $.

Annak valószínűsége, hogy nem húzunk pirosat: 
$ (3)/(4) dot.c (3)/(4) = (9)/(16) $

Annak valószínűsége, hogy két pirosat húzunk: 
$ (1)/(4) dot.c (1)/(4) = (1)/(16) $

Annak valószínűsége, hogy egy pirosat húzunk: 
$ 2 dot.c (1)/(4) dot.c (3)/(4) = (6)/(16) $
 (most a pirosat húzhatjuk elsőre vagy másodikra is)

Így $ξ$ eloszlása: 
$ ξ: \{mat(delim: #none, (0), (1), (2); (), (), (); ((9)/(16)), ((6)/(16)), ((1)/(16))) $

#strong[5. feladat] Balatonmackóalsón 
$ (1)/(7) $
 valószínűséggel esik az eső, 
$ (6)/(7) $
 valószínűséggel nem. Egy esős na a lángossütőnek 1000 Ft, az esernyőárusnak 5000 Ft bevételt jelent, még ha nem esik az eső, akkor 12 000 Ft, illetve 0 Ft-ot keresnek. Írjuk fel mindkét ember számára a napi bevételt leíró valószínűségi változót!

#strong[Megoldás:] Ez a feladat ismét arra példa, hogy ugyanazon kísérlethez többféle valószínűségi változót is rendelhetünk. Itt az ellenérdekelt árusokra vonatkozó valószínűségi változók ha nem is egymás fordítottjai, de eltérő súlyokkal veszik figyelembe az eseményeket:

$ ξ_("esernyős"): \{mat(delim: #none, (0), (5000); (), (); ((6)/(7)), ((1)/(7))) $, 
$ ξ_("lángosos"): \{mat(delim: #none, (1000), (12000); (), (); ((1)/(7)), ((6)/(7))) $

== Ellenőrző kérdések

#strong[1 Egy szabályos dobókockával kétszer dobunk. Az alábbiak közül melyik nem valószínűségi változó?]

#emph[a)]
$ ξ: \{binom(("1," "ha a dobott számok szorzata páros"), (- "1," "ha a dobott számok szorzata páratlan")) $

#emph[b)]$ξ$ értéke a dobott számok szorzata

#emph[c)]
$ ξ: \{binom(("2," "ha a dobott számok összege 5-nél kisebb"), ("1," "ha a dobott számok összege 8-nál nagyobb")) $

#emph[d)]$ξ$ értéke a dobott számok összege

#emph[Helyes válasz: c)]

#strong[2 Ha egy kísérlet lehetséges eredményei intervallumot alkotnak, akkor a hozzárendelhető valószínűségi változóra igaz, hogy...]

#emph[a)]csak folytonos eloszlású lehet.

#emph[b)]csak diszkrét eloszlású lehet.

#emph[c)]csak végtelen sok értékű lehet.

#emph[d)]lehet diszkrét is és folytonos is.

#emph[Helyes válasz: d)]

#strong[3 Ha egy kísérletnek véges sok kimenetele lehetséges, akkor a hozzárendelhető valószínűségi változóra igaz, hogy...]

#emph[a)]csak véges sok értéke lehet.

#emph[b)]lehet diszkrét is és folytonos eloszlású is.

#emph[c)]lehet végtelen sok értéke.

#emph[d)]lehet folytonos eloszlású.

#emph[Helyes válasz: a)]

#strong[4 A 32 lapos magyar kártyából kétszer húzunk visszatevéssel. Jelölje $ξ$ a kihúzott ászok számát. Ekkor $ξ$ eloszlása:]

#emph[a)]
$ ξ: \{mat(delim: #none, (0), (1), (2); (), (), (); ((49)/(64)), ((7)/(64)), ((1)/(64))) $

#emph[b)]
$ ξ: \{mat(delim: #none, (0), (1), (2); (), (), (); ((49)/(64)), ((14)/(64)), ((1)/(64))) $

#emph[c)]
$ ξ: \{mat(delim: #none, (0), (1), (2); (), (), (); ((26)/(32)), ((4)/(32)), ((2)/(32))) $

#emph[d)]
$ ξ: \{mat(delim: #none, (0), (1), (2); (), (), (); ((784)/(1024)), ((224)/(1024)), ((4)/(1024))) $

#emph[Helyes válasz: b)]

#strong[5 Egy szabályos dobókockával addig dobunk, amíg nem dobunk hatost. A bank annyi forintot fizet nekünk, ahányadikra dobtuk a hatost. Jelentse $ξ$ a nyeremény összegét. Ekkor $ξ$ eloszlása:]

#emph[a)]
$ ξ: \{mat(delim: #none, (1), (2), (3), (4), (5), (6); (), (), (), (), (), (); ((1)/(6)), ((1)/(6)), ((1)/(6)), ((1)/(6)), ((1)/(6)), ((1)/(6))) $

#emph[b)]
$ ξ: \{mat(delim: #none, (0), (1), (2), (dots.c), (k), (dots.c); (), (), (), (), (), (); ((1)/(6)), ((1)/(36)), ((1)/(216)), (dots.c), ((1)/(6^(k))), (dots.c)) $

#emph[c)]
$ ξ: \{mat(delim: #none, (1), (2), (dots.c), (k), (dots.c); (), (), (), (), (); ((1)/(6)), ((1)/(6) dot.c (5)/(6)), (dots.c), ((1)/(6) dot.c (((5)/(6)))^(k - 1)), (dots.c)) $

#emph[d)]
$ ξ: \{mat(delim: #none, (1), (2), (dots.c), (k), (dots.c); (), (), (), (), (); ((1)/(6)), ((1)/(6^(2))), (dots.c), ((1)/(6^(k))), (dots.c)) $

#emph[Helyes válasz: c)]

#strong[6 Egy kockával kétszer dobunk. $ξ$ értéke legyen a dobott számok közül a nem kisebb (pl.: (3,4) esetén 4; (2,2), esetén 2). $ξ$ eloszlása:]

#emph[a)]
$ ξ: \{mat(delim: #none, (1), (2), (3), (4), (5), (6); (), (), (), (), (), (); ((1)/(36)), ((3)/(36)), ((5)/(36)), ((7)/(36)), ((9)/(36)), ((11)/(36))) $

#emph[b)]
$ ξ: \{mat(delim: #none, (2), (3), (4), (5), (6); (), (), (), (), (); ((1)/(36)), ((4)/(36)), ((9)/(36)), ((16)/(36)), ((25)/(36))) $

#emph[c)]
$ ξ: \{mat(delim: #none, (1), (2), (3), (4), (5), (6); (), (), (), (), (), (); ((1)/(6)), ((1)/(6)), ((1)/(6)), ((1)/(6)), ((1)/(6)), ((1)/(6))) $

#emph[d)]
$ ξ: \{mat(delim: #none, (1), (2), (3), (4), (5), (6); (), (), (), (), (), (); ((1)/(6)), ((4)/(36)), ((9)/(36)), ((16)/(36)), ((25)/(36)), ((36)/(36))) $

#emph[Helyes válasz: a)]

A leckét befejeztem.
