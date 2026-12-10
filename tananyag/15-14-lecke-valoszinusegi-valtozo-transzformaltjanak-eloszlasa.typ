// Forrás: lesson14.html — 14. lecke: Valószínűségi változó transzformáltjának eloszlása
= 14. lecke: Valószínűségi változó transzformáltjának eloszlása

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.12. fejezet

== Elméleti összefoglaló

Legyenek a diszkrét $ξ$ valószínűségi változó lehetséges értékei $x_(1), "" x_(2), dots.c$ és ezek bekövetkezési valószínűségei $p_(1), "" p_(2), dots.c$. Az $η = h (ξ)$ valószínűségi változó lehetséges értékei ekkor az $y_(1) = h (x_(1)), "" y_(2) = h (x_(2)), dots.c$ számok (amelyek között megegyezők is lehetnek) és ezek bekövetkezési valószínűségei a

$ q_(k) = P (η = y_(k)) = sum_(h (x_(i)) = y_(k)) P (ξ = x_(i)) = sum_(h (x_(i)) = y_(k)) p_(i), "" (k = "1," "" "2," dots.c) $

értékek, ahol az összegzés mindazon $x_(i)$-re vonatkozik, amelyre $h (x_(i)) = y_(k)$ fennáll.

Ha az $η = h (ξ)$ valószínűségi változó a $ξ$-nek szigorúan monoton függvénye, akkor az $η$ valószínűségi változó $y_(k) = h (x_(k)) "" (k = "1," "" "2," dots.c)$ értékeihez tartozó valószínűség eloszlás megegyezik a $ξ$ valószínűségi változó eloszlásával.

Valószínűségi változó transzformációja: Legyen a $h$ egy szigorúan monoton, differenciálható függvény és a $ξ$ egy folytonos eloszlású valószínűségi változó, amelynek a sűrűségfüggvénye $f$. Ekkor az $η = h (ξ)$ valószínűségi változó sűrűségfüggvénye

