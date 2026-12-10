// Forrás: lesson11.html — 11. lecke: A várható érték és a szórás
= 11. lecke: A várható érték és a szórás

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.9. fejezet

== Elméleti összefoglaló

Egy diszkrét $ξ$ valószínűségi változó #strong[várható értéké]n a

$ m = M (ξ) = sum_(i) x_(i) dot.c p_(i) $, ahol $p_(i) = P (ξ = x_(i))$,

összeget értjük, amennyiben 
$ sum_(i) | x_(i) | dot.c p_(i) < infinity $. Egyébként azt mondjuk, hogy a várható érték nem létezik.

Egy folytonos eloszlású $ξ$ valószínűségi változó #strong[várható értéké]n a

$ m = M (ξ) = integral_(- infinity)^(infinity) x dot.c f (x) "" d x $

integrált értjük, amennyiben
$ integral_(- infinity)^(infinity) | x | dot.c f (x) "" d x < infinity $. Egyébként azt mondjuk, hogy a várható érték nem létezik

Legyen $ξ$ egy tetszőleges valószínűségi változó és $η = a dot.c ξ^(2) + b dot.c ξ + c$, ahol az $a$, $b$ és $c$ tetszőleges valós számok. Ekkor az $η$ valószínűségi változó várható értéke

$M (η) = a dot.c M (ξ^(2)) + b dot.c M (ξ) + c$,

amennyiben a $ξ$ és a $ξ^(2)$ várható értéke létezik.

Egy $ξ$#strong[valószínűségi változó] #strong[szórásá]n a $((ξ - M (ξ)))^(2)$ valószínűségi változó várható értékének négyzet-gyökét értjük, amit $σ$-val vagy $D (ξ)$-vel jelölünk. Azaz a $ξ$ szórása

$ σ = D (ξ) = sqrt(M ((((ξ - M (ξ)))^(2)))) $,

amennyiben a $ξ$ és a $((ξ - M (ξ)))^(2)$ várható értéke létezik.

Ha a $ξ$ valószínűségi változó és annak négyzetének várható értéke is létezik, akkor a szórása is létezik és a

$ D (ξ) = sqrt(M (ξ^(2)) - M^(2) (ξ)) $

képlettel is kiszámítható.

Legyen $ξ$ egy tetszőleges valószínűségi változó és $η = a dot.c ξ + b$. Ekkor az $η$ szórása

$D (η) = D (a dot.c ξ + b) = | "" a "" | dot.c D (ξ)$,

amennyiben a $ξ$ szórása létezik.

== Kidolgozott feladatok

