// Forrás: lesson16.html — 16. lecke: Két valószínűségi változó együttes eloszlása és korrelációs együtthatója
= 16. lecke: Két valószínűségi változó együttes eloszlása és korrelációs együtthatója

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.14., 2.16. és 2.20. fejezet

== Elméleti összefoglaló

A $ξ_(1), "" ξ_(2), dots.c, "" ξ_(n)$ együtt megfigyelt valószínűségi változók összességét $n$-#strong[dimenziós] #strong[valószínűségi] #strong[vektorváltozó]nak nevezzük, és a $(ξ_(1), "" ξ_(2), "" dots.c, "" ξ_(n))$ szimbólummal jelöljük.

Egy $(ξ_(1), "" ξ_(2), "" dots.c, "" ξ_(n))$ valószínűségi vektorváltozót #strong[diszkrét]nek (#strong[folytonos]nak) nevezünk, ha valamennyi komponense diszkrét (folytonos).

Egy $(ξ_(1), "" ξ_(2), "" dots.c, "" ξ_(n))$ valószínűségi vektorváltozó #strong[eloszlásfüggvény]ének nevezzük azt a függvényt, amely minden $(x_(1), "" x_(2), "" dots.c, "" x_(n))$ valós szám-$n$-eshez a 
$ \{"" ξ_(1) < x_(1) \} "", \{"" ξ_(2) < x_(2) \}, dots.c, \{"" ξ_(n) < x_(n) \} $
 események együttes bekövetkezésének valószínűségét rendeli, azaz 
$ F (x_(1), "" x_(2), "" dots.c, "" x_(n)) = P (ξ_(1) < x_(1) "", "" "" ξ_(2) < x_(2), "" dots.c, "" "" ξ_(n) < x_(n)) $, ahol $(x_(1), "" x_(2), "" dots.c, "" x_(n)) in I R^(n).$

Egy $(ξ_(1), "" ξ_(2), "" dots.c, "" ξ_(n))$ valószínűségi vektorváltozó $ξ_(i)$ $"" (i = "1," "" "2," "" dots.c, "" n)$ komponensének az eloszlását a $ξ_(i)$-hez tartozó #strong[peremeloszlás]nak nevezzük és az eloszlásfüggvényét $F_(i)$-vel jelöljük.

Egy folytonos $(ξ_(1), "" ξ_(2), "" dots.c, "" ξ_(n))$ valószínűségi vektorváltozót #strong[folytonos eloszlású]nak mondunk, ha az eloszlásfüggvénye integrálfüggvény, azaz van olyan $f$ függvény, amelyre 
$ integral_(- infinity)^(x_(1)) integral_(- infinity)^(x_(2)) dots.c integral_(- infinity)^(x_(n)) f (t_(1), t_(2), dots.c, "" t_(n)) "" "" d t_(n) "" "" dots.c d t_(2) "" d t_(1) = F (x_(1), "" x_(2), "" dots.c, "" x_(n)) $, ahol $(x_(1), "" x_(2), "" dots.c, "" x_(n)) in I R^(n).$

Ezt az $f$ függvényt a valószínűségi vektorváltozó #strong[sűrűségfüggvény]ének nevezzük.

Egy folytonos eloszlású $(ξ_(1), "" ξ_(2), "" dots.c, "" ξ_(n))$ valószínűségi vektorváltozó $ξ_(i) ""$ komponensének sűrűségfüggvényét a $ξ_(i)$-hez tartozó #strong[peremsűrűségfüggvénynek] nevezzük és $f_(i)$-vel jelöljük $"" (i = "1," "" "2," "" dots.c, "" n)$.

Az eloszlás- és sűrűségfüggvény tulajdonságaira vonatkozó tételeket a kétdimenziós esetre fogalmazzuk meg, de azok természetes módon általánosíthatók az $n$-dimenziós esetre.

Tetszőleges kétdimenziós $("" ξ, "" "" η)$ valószínűségi vektorváltozó $F$ eloszlásfüggvénye az alábbi tulajdonságokkal rendelkezik:

1.

$0 <= F (x, y "") <= 1$

2.

$F (x_(1), "" b) <= F (x_(2), "" b),$ valahányszor $x_(1) < x_(2),$ és $F (a, "" y_(1)) <= F (a, "" y_(2)),$ valahányszor $y_(1) < y_(2)$. (Mindegyik változójában monoton növekedő.)

3.

$ lim_(x arrow.r - infinity) F (x, "" b) = lim_(y arrow.r - infinity) F (a, y "") = lim_(x arrow.r - infinity) lim_(y arrow.r - infinity) F (x, "" y) = "0." $
 (Értéke $0$-hoz tart, ha bármelyik változója $- infinity$-hez tart.)

4.

$ lim_(x arrow.r + infinity) lim_(y arrow.r + infinity) F (x, "" y) = "1." $
 (Értéke $1$-hez tart, ha mindegyik változója $+ infinity$-hez tart.)

5.

$ lim_(y arrow.r + infinity) F (a, "" y) = F_(1) (a) $
 és 
