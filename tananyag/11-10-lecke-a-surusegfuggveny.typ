// Forrás: lesson10.html — 10. lecke: A sűrűségfüggvény
= 10. lecke: A sűrűségfüggvény

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.9. fejezet

== Elméleti összefoglaló

Egy $ξ$ valószínűségi változót #strong[folytonos] #strong[eloszlású]nak mondunk, ha az eloszlásfüggvénye integrálfüggvény, azaz van olyan $f$ függvény, amelyre

$ integral_(- infinity)^(x) f (t) "" d t = F (x), "" "" x in I R. $

Ezt az $f$ függvényt a $ξ$ valószínűségi változó #strong[sűrűségfüggvény]ének nevezzük.

Tetszőleges folytonos eloszlású $ξ$ valószínűségi változó $f$ sűrűségfüggvénye az alábbi tulajdonságokkal rendelkezik:

1.

$F^(') = f$,

2.

$f (x) >= "0," "" x in D_(f)$,

3.

$ integral_(- infinity)^(+ infinity) f (t) d t = 1 $,

4.

$ P (ξ < a) = F (a) = integral_(- infinity)^(a) f (t) d t $,

5.

$ P (ξ >= a) = 1 - F (a) = 1 - integral_(- infinity)^(a) f (t) d t = integral_(a)^(+ infinity) f (t) d t $,

6.

$ P (a <= ξ < b) = F (b) - F (a) = integral_(a)^(b) f (t) d t $.

== Kidolgozott feladatok

#strong[1. feladat] Határozzuk meg az alábbi eloszlásfüggvényekkel rendelkező valószínűségi változók sűrűségfüggvényeit:

a)

$ F (x) = \{mat(delim: #none, ("0," "ha" x <= 3); ((x^(2) - 9)/(7), "ha" 3 < x <= 4); ("1," "ha" x > 4)) $

b)

$ F (x) = \{binom(("0," "ha" x <= 2), (1 - (16)/(x^(4)), "ha 2" < x)) $

#strong[Megoldás:] Mindkét esetben azt használjuk fel, hogy a sűrűségfüggvény az eloszlásfüggvény deriváltja, azaz $f (x) = F ' (x)$. Azt kell szem előtt tartani, hogy az egyes részintervallumokon mi az $F (x)$ függvény.

a)

Az eloszlásfüggvény 3-nál kisebb, illetve 4-nél nagyobb x-ek setén konstans, tehát ekkor a deriváltja nulla. A két érték között 
$ F (x) = (x^(2) - 9)/(7) $, ennek deriváltja pedig 
$ F ' (x) = (2 x)/(7) $. Így a valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((2 x)/(7), "ha" 3 < x <= 4), ("0," "különben")) $.

b)

Most az eloszlásfüggvény $x <= 2$ esetén konstans, tehát a deriváltja 0. 2-nél nagyobb x-ek esetén 
$ F (x) = 1 - (16)/(x^(4)) $, ennek deriváltja 
$ F ' (x) = (64)/(x^(5)) $. Így a valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(("0," "ha" x <= 2), ((64)/(x^(5)), "ha 2" < x)) $.