#strong[1. feladat] Legyen $ξ$ diszkrét eloszlású valószínűségi változó, eloszlása pedig: 
$ ξ: \{mat(delim: #none, (- 1), (0), (1), (3); ("0,1"), ("0,3"), ("0,5"), ("0,1")) $. \
Határozzuk meg $ξ$ várható érétkét és szórását!

#strong[Megoldás:] A várható érték definíciója szerint 
$ M (ξ) = - 1 dot.c "0,1" + 0 dot.c "0,3" + 1 dot.c "0,5" + 3 dot.c "0,1" = "0,7" $.

A szórás meghatározásához először a szórásnégyzetet számítjuk ki a $D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ)$ összefüggés segítségével. A kifejezés második részében álló $M^(2) (ξ)$ a várható érték négyzetét jelenti, amely már ismert, hiszen a várható értéket kiszámítottuk. Az első tag $ξ^(2)$ várható értéke. Ennek meghatározásához írjuk fel $ξ^(2)$ eloszlását. $ξ^(2)$ lehetséges értékei $ξ$ lehetséges értékeinek négyzetei a hozzájuk tartozó valószínűségek pedig az eredeti $ξ$ értékhez tartozó valószínűségek.

$ ξ^(2): \{mat(delim: #none, (1), (0), (1), (9); ("0,1"), ("0,3"), ("0,5"), ("0,1")) $.

Vegyük észre, hogy az 1 kétszer szerepel a felsorolásban, hiszen -1 és 1 négyzete is 1. Természetesen a két 1-es ugyanaz a szám, így $ξ^(2)$ eloszlása: \

$ ξ^(2): \{mat(delim: #none, (0), (1), (9); ("0,3"), ("0,6"), ("0,1")) $

Ebből $ξ^(2)$ várható értékét az előzőhöz hasonlóan meghatározhatjuk: \
$M (ξ^(2)) = 0 dot.c "0,3" + 1 dot.c "0,6" + 9 dot.c "0,1" = "1,5"$

Mostmár kiszámíthatjuk a szórásnégyzetet: \
$D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ) = "1,5" - "0,7" dot.c "0,7" = "1,01"$ \
Ebből a szórás: 
$ D (ξ) = sqrt(D^(2) (ξ)) = sqrt("1,01") approx "1,005" $

#strong[2. feladat] A $ξ$ diszkrét eloszlású valószínűségi változó lehetséges értékei legyenek az 1, 2, ..., $n$ számok ($n$ egy véges érték), a hozzájuk tartozó valószínűségek pedig azonosak, vagyis mindegyik 
$ (1)/(n) $. Határozzuk meg $ξ$ várható értékét és szórását!

#strong[Megoldás:] A feladat szerint $ξ$ eloszlása a következő:

$ ξ: \{mat(delim: #none, (1), (2), (.), (.), (.), (n); (), (), (), (), (), (); ((1)/(n)), ((1)/(n)), (.), (.), (.), ((1)/(n))) $. Pl. $n$=4 esetén így festene: 
$ ξ: \{mat(delim: #none, (1), (2), (3), (4); (), (), (), (); ((1)/(4)), ((1)/(4)), ((1)/(4)), ((1)/(4))) $.

Mi azonban most az általános esetet fogjuk megoldani. \
A várható érték: \

$ M (ξ) = 1 dot.c (1)/(n) + 2 dot.c (1)/(n) + dots.c + n dot.c (1)/(n) = (1)/(n) dot.c (1 + 2 + dots.c + n) $

Használjuk fel, hogy az első $n$ db pozitív egész szám összege: 
$ 1 + 2 + dots.c + n = (n dot.c (n + 1))/(2) $. Ezzel 
$ M (ξ) = (1)/(n) dot.c (n dot.c (n + 1))/(2) = (n + 1)/(2) $.

A szórást most is a szórásnégyzetből számítjuk ki, amihez szükségünk van $M (ξ^(2))$ értékére. \
$ξ^(2)$ eloszlása: 
$ ξ^(2): \{mat(delim: #none, (1), (4), (.), (.), (.), (n^(2)); (), (), (), (), (), (); ((1)/(n)), ((1)/(n)), (.), (.), (.), ((1)/(n))) $.

Ebből $ξ^(2)$ várható értéke: \

$ M (ξ^(2)) = 1 dot.c (1)/(n) + 4 dot.c (1)/(n) + dots.c + n^(2) dot.c (1)/(n) = (1)/(n) dot.c (1 + 4 + dots.c + n^(2)) $

Használjuk fel, hogy az első $n$ db négyzetszám összege: 
$ 1 + 4 + dots.c + n^(2) = (n dot.c (n + 1) dot.c (2 n + 1))/(6) $. \
Ezzel 
$ M (ξ^(2)) = (1)/(n) dot.c (n dot.c (n + 1) dot.c (2 n + 1))/(6) = ((n + 1) dot.c (2 n + 1))/(6) $.

A szórásnégyzet így már meghatározható: \

$ D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ) = ((n + 1) dot.c (2 n + 1))/(6) - (((n + 1)/(2)))^(2) = (n + 1) dot.c ((2 n + 1)/(6) - (n + 1)/(4)) = $

$ (n + 1) dot.c ((n)/(3) + (1)/(6) - (n)/(4) - (1)/(4)) = (n + 1) dot.c ((n)/(12) - (1)/(12)) = ((n + 1) dot.c (n - 1))/(12) = (n^(2) - 1)/(12) $.

Vagyis a szórás: \

$ D (ξ) = sqrt((n^(2) - 1)/(12)) $.

#strong[3. feladat] A $ξ$ diszkrét eloszlású valószínűségi változó lehetséges értékei legyenek az 1, 2, ... számok (végtelen sok érték!), a hozzájuk tartozó valószínűségek pedig 
$ (1)/(2) $, 
$ (1)/(6) $, ..., a $k$ értékhez tartozó 
$ (1)/(k dot.c (k + 1)) $
 tartozzon. Határozzuk meg $ξ$ várható értékét és szórását!

#strong[Megoldás:] $ξ$ eloszlása a következő: \

$ ξ: \{mat(delim: #none, (1), (2), (dots.c), (k), (dots.c); (), (), (), (), (); ((1)/(2)), ((1)/(6)), (dots.c), ((1)/(k dot.c (k + 1))), (dots.c)) $

Első ránézésre egyáltalán nem nyilvánvaló, hogy az 
$ (1)/(2) $, 
$ (1)/(6) $, ..., 
$ (1)/(k dot.c (k + 1)) $
 számok valószínűség eloszlást alkotnak, tehát ezt le kellene ellenőriznünk. Annak kell teljesülnie, hogy minden valószínűség érték legyen nemnegatív, a valószínűségek összege pedig legyen 1. Ebből az első feltétel nyilván teljesül. A másodikhoz ki kell számítani az alábbi végtelen összeget: 
$ (1)/(2) + (1)/(6) + dots.c + (1)/(k dot.c (k + 1)) + dots.c $. Ez az összeg felírható a következőképpen is: 
$ sum_(k = 1)^(infinity) (1)/(k dot.c (k + 1)) $, vagyis egy (remélhetőleg) ismerős sor összege a kérdés. Az 
$ (1)/(k dot.c (k + 1)) $
 kifejezés felírható 
$ (1)/(k) - (1)/(k + 1) $
 formában is (közös nevezőre hozással ellenőrizzük le!). Vagyis az összeg 
$ sum_(k = 1)^(infinity) ((1)/(k) - (1)/(k + 1)) $
 alakban is írható. Ebből még persze nem látszik, hogy mennyi lenne maga az összeg, érdemes ehhez felírni az első néhány tagot: 
$ sum_(k = 1)^(infinity) (1)/(k dot.c (k + 1)) = sum_(k = 1)^(infinity) ((1)/(k) - (1)/(k + 1)) = 1 - (1)/(2) + (1)/(2) - (1)/(3) + (1)/(3) - (1)/(4) + dots.c $
 Az első $n$ tag részösszege 
$ 1 - (1)/(n) $, így a végtelen sor összege 1 lesz, vagyis ezek a számok tényleg valószínűség eloszlást alkotnak, értelmes kérdés így a várható érték is.

A várható érték az alábbi végtelen összeg.

$ 1 dot.c (1)/(2) + 2 dot.c (1)/(6) + dots.c + k dot.c (1)/(k dot.c (k + 1)) + dots.c $
 rövidebben: 
$ sum_(k = 1)^(infinity) k dot.c (1)/(k dot.c (k + 1)) = sum_(k = 1)^(infinity) (1)/((k + 1)) $. Amit kaptunk, az az egynél nagyobb pozitív egészek reciprokainak összege, melyről tudjuk, hogy divergens (végtelenhez tart). Vagyis ebben az esetben a várható érték nem létezik, ebből következően a szórás sem.

#strong[4. feladat] Egy dobókockát háromszor elgurítunk. Jelentse $ξ$ a dobott hatosok számát. Számítsuk ki $ξ$ várható értékét és szórását!

#strong[Megoldás:]$ξ$ lehetséges értékei: 0, 1, 2, 3. A hozzájuk tartozó valószínűségek: \

$ P (0 "db hatos") = (((5)/(6)))^(3) = (125)/(216) $
 \

$ P (1 "db hatos") = 3 dot.c (1)/(6) dot.c (((5)/(6)))^(2) = (75)/(216) $
 \

$ P (2 "db hatos") = 3 dot.c (((1)/(6)))^(2) dot.c (5)/(6) = (15)/(216) $
 \

$ P (3 "db hatos") = (((1)/(6)))^(3) = (1)/(216) $

Ugyanis minden dobásnál hatféle lehetőségünk van, ez a három dobásra így $6 dot.c 6 dot.c 6 = 216$-féle lehetőség. Ha nem dobunk hatost, akkor minden dobásnál 5 lehetőségünk van, ez így $5 dot.c 5 dot.c 5 = 125$ eset. Ha egy hatost dobunk, akkor ezt háromféleképpen tehetjük (elsőre, másodikra vagy harmadikra) a nem hatosokra pedig $5 dot.c 5$-féle lehetőség van, ez így $3 dot.c 5 dot.c 5 = 75$ eset. A két hatos esete hasonlóan számítható, itt 15 esetet kapunk, három hatost pedig csak egyféleképpen dobhatunk.

Így $ξ$ eloszlása: \

$ ξ: \{mat(delim: #none, (0), (1), (2), (3); (), (), (), (); ((125)/(216)), ((75)/(216)), ((15)/(216)), ((1)/(216))) $

$ξ$ várható értéke: \

$ M (ξ) = 0 dot.c (125)/(216) + 1 dot.c (75)/(216) + 2 dot.c (15)/(216) + 3 dot.c (1)/(216) = (108)/(216) = (1)/(2) $

$ξ^(2)$ eloszlása: \

$ ξ^(2): \{mat(delim: #none, (0), (1), (4), (9); (), (), (), (); ((125)/(216)), ((75)/(216)), ((15)/(216)), ((1)/(216))) $

$ξ^(2)$ várható értéke: \

$ M (ξ^(2)) = 0 dot.c (125)/(216) + 1 dot.c (75)/(216) + 4 dot.c (15)/(216) + 9 dot.c (1)/(216) = (144)/(216) $

A szórásnégyzet: \

$ D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ) = (144)/(216) - (((1)/(2)))^(2) = (2)/(3) - (1)/(4) = (5)/(12) $

Így a szórás: \

$ D (ξ) = sqrt((5)/(12)) approx "0,6455" $

#strong[5. feladat] A $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom(((x^(3))/(60), "ha" 2 <= x <= 4), (0 "különben")) $. Határozzuk meg $ξ$ várható értékét és szórását!

#strong[Megoldás:] Először is ellenőrizzük le, hogy $f (x)$ valóban sűrűségfüggvény-e. $f (x) > 0$ nyilvánvalóan teljesül. Másrészt 
$ integral_(- infinity)^(infinity) f (x) d x = integral_(2)^(4) (x^(3))/(60) d x = ([(1)/(60) dot.c (x^(4))/(4)])_(2)^(4) = (1)/(240) dot.c (256 - 16) = 1 $, tehát valóban sűrűségfüggvényről van szó.

A folytonos eloszlású valószínűségi változó várható értékének definíciója szerint: 
$ M (ξ) = integral_(- infinity)^(infinity) x dot.c f (x) d x $. Most is elég ott integrálni, ahol $f (x)$ nullától különbözik, tehát 
$ M (ξ) = integral_(2)^(4) x dot.c (x^(3))/(60) d x = integral_(2)^(4) (1)/(60) dot.c x^(4) d x = ([(1)/(60) dot.c (x^(5))/(5)])_(2)^(4) = (1)/(300) dot.c (1024 - 32) = (992)/(300) = (248)/(75) approx "3,3067" $.

A szórásnégyzet meghatározásához most is ki kell számítanunk $ξ^(2)$ várható értékét: 
$ M (ξ^(2)) = integral_(- infinity)^(infinity) x^(2) dot.c f (x) d x $.

Ez most 
$ M (ξ^(2)) = integral_(2)^(4) x^(2) dot.c (x^(3))/(60) d x = integral_(2)^(4) (1)/(60) dot.c x^(5) d x = ([(1)/(60) dot.c (x^(6))/(6)])_(2)^(4) = (1)/(360) dot.c (4096 - 64) = (4032)/(360) = "11,2" $.

Így a szórásnégyzet: \

$ D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ) = "11,2" - (((248)/(75)))^(2) approx "0,2659" $. \
A szórás pedig: $D (ξ) approx "0,5156"$.

#strong[6. feladat] A $ξ$ valószínűségi változó eloszlásfüggvénye legyen a következő: 
$ F (x) = \{binom((1 - (27)/(x^(3)), "ha" x > 3), ("0," "ha" x <= 3 "")) $. Határozzuk meg $ξ$ várható értékét és szórását!

#strong[Megoldás:] Először is $ξ$ sűrűségfüggvényét kell kiszámítani. Ehhez az eloszlásfüggvényt kell deriválnunk: $f (x) = F^(') (x)$.

$ ((1 - (27)/(x^(3))))^(') = (81)/(x^(4)) $, így a sűrűségfüggvény: 
$ f (x) = \{binom(((81)/(x^(4)), "ha" x > 3), ("0," "ha" x <= 3 "")) $.

A várható érték: \

$ M (ξ) = integral_(- infinity)^(infinity) x dot.c f (x) d x = integral_(3)^(infinity) x dot.c (81)/(x^(4)) d x = integral_(3)^(infinity) (81)/(x^(3)) d x = integral_(3)^(infinity) 81 dot.c x^(- 3) d x = ([81 dot.c (x^(- 2))/(- 2)])_(3)^(infinity) = ([- (81)/(2) dot.c (1)/(x^(2))])_(3)^(infinity) = $

$ 0 - (- (81)/(2) dot.c (1)/(9)) = (9)/(2) = "4,5" $

$ξ^(2)$ várható értéke: \

$ M (ξ^(2)) = integral_(- infinity)^(infinity) x^(2) dot.c f (x) d x = integral_(3)^(infinity) x^(2) dot.c (81)/(x^(4)) d x = integral_(3)^(infinity) (81)/(x^(2)) d x = integral_(3)^(infinity) 81 dot.c x^(- 2) d x = ([81 dot.c (x^(- 1))/(- 1)])_(3)^(infinity) = $

$ ([- 81 dot.c (1)/(x)])_(3)^(infinity) = 0 - (- (81)/(3)) = 27 $

Így a szórásnégyzet: \

$ D^(2) (ξ) = M (ξ^(2)) - M^(2) (ξ) = 27 - ("4,5")^(2) = (27)/(4) = "6,75" $. \
Ebből a szórás: 
$ D (ξ) = sqrt((27)/(4)) = (3 sqrt(3))/(2) approx "2,598" $.

#strong[7. feladat] A $ξ$ valószínűségi változó sűrűségfüggvénye legyen a következő: 
$ f (x) = \{binom(((1)/(x^(2)), "ha" x >= 1), ("0," "ha" x < 1)) $. \
Határozzuk meg $ξ$ várható értékét és szórását!

#strong[Megoldás:] $f (x) >= 0$ teljesül, másrészt 
$ integral_(- infinity)^(infinity) f (x) d x = integral_(1)^(infinity) (1)/(x^(2)) d x = ([(- 1)/(x)])_(1)^(infinity) = 0 - (- 1) = 1 $, tehát valóban sűrűségfüggvényről van szó.

A várható érték: 
$ M (ξ) = integral_(- infinity)^(infinity) x dot.c f (x) d x = integral_(1)^(infinity) x dot.c (1)/(x^(2)) d x = integral_(1)^(infinity) (1)/(x) d x = ([ln x])_(1)^(infinity) = infinity $.

Tehát a várható érték ebben az esetben nem létezik, így a szórás sem.

#strong[8. feladat] A $ξ$ valószínűségi változó eloszlásfüggvénye legyen: 
$ F (x) = \{binom((1 - e^(- 3 x), "ha" x > 0), ("0," "ha" x <= 0 "")) $. \
Határozzuk meg $ξ$ várható értékét!

#strong[Megoldás:] Először $ξ$ sűrűségfüggvényét kell meghatározni: $f (x) = F^(') (x)$, így 
$ f (x) = \{binom((3 dot.c e^(- 3 x), "ha" x > 0), ("0," "ha" x <= 0 "")) $.

A várható érték: 
$ M (ξ) = integral_(- infinity)^(infinity) x dot.c f (x) d x = integral_(0)^(infinity) x dot.c 3 dot.c e^(- 3 x) d x $
 parciálisan kell integrálnunk, mégpedig úgy, hogy az '$x$' legyen az, amit majd deriválni fogunk.

Így: 
$ integral_(0)^(infinity) x dot.c 3 dot.c e^(- 3 x) d x = ([(3 x dot.c e^(- 3 x))/(- 3)])_(0)^(infinity) - integral_(0)^(infinity) (3 dot.c e^(- 3 x))/(- 3) d x = 0 + integral_(0)^(infinity) e^(- 3 x) d x = ([(e^(- 3 x))/(- 3)])_(0)^(infinity) = 0 - (- (1)/(3)) = (1)/(3) $.

Tehát 
$ M (ξ) = (1)/(3) $.

== Ellenőrző kérdések

#strong[1. A $ξ$ valószínűségi változó eloszlása a következő: 
$ ξ: \{mat(delim: #none, (0), (1), (2), (5); ("0,3"), ("0,2"), ("0,4"), ("0,1")) $. $M (ξ) =?$]

#emph[a)]1,5

#emph[b)]1,8

#emph[c)]0,7

#emph[d)]1,2

#emph[Helyes válasz: a)]

#strong[2. A $ξ$ valószínűségi változó eloszlása a következő: 
$ ξ: \{mat(delim: #none, (- 1), (0), (1); ("0,4"), ("0,3"), ("0,3")) $. $D (ξ) =?$]

#emph[a)]0,8306

#emph[b)]0,69

#emph[c)]0,71

#emph[d)]0,8426

#emph[Helyes válasz: a)]

#strong[3. A $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom(((72)/(x^(3)), "ha" x > 6), ("0," "különben")) $. $M (ξ) =?$]

#emph[a)]72

#emph[b)]12

#emph[c)]-12

#emph[d)]36

#emph[Helyes válasz: b)]

#strong[4. A $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom(((3)/(x^(4)), "ha" x > 1), ("0," "különben")) $. $D (ξ) =?$]

#emph[a)]
$ (3)/(4) $

#emph[b)]
$ (9)/(4) $

#emph[c)]
$ (sqrt(3))/(2) $

#emph[d)]3

#emph[Helyes válasz: c)]

#strong[5. A $ξ$ valószínűségi változó eloszlásfüggvénye a következő: 
$ F (x) = \{binom((1 - (25)/(x^(2)), "ha" x > 5), ("0," "különben")) $. $D (ξ) =?$]

#emph[a)]nem létezik

#emph[b)]100

#emph[c)]10

#emph[d)]1

#emph[Helyes válasz: a)]

#strong[6. A $ξ$ valószínűségi változó eloszlásfüggvénye a következő: 
$ F (x) = \{binom((1 - e^(- 8 x), "ha" x > 0), ("0," "különben")) $. \
$M (ξ) =?$]

#emph[a)]
$ (1)/(64) $

#emph[b)]8

#emph[c)]64

#emph[d)]
$ (1)/(8) $

#emph[Helyes válasz: d)]

#strong[7. A $ξ$ valószínűségi változó sűrűségfüggvénye a következő: 
$ f (x) = \{binom(((1)/(10), "ha 1" < x <= 11), ("0," "különben")) $. $D (ξ) =?$]

#emph[a)]6

#emph[b)]
$ (sqrt(3) dot.c 5)/(3) $

#emph[c)]
$ (133)/(3) $

#emph[d)]
$ (5)/(3) $

#emph[Helyes válasz: b)]

#strong[8. Ha $M (ξ) = 8$, akkor $M (- 2 ξ + 3) =?$]

#emph[a)]13

#emph[b)]8

#emph[c)]-16

#emph[d)]-13

#emph[Helyes válasz: d)]

#strong[9. Ha $D (ξ) = 4$, akkor $D (- 3 ξ + 7) =?$]

#emph[a)]-12

#emph[b)]12

#emph[c)]-5

#emph[d)]19

#emph[Helyes válasz: b)]

#strong[10. Az alábbiak közül melyik nem igaz:]

#emph[a)]A szórás mindig nemnegatív.

#emph[b)]A várható érték lehet nagyobb a szórásnál.

#emph[c)]A szórás mindig kisebb a várható értéknél.

#emph[d)]A várható érték tetszőleges valós szám lehet.

#emph[Helyes válasz: c)]

A leckét befejeztem.