$ lim_(x arrow.r + infinity) F (x, b "") = F_(2) (b) $. (Ha az egyik változóját rögzítjük és a többi $+ infinity$-hez tart, akkor az értéke a rögzített változó által meghatározott perem-eloszlásfüggvény értékéhez tart.)

6.

$ P ("" a_(1) <= ξ <= a_(2), "" b_(1) <= η <= b_(2)) = F (a_(2), "" b_(2)) + F (a_(1), "" b_(1)) - F (a_(1), b_(2)) - F (a_(2), b_(1)). $

Tetszőleges folytonos eloszlású kétdimenziós $(ξ, "" η)$ valószínűségi vektorváltozó $f$ sűrűségfüggvénye az alábbi tulajdonságokkal rendelkezik:

1.

$f (x, "" y) >= "0," "" "" (x, "" y) in I R^(2).$ (Csak nem negatív értékeket vesz fel.)

2.

$partial_(x) partial_(y) F = partial_(y) partial_(x) F = f,$ ahol $partial_(x) partial_(y) F$ és $partial_(y) partial_(x) F$ az $F$ eloszlásfüggvény másodrendű vegyes parciális deriváltjait jelölik. (Az eloszlásfüggvényt minden változója szerint egyszer parciálisan differenciálva a sűrűségfüggvényt kapjuk.)

3.

$ integral_(- infinity)^(+ infinity) (integral_(- infinity)^(+ infinity) f (x, "" y) "" d y) "" "" d x = "1." $
 (Integráljának értéke $1$, ha mindegyik változójában $- infinity$-től $+ infinity$-ig integrálunk.)

4.

$ integral_(- infinity)^(+ infinity) f (a, "" t) "" "" d t = f_(1) (a) $
 illetve 
$ integral_(- infinity)^(+ infinity) f (s, "" b) "" d s = f_(2) (b) $. (Ha az egyik változóját rögzítjük és a többiben $- infinity$-től $+ infinity$-ig integrálunk, akkor az értéke a rögzített változó által meghatározott perem-sűrűségfüggvény értékével egyenlő.)

5.

$ P ("" a_(1) <= ξ <= a_(2), "" b_(1) <= η <= b_(2)) = integral_(a_(1))^(a_(2)) (integral_(b_(1))^(b_(2)) f (s, "" t) d t) "" d s. $

Tetszőleges diszkrét kétdimenziós $(ξ, "" η)$ valószínűségi vektorváltozó valószínűség eloszlásából a peremeloszlásait a 
$ p_(i) = P ("" ξ = x_(i)) = sum_(k) p_(i, "" k) $, és a 
$ q_(k) = P ("" η = y_(k)) = sum_(i) p_(i, k) $
 formulákkal állíthatjuk elő, ahol $p_(i, k) = P (ξ = x_(i), "" η = y_(k))$.

A $(ξ_(1), "" ξ_(2), dots.c, "" ξ_(n))$ valószínűségi vektorváltozók $h: I R^(n) arrow.r I R$ függvényének várható értéke a diszkrét esetben a 
$ M ("" h (ξ_(1), "" ξ_(2), dots.c, "" ξ_(n))) = sum_(i_(1)) sum_(i_(2)) dots.c sum_(i_(n)) h (x_(i_(1)), "" x_(i_(2)), dots.c, "" x_(i_(n))) dot.c p_(i_(1), i_(2), dots.c, i_(n)) $, a folytonos esetben pedig a 
$ M ("" h (ξ_(1), "" ξ_(2), dots.c, "" ξ_(n))) = integral_(- infinity)^(+ infinity) integral_(- infinity)^(+ infinity) dots.c integral_(- infinity)^(+ infinity) h (x_(1), "" x_(2), dots.c, "" x_(n)) dot.c f (x_(1), "" x_(2), dots.c, "" x_(n)) "" d x_(n) dots.c d x_(2) "" d x_(1) $
 formulával határozható meg, amennyiben a várható érték létezik.

Ha a $ξ_(1), "" ξ_(2), dots.c, "" ξ_(n)$ valószínűségi változók várható értéke létezik, akkor létezik az összegük várható értéke is és 
$ M ("" ξ_(1) + ξ_(2) + dots.c + ξ_(n)) = M (ξ_(1)) + M (ξ_(2)) + dots.c + M (ξ_(n)) $.

Ha a $ξ_(1), "" ξ_(2), dots.c, "" ξ_(n)$ független valószínűségi változók várható értéke létezik, akkor létezik a szorzatuk várható értéke is és 
$ M ("" ξ_(1) dot.c ξ_(2) dot.c dots.c dot.c ξ_(n)) = M (ξ_(1)) dot.c M (ξ_(2)) dot.c dots.c dot.c M (ξ_(n)). $

Ha a $ξ_(1), "" ξ_(2), dots.c, "" ξ_(n)$ független valószínűségi változók szórása létezik, akkor létezik az összegük szórása is és 
$ D ("" ξ_(1) + ξ_(2) + dots.c + ξ_(n)) = sqrt(D^(2) (ξ_(1)) + D^(2) (ξ_(2)) + dots.c + D^(2) (ξ_(n)) "") "". $