#strong[2. feladat] Adott a következő függvény: 
$ f (x) = \{binom((a dot.c x^(2), "ha 1" < x <= 3), ("0," "különben")) $. Mennyi legyen az "$a$" paraméter értéke, hogy $f (x)$ egy valószínűségi változó sűrűségfüggvénye legyen?

#strong[Megoldás:] Az $f (x)$ függvény akkor lesz sűrűségfüggvény, ha teljesül rá a következő két tulajdonság: $f (x) >= 0$ minden valós $x$ esetén, és 
$ integral_(- infinity)^(infinity) f (x) d x = 1 $.

Az első tulajdonság miatt $a >= 0$. A második tulajdonság: 
$ integral_(- infinity)^(infinity) f (x) d x = integral_(1)^(3) a dot.c x^(2) d x $, mivel elég azon az intervallumon integrálni, ahol $f (x)$ nem nulla. Azt szeretnénk, hogy $f (x)$ sűrűségfüggvény legyen, vagyis az 
$ integral_(1)^(3) a dot.c x^(2) d x = 1 $
 egyenlőségnek kell teljesülni, ebből pedig "$a$" paraméter értéke meghatározható: \

$ integral_(1)^(3) a dot.c x^(2) d x = a dot.c integral_(1)^(3) x^(2) d x = a dot.c ([(x^(3))/(3)])_(1)^(3) = a dot.c ((27)/(3) - (1)/(3)) = a dot.c (26)/(3) = 1 $. \
Ebből pedig 
$ a = (3)/(26) $
 következik.

#strong[3. feladat] Adott a következő 
$ f (x) = \{binom(((a)/(x^(4)), "ha 3" < x), ("0," "különben")) $. Mennyi legyen az "$a$" paraméter értéke, hogy $f (x)$ egy valószínűségi változó sűrűségfüggvénye legyen?

#strong[Megoldás:] A feladat abban tér el az előzőtől, hogy nem egy határozott, hanem egy impropius integrál kiszámítását igényli.

Mivel $f (x) >= 0$ kell, hogy teljesüljön, ezért $a >= 0$. Másrészt teljesülnie kell az 
$ integral_(- infinity)^(infinity) f (x) d x = 1 $
 egyenlőségnek is. Most is elég ott integrálni, ahol $f (x)$ nem nulla, tehát 
$ integral_(- infinity)^(infinity) f (x) d x = integral_(3)^(infinity) (a)/(x^(4)) d x $. Az "$a$" paraméter az 
$ integral_(3)^(infinity) (a)/(x^(4)) d x = 1 $
 egyenlőségből határozható meg: 
$ integral_(3)^(infinity) (a)/(x^(4)) d x = a dot.c integral_(3)^(infinity) (1)/(x^(4)) d x = a dot.c integral_(3)^(infinity) x^(- 4) d x = a dot.c ([(x^(- 3))/(- 3)])_(3)^(infinity) = a dot.c ([(- 1)/(3 dot.c x^(3))])_(3)^(infinity) = 0 - (- a) dot.c (1)/(3 dot.c 27) = (a)/(81) = 1 $. Ebből pedig $a = 81$ következik.

#strong[4. feladat] A $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom(((3)/(14) dot.c sqrt(x), "ha 1" < x <= 4), ("0," "különben")) $.

a)

Igazoljuk, hogy $f (x)$ valóban sűrűségfüggvény!

b)

Számítsuk ki a $P (2 < ξ <= 3)$ és a $P (ξ > 3)$ valószínűségeket!

#strong[Megoldás:]

a)

Az előző feladatok alapján nyilvánvaló, hogy az $f (x) >= 0$ és az 
$ integral_(- infinity)^(infinity) f (x) d x = 1 $
 tulajdonságokat kell ellenőriznünk. $1 < x <= 4$ esetén 
$ sqrt(x) $
 értelmezett (pozitív x-ek), értéke pozitív, így $f (x) >= 0$. A másik tulajdonság vizsgálatánál most is elég ott integrálni, ahol $f (x)$ nullától különböző, tehát
$ integral_(- infinity)^(infinity) f (x) d x = integral_(1)^(4) (3)/(14) dot.c sqrt(x) d x = (3)/(14) dot.c integral_(1)^(4) x^((1)/(2)) d x = (3)/(14) dot.c ([(x^((3)/(2)))/((3)/(2))])_(1)^(4) = (3)/(14) dot.c (2)/(3) dot.c ([x^((3)/(2))])_(1)^(4) = (1)/(7) dot.c (8 - 1) = 1 $,így $f (x)$ valóban sűrűségfüggvény.

b)

A sűrűségfüggvény tulajdonságai alapján:
$ P (2 < ξ <= 3) = integral_(2)^(3) f (x) d x = integral_(2)^(3) (3)/(14) dot.c sqrt(x) d x = (3)/(14) dot.c ([(2)/(3) dot.c x^((3)/(2))])_(2)^(3) = (1)/(7) dot.c (sqrt(27) - sqrt(8)) approx "0,338" $