$ g (y) = f (h^(- 1) (y)) dot.c | ((h^(- 1)))^(') (y) |, "" y in D_(h^(- 1)), $

ahol $h^(- 1)$ a $h$ inverz függvényét jelöli.

== Kidolgozott feladatok

#strong[1. feladat] Legyen a $ξ$ diszkrét eloszlású valószínűségi változó eloszlása a következő: \

$ ξ: \{mat(delim: #none, (- 1), (0), (1), (2), (4); ("0,1"), ("0,3"), ("0,2"), ("0,05"), ("0,35")) $
 \
Határozzuk meg $ξ^(2)$ eloszlását és várható értékét!

#strong[Megoldás:] Mivel $ξ$ értékei -1, 0, 1, 2, 4, ezért $ξ^(2)$ lehetséges értékei ezen értékek négyzetei: 1, 0, 1, 4, 16. Minden értékhez annak a $ξ$ értéknek a valószínűsége tartozik, amelyből az adott érték származik. Mivel az 1 -1-nek és 1-nek is a négyzete, ezért az 1-hez $ξ^(2)$ eloszlásában a -1-hez és az 1-hez tartozó valószínűségek összege tartozik. Így $ξ^(2)$ eloszlása: \

$ ξ^(2): \{mat(delim: #none, (0), (1), (4), (16); ("0,3"), ("0,3"), ("0,05"), ("0,35")) $
 \
$ξ^(2)$ várható érétke: \

$ M (ξ^(2)) = 0 dot.c "0,3" + 1 dot.c "0,3" + 4 dot.c "0,05" + 16 dot.c "0,35" = "6,1" $

Vegyük észre (és jegyezzük is meg), hogy $ξ^(2)$ várható értéke nem egyenlő $ξ$ várható értékének négyzetével, hiszen ekkor a szórásnégyzet ($D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ)$) nulla lenne.

#strong[2. feladat] Legyen a $ξ$ exponenciális eloszlású valószínűségi változó $M (ξ) = 100$ várható értékkel. Határozzuk meg $e^(ξ)$ sűrűségfüggvényét!

#strong[Megoldás:] A feladat szövege rengeteg információt rejt magában: exponenciális eloszlású valószínűségi változóról van szó, tehát sűrűségfüggvénye: 
$ f (x) = \{binom((λ dot.c e^(- λ dot.c x), "ha" x > 0), (0 "különben")) $, eloszlásfüggvénye: 
$ F (x) = \{binom((1 - e^(- λ dot.c x), "ha" x > 0), (0 "különben")) $
 és 
$ M (ξ) = (1)/(λ) $.

Mivel most $M (ξ) = 100$, ezért 
$ λ = (1)/(100) $, így a sűrűségfüggvény: 
$ f (x) = \{binom(((1)/(100) dot.c e^(- (x)/(100)), "ha" x > 0), (0 "különben")) $.

$e^(x)$ szigorúan monoton függvény, ezért alkalmazhatjuk a transzformált sűrűségfüggvényére vonatkozó formulát: \
$g (x) = f (h^(- 1) (x)) dot.c | ((h^(- 1)))^(') (x) |$

Esetünkben $e^(x)$, ezért $h (x) = e^(x)$ és 
$ ((h^(- 1)))^(') (x) = (1)/(x) $. Így a transzformált sűrűségfüggvénye: 
$ g (x) = λ dot.c e^(- λ dot.c ln x) dot.c (1)/(x) = λ dot.c ((e^(ln x)))^(- λ) dot.c (1)/(x) = λ dot.c x^(- λ) dot.c (1)/(x) = (λ)/(x^(λ + 1)) $
 \
Vagyis 
$ g (x) = \{binom(((λ)/(x^(λ + 1)), "ha" x > 0), (0 "különben")) $.

Kiindulhattunk volna abból is, hogy ha ismerjük $e^(ξ)$ eloszlásfüggvényét, akkor meg tudjuk határozni a sűrűségfüggvényét is. Az eloszlásfüggvényt pedig vissza lehet vezetni $ξ$ eloszlásfüggvényére (lásd a jegyzetben a tétel bizonyítását). Jelölje $G (x)$ $e^(ξ)$ eloszlásfüggvényét. Az eloszlásfüggvény definíciója szerint: $G (x) = P (e^(ξ) < x)$. Az egyenlőtlenségben vegyük mindkét oldal logaritmusát (ezt megtehetjük, hiszen mindkét oldal pozitív és a logaritmus szigorúan monoton függvény). \
$P (e^(ξ) < x) = P (ξ < ln x)$

Ekkor viszont már a $ξ$ valószínűségi változóról állítottunk valamit, tehát ez a valószínűség nem más, mint a $ξ$ eloszlásfüggvénye az $ln x$ helyen: \
$P (ξ < ln x) = F (ln x)$ \
Vagyis azt kaptuk, hogy ha $x > 0$ \
$G (x) = P (e^(ξ) < x) = P (ξ < ln x) = F (ln x)$ \

$ F (ln x) = 1 - e^(- λ dot.c ln x) = 1 - ((e^(ln x)))^(- λ) = 1 - x^(- λ) = 1 - (1)/(x^(λ)) $
 \
Így 
$ g (x) = G^(') (x) = ((1 - (1)/(x^(λ))))^(') = (λ)/(x^(λ + 1)) $
 \
$x <= 0$ esetén $g (x)$ nyilván 0, hiszen az exponenciális függvény nem lehet negatív.

#strong[3. feladat] Legyen a $ξ$ valószínűségi változó eloszlása a következő: 
$ F (x) = \{mat(delim: #none, ("0," "ha" x <= 1); ((x^(2) - 1)/(15), "ha" 1 < x <= 4); ("1," "ha" x > 4)) $. Határozzuk meg 
$ sqrt(ξ) $
 eloszlásfüggvényét, sűrűségfüggvényét és várható értékét!

#strong[Megoldás:] Jelölje 
$ sqrt(ξ) $
 eloszlásfüggvényét $G (x)$. Ekkor (hasonlóan az előző feladathoz) 
$ G (x) = P (sqrt(ξ) < x) = P (ξ < x^(2)) = F (x^(2)) $. Vagyis 
$ sqrt(ξ) $
 eloszlásfüggvényét megkaphatjuk úgy, hogy $ξ$ eloszlásfüggvényébe $x$ helyére $x^(2)$-et írunk. Már csak az eloszlásfüggvénybeli határokat kell tisztázni. Mivel $G (x) = F (x^(2))$, ezért $G (x)$ függvény $x <= 1$ esetén 0, $x > 2$ esetén pedig 1. Vagyis 
$ G (x) = \{mat(delim: #none, ("0," "ha" x <= 1); ((x^(4) - 1)/(15), "ha" 1 < x <= 2); ("1," "ha" x > 2)) $.

Tudjuk, hogy a sűrűségfüggvény az eloszlásfüggvény deriváltja ($g (x) = G^(') (x)$), így 
$ g (x) = \{binom(((4 x^(3))/(15), "ha" 1 < x <= 2), ("0," "különben")) $.

A várható érték pedig: \

$ M (sqrt(ξ)) = integral_(1)^(2) x dot.c (4 x^(3))/(15) d x = integral_(1)^(2) (4)/(15) dot.c x^(4) d x = ([(4)/(15) dot.c (x^(5))/(5)])_(1)^(2) = (4)/(75) dot.c (32 - 1) = (124)/(75) approx "1,653" $

#strong[4. feladat] Legyen a $ξ$ valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((192)/(x^(4)), "ha" x > 4), ("0," "különben")) $. Határozzuk meg $ξ^(2)$ várható értékét!

#strong[Megoldás:] Az egyik lehetséges megoldás: meghatározzuk $ξ^(2)$ sűrűségfüggvényét, majd ezzel $ξ^(2)$ várható értékét.

$ξ$ lehetséges értékeinek halmaza: $[4; infinity)$, így $ξ^(2)$ lehetséges értékei: $[16; infinity)$. A $[4; infinity)$ intervallumon a négyzetre emelés szigorúan monoton függvény, tehát alkalmazhatjuk a transzformált valószínűségi változó sűrűségfüggvényére vonatkozó formulát.

$ f (x) = (192)/(x^(4)) $, a transzformációs függvény: $h (x) = x^(2)$, ebből 
$ h^(- 1) (x) = sqrt(x) $. \

$ ((h^(- 1) (x)))^(') = (1)/(2 sqrt(x)) $
 \
Vagyis $ξ^(2)$ sűrűségfüggvénye: \

$ g (x) = f (h^(- 1) (x)) dot.c | ((h^(- 1)))^(') (x) | = (192)/(((sqrt(x)))^(4)) dot.c (1)/(2 sqrt(x)) = (192)/(x^(2)) dot.c (1)/(2 sqrt(x)) = (86)/(x^(2) dot.c sqrt(x)) $, ha $x > 16$.

Részletesebben: 
$ g (x) = \{binom(((86)/(x^(2) dot.c sqrt(x)), "ha" x > 16), ("0," "különben")) $.

Ezzel a várható érték: \

$ M (ξ^(2)) = integral_(16)^(infinity) x dot.c g (x) d x = integral_(16)^(infinity) x dot.c (86)/(x^(2) dot.c sqrt(x)) d x = integral_(16)^(infinity) (86)/(x dot.c sqrt(x)) d x = integral_(16)^(infinity) 86 dot.c x^(- (3)/(2)) d x = $

$ ([86 dot.c (x^(- (1)/(2)))/(- (1)/(2))])_(16)^(infinity) = ([(- 192)/(sqrt(x))])_(16)^(infinity) = 0 - (- 48) = 48 $.

Egy másik lehetséges út: \
Használjuk fel, hogy ha az $f (x)$ sűrűségfüggvénnyel rendelkező $ξ$ valószínűségi változót a $h (x)$ függvénnyel transzformáljuk, akkor a transzformált $h (ξ)$ valószínűségi változó várható értékére (71. oldal) \

$ M (h (ξ)) = integral_(- infinity)^(infinity) h (x) dot.c f (x) d x $
 \
Vagyis 
$ M (ξ^(2)) = integral_(4)^(infinity) x^(2) dot.c (192)/(x^(4)) d x = integral_(4)^(infinity) (192)/(x^(2)) d x = ([192 dot.c (x^(- 1))/(- 1)])_(4)^(infinity) = ([(- 192)/(x)])_(4)^(infinity) = 0 - (- 48) = 48 $.

#strong[5. feladat] Egy kocka élhossza egyenletes eloszlású valószínűségi változó az $[1; 3]$ intervallumon. Határozzuk meg a térfogatának várható érétkét!

#strong[Megoldás:] Jelölje $ξ$ a kocka élhosszát. Ekkor a térfogata $ξ^(3)$. Mivel $ξ$ egyenletes eloszlású az $[1; 3]$ intervallumon, ezért sűrűségfüggvénye: 
$ f (x) = \{binom(((1)/(2), "ha 1" < x <= 3), ("0," "különben")) $

A várható érték pedig 
$ M (ξ) = (1 + 3)/(2) = 2 $.

A térfogat várható értékének meghatározásához az előző feladat második megoldásában alkalmazott módszert választjuk: \

$ M (ξ^(3)) = integral_(- infinity)^(infinity) x^(3) dot.c f (x) d x = integral_(1)^(3) x^(3) dot.c (1)/(2) d x = ([(1)/(2) dot.c (x^(4))/(4)])_(1)^(3) = (1)/(8) dot.c (81 - 1) = 10 $
 \
Figyeljük meg, hogy $((M (ξ)))^(3) = 8!= M (ξ^(3)) = 10$

#strong[6. feladat] Milyen eloszlás szerint változtassuk egy kocka élhosszát ahhoz, hogy térfogata egyenletes eloszlású legyen az $[1; 27]$ intervallumon?

#strong[Megoldás:] A feladat tulajdonképpen az, hogy határozzuk meg a feltételnek megfelelő élhossz eloszlásfüggvényét. A térfogat egyenletes eloszlású az $[1; 27]$ intervallumon, így eloszlásfüggvénye: 
$ F (x) = \{mat(delim: #none, ("0," "ha x" <= 1); ((x - 1)/(26), "ha" 1 < x <= 27); ("1," "ha" x > 27)) $.

Ha a kocka térfogatát $ξ$-vel jelöljük, akkor kérdés 
$ root(3, ξ) $
 eloszlásfüggvénye. Jelöljük ezt $G (x)$-szel. Ebben a már ismert eljárás szerint: \

$ G (x) = P (root(3, ξ) < x) = P (ξ < x^(3)) = F (x^(3)) $. \
$G (x) = F (x^(3))$, így $G (x)$ $x <= 1$ esetén 0, $x > 3$ esetén pedig 1. \
Így 
$ G (x) = \{mat(delim: #none, ("0," "ha x" <= 1); ((x^(3) - 1)/(26), "ha" 1 < x <= 3); ("1," "ha" x > 3)) $.

#strong[7. feladat] Legyen $ξ$ standard normális eloszlású valószínűségi változó, ezért sűrűségfüggvénye: 
$ ϕ (x) = (1)/(sqrt(2 π)) dot.c e^(- (x^(2))/(2)) $, eloszlásfüggvénye pedig: 
$ Φ (x) = (1)/(sqrt(2 π)) dot.c integral_(- infinity)^(x) e^(- (t^(2))/(2)) d t $. Mi lesz $| ξ |$ eloszlásfüggvénye és sűrűségfüggvénye?

#strong[Megoldás:] Jelölje $G (x)$ $| ξ |$ eloszlásfüggvényét. Ekkor $G (x) = P (| ξ | < x) = P (- x < ξ < x)$ (ez a valószínűség nyilván 0, ha $x < 0$).

Itt már a $ξ$ valószínűségi változóról van szó, tehát alkalmazhatjuk $ξ$ eloszlásfüggvényét: $P (- x < ξ < x) = Φ (x) - Φ (- x)$, ami az ismert összefüggéssel: \
$Φ (x) - Φ (- x) = Φ (x) - (1 - Φ (x)) = 2 dot.c Φ (x) - 1$

Vagyis 
$ G (x) = \{binom((2 dot.c Φ (x) - "1," "ha x" > "0"), ("0," "különben")) $.

Ebből $| ξ |$ sűrűségfüggvénye (mivel $Φ^(') (x) = ϕ (x)$): 
$ g (x) = G^(') (x) = \{binom((2 dot.c ϕ (x), "ha x" > "0"), ("0," "különben")) = \{binom((sqrt((2)/(π)) dot.c e^(- (x^(2))/(2)), "ha" x > 0), ("0," "különben")) $.

#strong[8. feladat] Legyen $ξ$ exponenciális eloszlású valószínűségi változó, $M (ξ) = 200$ várható értékkel. Határozzuk meg $| ξ |$ eloszlásfüggvényét, sűrűségfüggvényét és várható érékét!

#strong[Megoldás:] Beugratós kérdés: Mivel $ξ$ exponenciális eloszlású, ezért csak pozitív értékei lehetnek, így $| ξ | = ξ$.

A rend kedvéért: \
az eloszlásfüggvény: 
$ F (x) = \{binom((1 - e^(- (x)/(200)), "ha x" > "0"), ("0," "különben")) $, \
a sűrűségfüggvény: 
$ f (x) = \{binom(((1)/(200) dot.c e^(- (x)/(200)), "ha x" > "0"), ("0," "különben")) $, \
a várható érték pedig $M (ξ) = 200$.

== Ellenőrző kérdések

#strong[1. A $ξ$ valószínűségi változó eloszlása: 
$ ξ: \{mat(delim: #none, (- 2), (0), (1), (2); (), (), (), (); ((1)/(4)), ((1)/(2)), ((1)/(6)), ((1)/(12))) $. Ekkor $η = ξ^(2) + 2$ eloszlása:]

#emph[a)]
$ η: \{mat(delim: #none, (0), (1), (4); (), (), (); ((1)/(2)), ((1)/(6)), ((1)/(3))) $

#emph[b)]
$ η: \{mat(delim: #none, (2), (3), (6); (), (), (); ((1)/(2)), ((1)/(6)), ((1)/(3))) $

#emph[c)]
$ η: \{mat(delim: #none, (2), (3), (6); (), (), (); ((1)/(2)), ((1)/(6)), ((1)/(4))) $

#emph[d)]
$ η: \{mat(delim: #none, (0), (1), (2); (), (), (); ((1)/(2)), ((1)/(6)), ((1)/(3))) $

#emph[Helyes válasz: b)]

#strong[2. Legyen a $ξ$ valószínűségi változó eloszlásfüggvénye a következő: \

$ F_(ξ) (x) = \{mat(delim: #none, ("0," "ha" x <= 4); ((x - 4)/(5), "ha 4" < x <= 9); ("1," "ha" x > 9)) $. Határozzuk meg $ξ^(2)$ eloszlásfüggvényét!]

#emph[a)]
$ F_(ξ^(2)) (x) = \{mat(delim: #none, ("0," "ha" x <= 16); ((sqrt(x) - 4)/(5), "ha 16" < x <= 81); ("1," "ha" x > 81)) $

#emph[b)]
$ F_(ξ^(2)) (x) = \{mat(delim: #none, ("0," "ha" x <= 4); ((x^(2) - 4)/(5), "ha 4" < x <= 9); ("1," "ha" x > 9)) $

#emph[c)]
$ F_(ξ^(2)) (x) = \{mat(delim: #none, ("0," "ha" x <= 2); ((x^(2) - 4)/(5), "ha 2" < x <= 3); ("1," "ha" x > 3)) $

#emph[d)]
$ F_(ξ^(2)) (x) = \{mat(delim: #none, ("0," "ha" x <= 16); ((x^(2) - 4)/(5), "ha 16" < x <= 81); ("1," "ha" x > 81)) $

#emph[Helyes válasz: a)]

#strong[3. Legyen a $ξ$ valószínűségi változó eloszlásfüggvénye a következő: 
$ F_(ξ) (x) = \{binom((1 - (81)/(x^(2)), "ha 9" < x), (0 "különben")) $. Határozzuk meg 
$ sqrt(ξ) $
 eloszlásfüggvényét!]

#emph[a)]
$ F_(sqrt(ξ)) (x) = \{binom((1 - (81)/(x), "ha 81" < x), (0 "különben")) $

#emph[b)]
$ F_(sqrt(ξ)) (x) = \{binom((1 - (81)/(x^(4)), "ha 9" < x), (0 "különben")) $

#emph[c)]
$ F_(sqrt(ξ)) (x) = \{binom((1 - (81)/(x^(4)), "ha 3" < x), (0 "különben")) $

#emph[d)]
$ F_(sqrt(ξ)) (x) = \{binom((1 - (81)/(sqrt(x)), "ha 81" < x), (0 "különben")) $

#emph[Helyes válasz: c)]

#strong[4. Legyen a $ξ$ valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((162)/(x^(3)), "ha" x > 9), ("0," "különben")) $. \
Határozzuk meg 
$ sqrt(ξ) $
 várható értékét!]

#emph[a)]
$ sqrt(18) $

#emph[b)]18

#emph[c)]6

#emph[d)]4

#emph[Helyes válasz: d)]

#strong[5. Egy gömb sugara egyenletes eloszlású valószínűségi változó az $[1; 3]$ intervallumon. Határozzuk meg a gömb térfogatának várható értékét  \
(
$ V_("gömb") = (4 π R^(3))/(3) $
)!]

#emph[a)]
$ (80)/(3) π $

#emph[b)]
$ (40)/(3) π $

#emph[c)]
$ (32)/(3) π $

#emph[d)]
$ (64)/(3) π $

#emph[Helyes válasz: b)]

#strong[6. A $ξ$ valószínűségi változó eloszlásfüggvénye: 
$ F_(ξ) (x) = \{binom((1 - (512)/(x^(3)), "ha 8" < x), (0 "különben")) $. \
Határozzuk meg $ξ^(3)$ sűrűségfüggvényét!]

#emph[a)]
$ f_(ξ^(3)) (x) = \{binom(((512)/(x), "ha 512" < x), (0 "különben")) $

#emph[b)]
$ f_(ξ^(3)) (x) = \{binom(((512)/(x^(2)), "ha 512" < x), (0 "különben")) $

#emph[c)]
$ f_(ξ^(3)) (x) = \{binom(((512)/(x^(3)), "ha 8" < x), (0 "különben")) $

#emph[d)]
$ f_(ξ^(3)) (x) = \{binom(((512)/(x^(2)), "ha 64" < x), (0 "különben")) $

#emph[Helyes válasz: b)]

#strong[7. A $ξ$ valószínűségi változó eloszlásfüggvénye: 
$ F_(ξ) (x) = \{mat(delim: #none, ("0," "ha" x <= - 2); ((x + 2)/(4), "ha -2" < x <= 2); ("1," "ha" x > 2)) $. \
Határozzuk meg $| ξ |$ eloszlásfüggvényét!]

#emph[a)]
$ F_(| ξ |) (x) = \{mat(delim: #none, ("0," "ha" x <= 0); ((x + 2)/(4), "ha 0" < x <= 2); ("1," "ha" x > 2)) $

#emph[b)]
$ F_(| ξ |) (x) = \{mat(delim: #none, ("0," "ha" x <= 0); ((| x | + 2)/(4), "ha 0" < x <= 2); ("1," "ha" x > 2)) $

#emph[c)]
$ F_(| ξ |) (x) = \{mat(delim: #none, ("0," "ha" x <= 0); ((x + 2)/(2), "ha 0" < x <= 2); ("1," "ha" x > 2)) $

#emph[d)]
$ F_(| ξ |) (x) = \{mat(delim: #none, ("0," "ha" x <= 0); ((x)/(2), "ha 0" < x <= 2); ("1," "ha" x > 2)) $

#emph[Helyes válasz: d)]

#strong[8. A fenti $| ξ |$ sűrűségfüggvénye:]

#emph[a)]
$ f_(| ξ |) (x) = \{binom(((1)/(2), "ha 0" < x <= 2), ("0," "különben")) $

#emph[b)]
$ f_(| ξ |) (x) = \{binom(((1)/(4), "ha 0" < x <= 2), ("0," "különben")) $

#emph[c)]
$ f_(| ξ |) (x) = \{binom(((x)/(2), "ha 0" < x <= 2), ("0," "különben")) $

#emph[d)]
$ f_(| ξ |) (x) = \{binom(((x)/(4), "ha 0" < x <= 2), ("0," "különben")) $

#emph[Helyes válasz: a)]

A leckét befejeztem.