Ha a $ξ_(1), "" ξ_(2), dots.c, "" ξ_(n)$ független valószínűségi változók szórása megegyezik, akkor 
$ D ("" ξ_(1) + ξ_(2) + dots.c + ξ_(n)) = sqrt(n) dot.c σ, $
 ahol $σ$ a valószínűségi változók közös szórását jelöli.

A $ξ$ és $η$ valószínűségi változók #strong[korrelációs] #strong[együttható]ján az 
$ R ("" ξ, "" η) = ("cov" ("" ξ, "" η))/(D (ξ) dot.c D (η)) = (M ("" ξ dot.c η) - M (ξ) dot.c M (η))/(D (ξ) dot.c D (η)) $
hányadost értjük, ha az itt szereplő várható értékek és szórások léteznek.

Ha a $ξ$ és $η$ valószínűségi változók korrelációs együtthatója létezik, akkor

1.

A korrelációs együttható értéke mindig -1 és 1 közé esik, azaz $- 1 <= R ("" ξ, "" η) <= "1."$

2.

Ha a $ξ$ és $η$ függetlenek, akkor a korrelációs együttható értéke 0, azaz $R ("" ξ, "" η) = "0."$

3.

A korrelációs együttható abszolút értéke akkor és csak akkor 1, ha a két valószínűségi változó között lineáris kapcsolat áll fenn, azaz, $η = a dot.c ξ + b$, ahol $a!= "0."$

Ez esetben $R ("" ξ, "" η) = 1$, ha $a > 0$, és $R ("" ξ, "" η) = - 1$, ha $a < 0$.

== Kidolgozott feladatok

#strong[1. feladat] A $ξ$ valószínűségi változó eloszlásfüggvénye legyen 
$ F (x) = \{binom((1 - (16)/(x^(4)), "ha" x > 2), (0 "különben")) $, \
az $η$ valószínűségi változó eloszlásfüggvénye pedig legyen 
$ G (x) = \{binom((1 - (27)/(x^(3)), "ha" x > 3), (0 "különben")) $.

Határozzuk meg $ξ + η$ várható értékét!

#strong[Megoldás:] Tudjuk, hogy $M (ξ + η) = M (ξ) + M (η)$, így csak a két valószínűségi változó várható értékét kell meghatározni. Ehhez kellenek a sűrűségfüggvények: \

$ f (x) = F ' (x) = \{binom(((64)/(x^(5)), "ha" x > 2), (0 "különben")) $
 és 
$ g (x) = G ' (x) = \{binom(((81)/(x^(4)), "ha" x > 3), (0 "különben")) $.

A várható értékek: \

$ M (ξ) = integral_(- infinity)^(infinity) x dot.c f (x) d x = integral_(2)^(infinity) x dot.c (64)/(x^(5)) d x = integral_(2)^(infinity) (64)/(x^(4)) d x = ([64 dot.c (- 1)/(3 dot.c x^(3))])_(2)^(infinity) = 0 - (- (8)/(3)) = (8)/(3) $
 \

$ M (η) = integral_(- infinity)^(infinity) x dot.c g (x) d x = integral_(3)^(infinity) x dot.c (81)/(x^(4)) d x = integral_(3)^(infinity) (81)/(x^(3)) d x = ([81 dot.c (- 1)/(2 dot.c x^(2))])_(3)^(infinity) = 0 - (- (9)/(2)) = (9)/(2) $

Tehát az összeg várható értéke: 
$ M (ξ + η) = M (ξ) + M (η) = (8)/(3) + (9)/(2) = (43)/(6) approx "7,167" $

#strong[2. feladat] Dobókockával dobunk, majd a dobott számot két szempont alapján osztályozzuk: $ξ$ értéke legyen 1, ha a dobott szám páros és -1, ha páratlan; $η$ értéke legyen 2, ha a dobott szám 4-nél nagyobb, és 0, ha nem. \
Írjuk fel $ξ$ és $η$ együttes eloszlását! Határozzuk meg a peremeloszlásokat!

#strong[Megoldás:] \
$ξ$ lehetséges értékei: 1; -1 \
$η$ lehetséges értékei: 0;2 \
A $(ξ; η)$ számpár lehetséges érétkei: $(1; 0)$, $(1; 2)$, $(- 1; 0)$, $(- 1; 2)$ \
Az egyes számpárokhoz tartozó esetek: \
$(1; 0)$: a dobott szám 2 vagy 4, ennek valószínűsége 
$ (2)/(6) $
 \
$(1; 2)$: a dobott szám 6, ennek valószínűsége 
$ (1)/(6) $
 \
$(- 1; 0)$: a dobott szám 1 vagy 3, ennek valószínűsége 
$ (2)/(6) $
 \
$(- 1; 2)$: a dobott szám 5, ennek valószínűsége 
$ (1)/(6) $
 \
$ξ$ és $η$ együttes eloszlása táblázatba foglalva:

#{
set text(size: 8pt)
table(
  columns: 3,
  inset: 3.5pt,
  stroke: 0.4pt,
  [$η$#strong[\\]$ξ$],
  [1],
  [-1],
  [0],
  [$ (2)/(6) $],
  [$ (2)/(6) $],
  [2],
  [$ (1)/(6) $],
  [$ (1)/(6) $],
)
}

A $ξ$-hez tartozó peremeloszlást az egy oszlopban levő valószínűségek összegeként kapjuk: \

$ ξ: \{mat(delim: #none, (binom((1), ())), (binom((- 1), ())); ((3)/(6)), ((3)/(6))) $

Az $η$-hoz tartozó peremeloszlást az egy sorban levő valószínűségek összegeként kapjuk: \

$ η: \{mat(delim: #none, (binom((0), ())), (binom((2), ())); ((4)/(6)), ((2)/(6))) $

Táblázatos formában:

#{
set text(size: 8pt)
table(
  columns: 4,
  inset: 3.5pt,
  stroke: 0.4pt,
  [$η$#emph[#strong[\\]]$ξ$],
  [1],
  [-1],
  [$η$],
  [0],
  [$ (2)/(6) $],
  [$ (2)/(6) $],
  [$ (4)/(6) $],
  [2],
  [$ (1)/(6) $],
  [$ (1)/(6) $],
  [$ (2)/(6) $],
  [$ξ$],
  [$ (3)/(6) $],
  [$ (3)/(6) $],
  [1],
)
}

#strong[3. feladat] Legyen $ξ$ és $η$ együttes eloszlása a következő:

#{
set text(size: 8pt)
table(
  columns: 4,
  inset: 3.5pt,
  stroke: 0.4pt,
  [$η$#strong[\\]$ξ$],
  [-1],
  [0],
  [1],
  [0],
  [$ (1)/(12) $],
  [$ (1)/(8) $],
  [$ (1)/(24) $],
  [1],
  [$ (1)/(4) $],
  [$ (3)/(8) $],
  [$ (1)/(8) $],
)
}

a)

Határozzuk meg a peremeloszlásokat!

b)

Független-e $ξ$ és $η$?

c)

Határozzuk meg a korrelációs együtthatót!

d)

$M (ξ + η) =?$

e)

$M (ξ dot.c η) =?$

f)