$ P (ξ > 3) = integral_(3)^(infinity) f (x) d x = integral_(3)^(4) (3)/(14) dot.c sqrt(x) d x $, hiszen f(x) 4-nél nagyobb x-ek esetén nulla.
$ integral_(3)^(4) (3)/(14) dot.c sqrt(x) d x = (1)/(7) dot.c ([x^((3)/(2))])_(3)^(4) = (1)/(7) dot.c (8 - sqrt(27)) approx "0,400" $.Vagyis $P (ξ > 3) approx "0,400"$

#strong[5. feladat] Legyen $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom((5 dot.c e^(- 5 x), "ha 0" < x), ("0," "különben")) $.

a)

Határozzuk meg $ξ$ eloszlásfüggvényét!

b)

Milyen "a" értékre lesz 
$ P (ξ < a) = (1)/(2) $
?

#strong[Megoldás:]

a)

A kapcsolatot az eloszlás- és sűrűségfüggvény között a következőképpen is felírhatjuk: 
$ F (x) = integral_(- infinity)^(x) f (t) d t $. Ebből következően ha $x <= 0$, akkor $F (x) = 0$. Ha $x > 0$, akkor pedig 
$ F (x) = integral_(0)^(x) 5 dot.c e^(- 5 t) d t = ([- e^(- 5 t)])_(0)^(x) = - e^(- 5 x) - (- e^(- 5 dot.c 0)) = 1 - e^(- 5 x) $.Tehát az eloszlásfüggvény: 
$ F (x) = \{binom((1 - e^(- 5 x), "ha 0" < x), ("0," "különben")) $.

b)

A $P (ξ < a)$ valószínűség a sűrűségfüggvényből és az eloszlásfüggvényből is felírható: 
$ P (ξ < a) = integral_(- infinity)^(a) f (x) d x $
 vagy $P (ξ < a) = F (a)$.Az előbbi esetben az 
$ integral_(0)^(a) 5 dot.c e^(- 5 x) d x = (1)/(2) $, az utóbbi esetben pedig az 
$ 1 - e^(- 5 a) = (1)/(2) $
 egyenletet kell "a"-ra megoldani (az integrálás is erre az egyenletre vezet).
$ 1 - e^(- 5 a) = (1)/(2) $, ebből 
$ e^(- 5 a) = (1)/(2) $. Vegyük mindkét oldal "e" alapú logaritmusát: 
$ - 5 a = ln (1)/(2) $. Ebből pedig 
$ a = (ln (1)/(2))/(- 5) = (ln 2)/(5) approx "0,1386" $.

#strong[6. feladat] Legyen $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom(((α)/(x^(α + 1)), "ha 1" < x), ("0," "különben")) $. Tudjuk, hogy 
$ P (1 <= ξ < 2) = (3)/(4) $. Határozzuk meg az $α$ paraméter értékét!

#strong[Megoldás:] Megoldandó az 
$ integral_(1)^(2) (α)/(x^(α + 1) d x) = (3)/(4) $
 egyenlet. \
A bal oldal: 
$ integral_(1)^(2) (α)/(x^(α + 1) d x) = integral_(1)^(2) α dot.c x^(- (α + 1)) d x = ([- x^(- α)])_(1)^(2) = - 2^(- α) - (- 1^(- α)) = 1 - (1)/(2^(α)) $
 \
Tehát azt kapjuk, hogy 
$ 1 - (1)/(2^(α)) = (3)/(4) $. Ebből 
$ (1)/(2^(α)) = (1)/(4) $,ebből következik, hogy $2^(α) = 4$, vagyis $α = 2$.

#strong[7. feladat] Az $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom(((sin x)/(2), "ha 0" <= x < π), ("0," "különben")) $.

a)