$D (ξ + η) =?$

#strong[Megoldás:]

a)

A peremeloszlásokat most is az egy sorban, illetve egy oszlopban álló valószínűség értékek összegeként kapjuk meg:
$ ξ: \{mat(delim: #none, (- 1), (0), (1); (), (), (); ((1)/(3)), ((1)/(2)), ((1)/(6))) $
 és 
$ η: \{mat(delim: #none, (0), (1); (), (); ((1)/(4)), ((3)/(4))) $

b)

A két valószínűségi változó akkor független, ha a peremvalószínűségek szorzataként előállnak az együttes bekövetkezés valószínűségei:
$ (1)/(3) dot.c (1)/(4) = (1)/(12) $

$ (1)/(2) dot.c (1)/(4) = (1)/(8) $

$ (1)/(6) dot.c (1)/(4) = (1)/(24) $

$ (1)/(3) dot.c (3)/(4) = (1)/(4) $

$ (1)/(2) dot.c (3)/(4) = (3)/(8) $

$ (1)/(6) dot.c (3)/(4) = (1)/(8) $
Mivel minden esetben teljesül az egyenlőség, ezért a két valószínűségi változó független.

c)

Az előző pontban azt kaptuk, hogy $ξ$ és $η$ függetlenek, ezért $R (ξ, η) = 0$.Figyelem! Ez fordítva nem igaz: ha $R (ξ, η) = 0$, akkor még nem biztos, hogy $ξ$ és $η$ függetlenek!

d)

Valószínűségi változók összegének várható értéke a várható értékek összege, azaz: $M (ξ + η) = M (ξ) + M (η)$.
$ M (ξ) = - 1 dot.c (1)/(3) + 0 dot.c (1)/(2) + 1 dot.c (1)/(6) = - (1)/(6) $

$ M (η) = 0 dot.c (1)/(4) + 1 dot.c (3)/(4) = (3)/(4) $
Tehát 
$ M (ξ + η) = - (1)/(6) + (3)/(4) = (7)/(12) $

e)

Tudjuk, hogy független valószínűségi változók esetén a szorzat várható érétke a várható értékek szorzata. Mivel $ξ$ és $η$ függetlenek, ezért 
$ M (ξ dot.c η) = - (1)/(6) dot.c (3)/(4) = - (1)/(8) $

f)

Tudjuk, hogy független valószínűségi változók esetén 
$ D (ξ + η) = sqrt(D^(2) (ξ) + D^(2) (η)) $. Tehát szükségünk van mindkét valószínűségi változó szórásnégyzetére. A szórásnégyzet kiszámításához kell a várható érték négyzete és a négyzet várható értéke:
$ M (ξ) = - (1)/(6) $

$ M^(2) (ξ) = (1)/(36) $

$ M (η) = (3)/(4) $