Ellenőrizzük le, hogy $f (x)$ valóban sűrűségfüggvény-e!

b)

Határozzuk meg a következő valószínűségeket: 
$ P (0 <= ξ < (π)/(4)) $, 
$ P (ξ < (π)/(2)) $, 
$ P (ξ > (π)/(3)) $
!

#strong[Megoldás:]

a)

Ha $0 <= x < π$, akkor $sin x >= 0$, tehát $f (x) >= 0$ teljesül.Másrészt 
$ integral_(0)^(π) (sin x)/(2) d x = ([(- cos x)/(2)])_(0)^(π) = (1)/(2) - (- (1)/(2)) = 1 $, tehát valóban sűrűségfüggvény.

b)

$ P (0 <= ξ < (π)/(4)) = integral_(0)^((π)/(4)) (sin x)/(2) d x = ([(- cos x)/(2)])_(0)^((π)/(4)) = - (sqrt(2))/(4) - (- (1)/(2)) approx "0,1464" $

$ P (ξ < (π)/(2)) = P (0 <= ξ < (π)/(2)) $, hiszen $ξ$ értéke a $[0; π]$ intervallumból származik. 
$ P (0 <= ξ < (π)/(2)) = integral_(0)^((π)/(2)) (sin x)/(2) d x = ([(- cos x)/(2)])_(0)^((π)/(2)) = 0 - (- (1)/(2)) = (1)/(2) $.
$ P (ξ > (π)/(3)) = P ((π)/(3) < ξ < π) $, a fentiek miatt.
$ P ((π)/(3) < ξ < π) = integral_((π)/(3))^(π) (sin x)/(2) d x = ([(- cos x)/(2)])_((π)/(3))^(π) = (1)/(2) - ((- (1)/(2))/(2)) = (3)/(4) $.

#strong[8. feladat] Az $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom(((1)/(2), "ha a" <= x < b), ("0," "különben")) $. \
Továbbá tudjuk, hogy $P (ξ < 3) = "0,2"$. Határozzuk meg "$a$" és "$b$" értékét!

#strong[Megoldás:] Nyilván $a < 3 < b$. Így 
$ P (ξ < 3) = P (a < ξ < 3) = integral_(a)^(3) (1)/(2) d x = ([(x)/(2)])_(a)^(3) = (3)/(2) - (a)/(2) = "0,2" $. Ebből $a = "2,6"$.

Másrészt tudjuk, hogy 
$ integral_(a)^(b) f (x) d x = 1 $, így 
$ integral_("2,6")^(b) (1)/(2) d x = 1 $
 egyenletből "$b$" értéke meghatározható. \

$ integral_("2,6")^(b) (1)/(2) d x = ([(x)/(2)])_("2,6")^(b) = (b)/(2) - ("2,6")/(2) = 1 $, így pedig $b = "4,6"$.

Másképp: konstans függvény adott intervallumon vett integrálja a függvény értéke szorozva az intervallum hosszával. Ebből az következik, hogy a példában az $[a; b]$ intervallum hossza 2, így "$a$" ismeretében már "$b$" kiszámítható.

== Ellenőrző kérdések

#strong[1. Az $ξ$ valószínűségi változó eloszlásfüggvénye a következő: 
$ F (x) = \{binom((1 - (1)/(x^(5)), "ha" x > 1), ("0," "különben")) $. \
Ekkor $ξ$ sűrűségfüggvénye:]