$ M^(2) (η) = (9)/(16) $
$ξ^(2)$ eloszlása:
$ ξ^(2): \{mat(delim: #none, (0), (1); (), (); ((1)/(2)), ((1)/(2))) $
 Ebből 
$ M (ξ^(2)) = (1)/(2) $
$η^(2)$ eloszlása:
$ η^(2): \{mat(delim: #none, (0), (1); (), (); ((1)/(4)), ((3)/(4))) $
 Ebből 
$ M (η^(2)) = (3)/(4) $
A szórásnégyzetek:
$ D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ) = (1)/(2) - (1)/(36) = (17)/(36) $

$ D^(2) (η) = M (η^(2)) - M^(2) (η) = (3)/(4) - (9)/(16) = (3)/(16) $
Ezzel az összeg szórása:
$ D (ξ + η) = sqrt(D^(2) (ξ) + D^(2) (η)) = sqrt((17)/(36) + (3)/(16)) = sqrt((95)/(144)) = (sqrt(95))/(12) approx "0,8122" $

#strong[4. feladat] A $ξ$ és $η$ valószínűségi változók együttes eloszlása legyen a következő:

#{
set text(size: 8pt)
table(
  columns: 4,
  inset: 3.5pt,
  stroke: 0.4pt,
  [$η$#strong[\\]$ξ$],
  [0],
  [1],
  [2],
  [-1],
  [0,1],
  [0,15],
  [0,1],
  [0],
  [0,05],
  [0,1],
  [0,15],
  [1],
  [0,15],
  [0,1],
  [0,1],
)
}

Határozzuk meg $ξ$ és $η$ korrelációs együtthatóját! \
Igaz-e, hogy $ξ$ és $η$ függetlenek?

#strong[Megoldás:] \
A peremeloszlások: \

$ ξ: \{mat(delim: #none, (0), (1), (2); ("0,3"), ("0,35"), ("0,35")) $
 
$ η: \{mat(delim: #none, (- 1), (0), (1); ("0,35"), ("0,3"), ("0,35")) $

Mivel a peremvalószínűségek szorzata nem adja ki az együttes bekövetkezés valószínűségét ( pl. $"0,3" dot.c "0,35"!= "0,1"$), ezért a két valószínűségi változó nem független. Ennélfogva a korrelációs együtthatót sem ússzuk meg olyan egyszerűen, mint az előző feladatban.

A korrelációs együttható: \

$ R (ξ, η) = ("cov" (ξ, η))/(D (ξ) dot.c D (η)) = (M (ξ dot.c η) - M (ξ) dot.c M (η))/(D (ξ) dot.c D (η)) $

Ehhez egy kicsit számolgatni kell: \
$M (ξ) = "1,05"$ $M (η) = 0$ \
 \
$ξ dot.c η$ eloszlása: \

$ ξ dot.c η: \{mat(delim: #none, (- 2), (- 1), (0), (1), (2); ("0,1"), ("0,15"), ("0,55"), ("0,1"), ("0,1")) $
 $M (ξ dot.c η) = - "0,05"$

Így már megvan a számláló: 
$ "cov" (ξ, η) = M (ξ dot.c η) - M (ξ) dot.c M (η) = - "0,05" - "1,05" dot.c 0 = - "0,05" $
 \
A szórások kiszámításához szükségünk van $ξ^(2)$ és $η^(2)$ várható értékére: \

$ ξ^(2): \{mat(delim: #none, (0), (1), (4); ("0,3"), ("0,35"), ("0,35")) $
 Ebből $M (ξ^(2)) = "1,75"$ \

$ η^(2): \{mat(delim: #none, (0), (1); ("0,3"), ("0,7")) $
 Ebből $M (η^(2)) = "0,7"$ \

$ D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ) = "1,75" - "1,05" dot.c "1,05" = "0,6475" $
 Ebből $D (ξ) approx "0,8046"$ \
$D^(2) (η) = M (η^(2)) - M^(2) (η) = "0,7" - 0 dot.c 0 = "0,7"$ Ebből $D (η) approx "0,8366"$ \
 \
Vagyis a korrelációs együttható: \

$ R (ξ, η) = ("cov" (ξ, η))/(D (ξ) dot.c D (η)) = (- "0,05")/("0,8046" dot.c "0,8366") = - "0,074" $
 \
 \
Ez azt jelenti, hogy a két valószínűségi változó közötti igen gyenge lineáris kapcsolat áll fenn.

#strong[5. feladat] Legyen $ξ$ és $η$ valószínűségi változók együttes eloszlása a következő:

#{
set text(size: 8pt)
table(
  columns: 4,
  inset: 3.5pt,
  stroke: 0.4pt,
  [$η$#strong[\\]$ξ$],
  [0],
  [1],
  [2],
  [3],
  [0,05],
  [0,1],
  [0,15],
  [5],
  [0,1],
  [0,1],
  [0,05],
  [7],
  [0,15],
  [0,05],
  [0,25],
)
}

Határozzuk meg $ξ$ és $η$ korrelációs együtthatóját!

#strong[Megoldás:] \
A peremeloszlások: \

$ ξ: \{mat(delim: #none, (0), (1), (2); ("0,3"), ("0,25"), ("0,45")) $
 
$ η: \{mat(delim: #none, (3), (5), (7); ("0,3"), ("0,25"), ("0,45")) $

Mivel a peremeloszlásokban ugyanazok a valószínűségi értékek szerepelnek (0,3; 0,25; 0,45), ezért érdemes megvizsgálni, hogy van-e valamilyen kapcsolat a két valószínűségi változó között, nevezetesen van-e olyan lineáris transzformáció, amellyel az egyik értékeiből a másik értékei meghatározhatók. A $(0; 3)$, $(1; 5)$, $(2; 7)$ számpároknak megfelelő pontok az $f (x) = 2 x + 3$ egyenletű egyenesen helyezkednek el. (Ellenőrizzük le!) Tehát a két valószínűségi változó között lineáris kapcsolat van: \
$η = 2 dot.c ξ + 3$, ezért $R (ξ, η) = 1$.

#strong[6. feladat] A $ξ$ és $η$ valószínűségi változók együttes sűrűségfüggvénye legyen: \

$ f (x, y) = \{binom((a dot.c (x^(2) + y), "ha" ("x" ",y") in H), (0 "különben")) $, \
ahol $H$ az $A (1; 2)$, $B (4; 2)$, $C (4; 6)$ és $D (1; 6)$ pontok által meghatározott téglalapot jelenti.

a)

Határozzuk meg az "a" paraméter értékét!

b)

Számítsuk ki a $P (2 <= ξ < 3; "" 4 <= η < 5)$ valószínűséget!

c)

Határozzuk meg a peremsűrűségfüggvényeket!

#strong[Megoldás:]

a)

Mivel sűrűségfüggvényről van szó, ezért $f (x, y) >= 0$ kell, hogy teljesüljön, így $a > 0$.Másrészt teljesülnie kell az 
$ integral_(- infinity)^(infinity) integral_(- infinity)^(infinity) f (x, y) d x d y = 1 $
 egyenlőségnek is. Ebből lehet majd meghatározni az "a" paraméter értékét.A H tartomány:Vagyis a változók határai: $1 <= x <= 4$ és $2 <= y <= 6$Ezzel: 
$ integral_(- infinity)^(infinity) integral_(- infinity)^(infinity) f (x, y) d x d y = integral_(2)^(6) integral_(1)^(4) a dot.c (x^(2) + y) d x d y = a dot.c integral_(2)^(6) integral_(1)^(4) (x^(2) + y) d x d y = a dot.c integral_(2)^(6) ([(x^(3))/(3) + x dot.c y])_(1)^(4) d y = $

$ a dot.c integral_(2)^(6) ((64)/(3) + 4 y - (1)/(3) - y) d y = a dot.c integral_(2)^(6) (21 + 3 y) d y = a dot.c ([21 y + 3 dot.c (y^(2))/(2)])_(2)^(6) = $
$a dot.c (126 + 54 - 42 - 6) = a dot.c 132 = 1$Ebből 
$ a = (1)/(132) $.

b)

Az együttes sűrűségfüggvény egyik tulajdonsága szerint 
$ P (a_(1) <= ξ < b_(1); ("a")_("2") <= η < b_(2)) = integral_(a_(2))^(b_(2)) integral_(a_(1))^(b_(1)) f (x, y) d x d y $.Behelyettesítve: 
$ P (2 <= ξ < 3; "" 4 <= η < 5) = integral_(4)^(5) integral_(2)^(3) (1)/(132) dot.c (x^(2) + y) d x d y = (1)/(132) dot.c integral_(4)^(5) integral_(2)^(3) (x^(2) + y) d x d y = $

$ (1)/(132) dot.c integral_(4)^(5) ([(x^(3))/(3) + x dot.c y])_(2)^(3) d y = (1)/(132) dot.c integral_(4)^(5) ((27)/(3) + 3 y - (8)/(3) - 2 y) d y = (1)/(132) dot.c integral_(4)^(5) ((19)/(3) + y) d y = $

$ (1)/(132) dot.c ([(19)/(3) y + (y^(2))/(2)])_(4)^(5) = (1)/(132) dot.c ((95)/(3) + (25)/(2) - (76)/(3) - (16)/(2)) = (1)/(132) dot.c (65)/(6) approx "0,082" $
Tehát $P (2 <= ξ < 3; "" 4 <= η < 5) approx "0,082"$

c)

$ f_(1) (x) = integral_(- infinity)^(infinity) f (x, y) d y $
 és 
$ f_(2) (y) = integral_(- infinity)^(infinity) f (x, y) d x $
 (Ha az egyik változó szerint integrálunk, akkor a másik szerinti peremsűrűségfüggvényt kapjuk.)
$ f_(1) (x) = integral_(- infinity)^(infinity) f (x, y) d y = integral_(2)^(6) (1)/(132) dot.c (x^(2) + y) d y = (1)/(132) dot.c integral_(2)^(6) (x^(2) + y) d y = (1)/(132) dot.c ([x^(2) dot.c y + (y^(2))/(2)])_(2)^(6) = $

$ (1)/(132) dot.c (6 x^(2) + 18 - 2 x^(2) - 2) = (1)/(132) dot.c (4 x^(2) + 16) = (1)/(33) dot.c (x^(2) + 4) $
Vagyis az első változó szerinti peremsűrűségfüggvény: 
$ f_(1) (x) = \{binom(((1)/(33) dot.c (x^(2) + 4), "ha 1" <= x < 4), (0 "különben")) $.
$ f_(2) (x) = integral_(- infinity)^(infinity) f (x, y) d x = integral_(1)^(4) (1)/(132) dot.c (x^(2) + y) d x = (1)/(132) dot.c integral_(1)^(4) (x^(2) + y) d x = (1)/(132) dot.c ([(x^(3))/(3) + y dot.c x])_(1)^(4) = $

$ (1)/(132) dot.c ((64)/(3) + 4 y - (1)/(3) - y) = (1)/(132) dot.c (21 + 3 y) = (1)/(44) dot.c (y + 7) $
Vagyis a második változó szerinti peremsűrűségfüggvény: 
$ f_(2) (x) = \{binom(((1)/(44) dot.c (y + 7), "ha 2" <= y < 6), (0 "különben")) $.

#strong[7. feladat] Határozzuk meg az előző feladatban szereplő együttes sűrűségfüggvénnyel rendelkező $ξ$ és $η$ valószínűségi változók korrelációs együtthatóját a következő lépésekben:

a)

$M (ξ) =?$

b)

$M (η) =?$

c)

$M (ξ dot.c η) =?$

d)

$M (ξ^(2)) =?$

e)

$D (ξ) =?$

f)

$M (η^(2)) =?$

g)

$D (η) =?$

h)

$R (ξ, η) =?$

#strong[Megoldás:]

a)

$ M (ξ) = integral_(- infinity)^(infinity) x dot.c f_(1) (x) d x = integral_(1)^(4) x dot.c (1)/(33) dot.c (x^(2) + 4) d x = (1)/(33) dot.c integral_(1)^(4) (x^(3) + 4 x) d x = $

$ (1)/(33) dot.c ([(x^(4))/(4) + 2 x^(2)])_(1)^(4) = (1)/(33) dot.c (64 + 32 - (1)/(4) - 2) = (1)/(33) dot.c (375)/(4) = (375)/(132) approx "2,8409" $

b)

$ M (η) = integral_(- infinity)^(infinity) y dot.c f_(2) (y) d y = integral_(2)^(6) y dot.c (1)/(44) dot.c (y + 7) d y = (1)/(44) dot.c integral_(2)^(6) (y^(2) + 7 y) d y = $

$ (1)/(44) dot.c ([(y^(3))/(3) + 7 dot.c (y^(2))/(2)])_(2)^(6) = (1)/(44) dot.c (72 + 126 - (8)/(3) - 14) = (544)/(132) approx "4,1212" $

c)

$ M (ξ dot.c η) = integral_(- infinity)^(infinity) integral_(- infinity)^(infinity) x dot.c y dot.c f (x, y) d x d y = integral_(2)^(6) integral_(1)^(4) x dot.c y dot.c (1)/(132) dot.c (x^(2) + y) d x d y = $

$ (1)/(132) dot.c integral_(2)^(6) integral_(1)^(4) (x^(3) dot.c y + x dot.c y^(2)) d x d y = (1)/(132) dot.c integral_(2)^(6) ([(x^(4))/(4) dot.c y + (x^(2))/(2) dot.c y^(2)])_(1)^(4) d y = $

$ (1)/(132) dot.c integral_(2)^(6) (64 y + 8 y^(2) - (1)/(4) y - (1)/(2) y^(2)) d y = (1)/(132) dot.c integral_(2)^(6) ((255)/(4) y + (15)/(2) y^(2)) d y = $

$ (1)/(132) dot.c ([(255)/(4) dot.c (y^(2))/(2) + (15)/(2) dot.c (y^(3))/(3)])_(2)^(6) = (1)/(132) dot.c ((2295)/(2) + 540 - (255)/(2) - 20) = (1)/(132) dot.c 1540 approx "11,6667" $

d)

$ M (ξ^(2)) = integral_(- infinity)^(infinity) x^(2) dot.c f_(1) (x) d x = integral_(1)^(4) x^(2) dot.c (1)/(33) dot.c (x^(2) + 4) d x = (1)/(33) dot.c integral_(1)^(4) (x^(4) + 4 x^(2)) d x = $

$ (1)/(33) dot.c ([(x^(5))/(5) + 4 dot.c (x^(3))/(3)])_(1)^(4) = (1)/(33) dot.c ((1024)/(5) + (256)/(3) - (1)/(5) - (4)/(3)) approx "8,7454" $

e)