#emph[a)]
$ f (x) = \{binom((1 - (5)/(x^(6)), "ha" x > 1), ("0," "különben")) $

#emph[b)]
$ f (x) = (5)/(x^(6)) $

#emph[c)]
$ f (x) = \{binom(((5)/(x^(6)), "ha" x > 1), ("0," "különben")) $

#emph[d)]
$ f (x) = \{binom(((1)/(x^(6)), "ha" x > 1), ("0," "különben")) $

#emph[Helyes válasz: c)]

#strong[2. Az $ξ$ valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((a)/(x^(4)), "ha" x > 2), ("0," "különben")) $. \
Mennyi "$a$" paraméter értéke?]

#emph[a)]16

#emph[b)]24

#emph[c)]32

#emph[d)]8

#emph[Helyes válasz: b)]

#strong[3. Az alábbiak közül melyik nem lehet egy valószínűségi változó sűrűségfüggvénye?]

#emph[a)]
$ f (x) = \{binom((7 dot.c e^(- 7 x), "ha" x > 0), ("0," "különben")) $

#emph[b)]
$ f (x) = \{binom(((384)/(x^(7)), "ha" x > 2), ("0," "különben")) $

#emph[c)]
$ f (x) = \{binom(((1)/(5), "ha 3" < x <= 8), ("0," "különben")) $

#emph[d)]
$ f (x) = \{binom(((15)/(x^(3)), "ha" x > 5), ("0," "különben")) $

#emph[Helyes válasz: d)]

#strong[4. Az alábbiak közül melyik lehet egy valószínűségi változó sűrűségfüggvénye?]

#emph[a)]
$ f (x) = \{binom((cos x, "ha 0" < x <= π), ("0," "különben")) $

#emph[b)]
$ f (x) = \{binom((sin (x)/(2), "ha 0" < x <= 2 π), ("0," "különben")) $

#emph[c)]
$ f (x) = \{binom((sin x, "ha 0" < x <= (3 π)/(2)), ("0," "különben")) $

#emph[d)]
$ f (x) = \{binom((- cos x, "ha 0" < x <= (3 π)/(2)), ("0," "különben")) $

#emph[Helyes válasz: b)]

#strong[5. Az $ξ$ valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((2 x)/(15), "ha 1" < x <= 4), ("0," "különben")) $. \
Ekkor $P (ξ < 3) =?$]

#emph[a)]
$ (6)/(15) $

#emph[b)]
$ (8)/(15) $

#emph[c)]
$ (9)/(15) $

#emph[d)]
$ (1)/(3) $

#emph[Helyes válasz: b)]

#strong[6. Az $ξ$ valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((x^(2))/(18), "ha -3" < x <= 3), ("0," "különben")) $. \
Ekkor $P (- 1 < ξ < 1) =?$]

#emph[a)]
$ (1)/(18) $

#emph[b)]nem létezik

#emph[c)]
$ (1)/(54) $

#emph[d)]
$ (1)/(27) $

#emph[Helyes válasz: d)]

#strong[7. Az $ξ$ valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((1)/(8), "ha 1" < x <= 9), ("0," "különben")) $. \
Ekkor $P (ξ = 5) =?$]

#emph[a)]
$ (1)/(8) $

#emph[b)]0

#emph[c)]
$ (5)/(8) $

#emph[d)]
$ (1)/(2) $

#emph[Helyes válasz: b)]

#strong[8. Az $ξ$ valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((72)/(x^(3)), "ha" x > 6), ("0," "különben")) $. \
Ekkor $P (ξ > 8) =?$]

#emph[a)]
$ (9)/(16) $

#emph[b)]
$ (2)/(3) $

#emph[c)]
$ (7)/(16) $

#emph[d)]
$ (11)/(24) $

#emph[Helyes válasz: a)]

#strong[9. Lehet-e két valószínűségi változó sűrűségfüggvényeinek összege egy harmadik valószínűségi változó sűrűségfüggvénye?]

#emph[a)]igen ez mindig így van

#emph[b)]igen, ha a két valószínűségi változó megegyezik

#emph[c)]igen, ha a két valószínűségi változó különbözik

#emph[d)]nem, ez lehetetlen

#emph[Helyes válasz: d)]

#strong[10. Az alábbiak közül melyik igaz minden sűrűségfüggvényre]

#emph[a)] csak pozitív értékeket vesz fel

#emph[b)] a teljes számegyenesen vett integrálja 1

#emph[c)] monoton növekvő

#emph[d)] monoton csökkenő

#emph[Helyes válasz: b)]

A leckét befejeztem.