Mivel $M (ξ) = "2,8409"$ és $M (ξ^(2)) = "8,7454"$, ezért $D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ) approx "0,6747"$, ebből pedig $D (ξ) approx "0,8214"$

f)

$ M (η^(2)) = integral_(- infinity)^(infinity) y^(2) dot.c f_(2) (y) d y = integral_(2)^(6) y^(2) dot.c (1)/(44) dot.c (y + 7) d y = (1)/(44) dot.c integral_(2)^(6) (y^(3) + 7 y^(2)) d y = $

$ (1)/(44) dot.c ([(y^(4))/(4) + 7 dot.c (y^(3))/(3)])_(2)^(6) = (1)/(44) dot.c (320 + 504 - (56)/(3)) approx "18,3030" $

g)

Mivel $M (η) = "4,1212"$ és $M (η^(2)) = "18,3030"$, ezért $D^(2) (η) = M (η^(2)) - M^(2) (η) approx "1,3187"$, ebből pedig $D (η) approx "1,1483"$

h)

Most már csak a kapott értékeket kell behelyettesíteni:
$ R (ξ, η) = (M (ξ dot.c η) - M (ξ) dot.c M (η))/(D (ξ) dot.c D (η)) = - "0,0437" $
Tehát a két valószínűségi változó között igen gyenge lineáris kapcsolat áll fenn.

== Ellenőrző kérdések

#strong[1. A $ξ$ és $η$ valószínűségi változókról tudjuk, hogy $M (ξ) = 10$ és $M (η) = - 4$. \
Ekkor $M (ξ + η) =?$]

#emph[a)]14

#emph[b)]6

#emph[c)]-40

#emph[d)]10

#emph[Helyes válasz: b)]

#strong[2. A $ξ$ és $η$ független valószínűségi változókról tudjuk, hogy $M (ξ) = - 2$ és $M (η) = 5$. \
Ekkor $M (ξ dot.c η) =?$]

#emph[a)]-10

#emph[b)]10

#emph[c)]
$ (5)/(2) $

#emph[d)]
$ - (2)/(5) $

#emph[Helyes válasz: a)]

#strong[3. A $ξ$ és $η$ független valószínűségi változókról tudjuk, hogy $D (ξ) = 6$ és $D (η) = 2$. \
Ekkor $D (ξ + η) =?$]

#emph[a)]8

#emph[b)]40

#emph[c)]
$ sqrt(40) $

#emph[d)]
$ sqrt(8) $

#emph[Helyes válasz: c)]

#strong[4. A $ξ$ és $η$ független valószínűségi változók. Ekkor $R (ξ; η) =?$]

#emph[a)]1

#emph[b)]-1

#emph[c)]nem létezik

#emph[d)]0

#emph[Helyes válasz: d)]

#strong[5. A $ξ$ és $η$ valószínűségi változókról tudjuk, hogy 
$ η = (2 ξ - 1)/(3) $. Ekkor $R (ξ; η) =?$]

#emph[a)]1

#emph[b)]-1

#emph[c)]nem létezik

#emph[d)]0

#emph[Helyes válasz: a)]

#strong[6. A $ξ$ és $η$ valószínűségi változókról tudjuk, hogy $η + 2 ξ = 4$. Ekkor $R (ξ; η) =?$]

#emph[a)]1

#emph[b)]-1

#emph[c)]nem létezik

#emph[d)]0

#emph[Helyes válasz: b)]

7. A $ξ$ és $η$ valószínűségi változók együttes eloszlása a következő:

#{
set text(size: 8pt)
table(
  columns: 4,
  inset: 3.5pt,
  stroke: 0.4pt,
  [$η$#strong[\\]$ξ$],
  [0],
  [1],
  [2],
  [1],
  [0,1],
  [0,25],
  [0,2],
  [3],
  [0,2],
  [0,15],
  [0,1],
)
}

#strong[Ekkor $R (ξ; η) =?$]

#emph[a)]-0,2595

#emph[b)]-0,3425

#emph[c)]0,2020

#emph[d)]0,2344

#emph[Helyes válasz: a)]

#strong[8. A $ξ$ és $η$ valószínűségi változók együttes sűrűségfüggvénye legyen: \

$ f (x, y) = \{binom((a dot.c (x + y^(2)), "ha" ("x" ",y") in H), (0 "különben")) $, \
ahol $H$ az $A (0; 0)$, $B (2; 0)$, $C (2; 1)$ és $D (0; 1)$ pontok által meghatározott téglalapot jelenti. \
Az '$a$' paraméter értéke:]

#emph[a)]
$ (3)/(14) $

#emph[b)]
$ (8)/(3) $

#emph[c)]
$ (14)/(3) $

#emph[d)]
$ (3)/(8) $

#emph[Helyes válasz: d)]

#strong[9. A $ξ$ és $η$ valószínűségi változók együttes sűrűségfüggvénye legyen az előző. \
Ekkor 
$ P ((1)/(2) < ξ <= 1; "" η > (1)/(2)) =? $]

#emph[a)]
$ (1)/(48) $

#emph[b)]
$ (1)/(3) $

#emph[c)]
$ (1)/(8) $

#emph[d)]
$ (3)/(16) $

#emph[Helyes válasz: c)]

#strong[10. A $ξ$ és $η$ valószínűségi változók együttes sűrűségfüggvénye legyen az előző. Ekkor a peremsűrűségfüggvények:]

#emph[a)]
$ f_(1) (x) = (3)/(8) x + (1)/(8) $
 és 
$ f_(2) (y) = (3)/(4) y^(2) + (3)/(4) $

#emph[b)]
$ f_(1) (x) = x + (1)/(3) $
 és $f_(2) (y) = 2 y^(2) + 2$

#emph[c)]
$ f_(1) (x) = (3)/(8) x $
 és 
$ f_(2) (y) = (3)/(8) y^(2) $

#emph[d)]
$ f_(1) (x) = (3 x^(2) + 3)/(8) $
 és 
$ f_(2) (y) = (3 y + 1)/(8) $

#emph[Helyes válasz: a)]

A leckét befejeztem.
