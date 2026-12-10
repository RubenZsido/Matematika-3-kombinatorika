// Forrás: lesson13.html — 13. lecke: Nevezetes folytonos eloszlású valószínűségi változók
= 13. lecke: Nevezetes folytonos eloszlású valószínűségi változók

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.10. fejezet

== Elméleti összefoglaló

#strong[Nevezetes folytonos eloszlások]

#emph[1. Egyenletes eloszlás]

Egy folytonos $ξ$ valószínűségi változót az (#emph[a; b]) intervallumon egyenletes eloszlásúnak nevezünk, ha sűrűségfüggvénye: 
$ f (x) = \{mat(delim: #none, ("0," "ha x" <= "a"); (("1")/("b-a") ", ha a" < "x" <= "b"); ("0" ", ha x" > "b")) $; \
eloszlásfüggvénye: 
$ F (x) = \{mat(delim: #none, ("0," "ha x" <= "a"); (("x-a")/("b-a") ", ha a" < "x" <= "b"); ("1" ", ha x" > "b")) $.

$ξ$ várható értéke: 
$ M (ξ) = (a + b)/(2) $, szórása: 
$ D (ξ) = (b - a)/(sqrt(12)) $

#emph[2. Exponenciális eloszlás]

Egy folytonos $ξ$ valószínűségi változót $λ$\>0 paraméterű exponenciális eloszlásúnak nevezünk, ha sűrűségfüggvénye: 
$ f (x) = \{binom(("0," "ha x" <= "0"), (λ dot.c ("e")^("-" λ "x"), "ha x" > "0")) $; \
eloszlásfüggvénye: 
$ F (x) = \{binom(("0," "ha x" <= "0"), (1 - ("e")^("-" λ "x"), "ha x" > "0")) $.

$ξ$ várható értéke: 
$ M (ξ) = (1)/(λ) $, szórása: 
$ D (ξ) = (1)/(λ) $.

Exponenciális eloszlással általában berendezések, alkatrészek élettartamát szokás modellezni.

#emph[3. Normális eloszlás]

Egy folytonos $ξ$ valószínűségi változót $m$, $σ$ ($σ$\>0) paraméterű normális eloszlásúnak nevezünk, ha a sűrűségfüggvénye: 
$ f (x) = (1)/(σ sqrt(2 π)) dot.c e^(- (((x - m))^(2))/(2 σ^(2))) $; \
eloszlásfüggvénye: 
$ F (x) = P (ξ < x) = (1)/(σ sqrt(2 π)) dot.c integral_(- infinity)^(x) e^(- (((t - m))^(2))/(2 σ^(2))) d t $.

$ξ$ várható értéke: $M (ξ) = m$, szórása: $D (ξ) = σ$.

Az $m$= 0, $σ$=1 paraméterű normális eloszlást standard normális eloszlásnak nevezzük. \
Ennek sűrűség-,és eloszlásfüggvényét görög betűvel jelöljük: \
Sűrűségfüggvénye: 
$ ϕ (x) = (1)/(sqrt(2 π)) dot.c e^(- (x^(2))/(2)) $; \
Eloszlásfüggvénye: 
$ Φ (x) = P (ξ < x) = (1)/(sqrt(2 π)) dot.c integral_(- infinity)^(x) e^(- (t^(2))/(2)) d t $.

Ha $ξ$ standard normális eloszlású, akkor fennáll, hogy 
$ P (- x <= ξ < x) = Φ (x) - Φ (- x) = Φ (x) - (1 - Φ (x)) = 2 dot.c Φ (x) - 1 $.

Ha $ξ$$m$, $σ$ paraméterű normális eloszlású változó, akkor standardizáltja, az 
$ η = (ξ - m)/(σ) $
 valószínűségi változó standard normális eloszlású. \
A normális eloszlás a gyakorlatban legtöbbet használt eloszlás, szinte mindenhol előfordul.

== Kidolgozott feladatok

#strong[1. feladat] Egy 800 m hosszú vezeték mentén az egyes pontokban történő meghibásodás egyenletes eloszlású folytonos valószínűségi változó. \
Mekkora annak a valószínűsége, hogy

a)

a vezeték pontosan a felénél hibásodik meg?

b)

az első negyedében történik a meghibásodás?

c)

két hiba együttes bekövetkezésekor a hibás helyek távolsága kisebb 100 m-nél?

#strong[Megoldás:] Legyen $ξ$ a meghibásodás helyét jelentő valószínűségi változó $(0 <= ξ <= 800)$.

a)

Mivel folytonos eloszlású valószínűségi változóról van szó, ezért minden pontban a bekövetkezés valószínűsége 0. (Vigyázat! Ez nem azt jelenti, hogy az adott esemény lehetetlen!) Vagyis a kérdéses esemény valószínűsége 0.

b)

Akkor történik a vezeték első negyedében a meghibásodás, ha $ξ <= 200$. Tehát keresett a $P (ξ <= 200)$ valószínűség. Írjuk fel az egyenletes eloszlású valószínűségi változó sűrűségfüggvényét: 
$ f (x) = \{mat(delim: #none, ("0," "ha" x <= 0); ((1)/(800), "ha" 0 < x <= 800); ("0," "ha" x > 800)) $.Az eloszlásfüggvény: 
$ F (x) = P (ξ < x) = \{mat(delim: #none, ("0," "ha" x <= 0); ((x)/(800), "ha" 0 < x <= 800); ("1," "ha" x > 800)) $.A keresett valószínűség: 
$ P (ξ <= 200) = P (ξ < 200) + P (ξ = 200) = (200)/(800) + 0 = (1)/(4) $.

c)

Legyen az egyik hiba helye $ξ$, a másiké $η$, mindkettő egyenletes eloszlású folytonos valószínűségi változó. Keresett a $P (| ξ - η | < 100)$ valószínűség. $| ξ - η | < 100$, vagyis $- 100 < ξ - η < 100$.Ábrázoljuk a megfelelő eseményeknek megfelelő ponthalmazt!A feltétel szerint a megfelelő pontok koordinátáinak eltérése kisebb, mint 100. Ezen pontok a $ξ - η < 100$ és a $- 100 < ξ - η$ ponthalmazok metszetét jelentik, vagyis a $ξ - 100 = η$ és a $ξ + 100 = η$ egyenesek közti részt. Ennek területe megkapható úgy, hogy a négyzet területéből kivonjuk az alsó és felső háromszögek területét, vagyis: 
$ 800 dot.c 800 - (700 dot.c 700)/(2) dot.c 2 = 150000 $.Az esemény keresett valószínűsége meghatározható, mint a neki megfelelő ponthalmaz területének és a teljes ponthalmaz területének hányadosa.Így a keresett valószínűség: 
$ (150000)/(800 dot.c 800) = (15)/(64) approx "0,234" $

#strong[2. feladat] Legyen $ξ$ valamely pozitív intervallumon értelmezett egyenletes eloszlású valószínűségi változó. Legyen továbbá $M (ξ) = 10$, 
$ D (ξ) = sqrt(3) $. Határozzuk meg $ξ$ sűrűség- és eloszlásfüggvényét!

#strong[Megoldás:] Az (#emph[a; b]) intervallumon egyenletes eloszlású valószínűségi változó várható értéke: 
$ (a + b)/(2) $, szórása: 
$ (b - a)/(sqrt(12)) $. Ezekkel a következő egyenletrendszert kapjuk: \

$ binom(((a + b)/(2) = 10), ((b - a)/(sqrt(12)) = sqrt(3))) \} $
$arrow.r.double$
$ binom((a + b = 20), (b - a = sqrt(36) = 6)) \} $
$arrow.r.double$
$ binom((b = 13), (a = 7)) $
 \
Ebből a sűrűségfüggvény: 
$ f (x) = \{mat(delim: #none, ("0," "ha" x <= 7); ((1)/(6), "ha" 7 < x <= 13); ("0," "ha" x > 13)) $; \
az eloszlásfüggvény: 
$ F (x) = \{mat(delim: #none, ("0," "ha" x <= 7); ((x - 7)/(6), "ha 7" < x <= 13); ("1," "ha" x > 13)) $.

#strong[3. feladat] Egy bizonyos alkatrész első meghibásodásáig eltelt idő legyen exponenciális eloszlású valószínűségi változó, 2000 óra várható értékkel. Írjuk fel a valószínűségi változó sűrűség- és eloszlásfüggvényét! Mekkora annak a valószínűsége, hogy az alkatrész legalább 4000 óráig hibátlanul működik?

#strong[Megoldás:] Jelöljük a szóban forgó valószínűségi változót $ξ$-vel!

$M (ξ) = 2000$, és mivel exponenciális eloszlású valószínűségi változóról van szó, ezért 
$ M (ξ) = (1)/(λ) $, vagyis az eloszlás paramétere 
$ λ = (1)/(2000) = "0,0005" $.

Így a sűrűségfüggvény: 
$ f (x) = \{binom(("0," "ha" x <= 0), ("0,0005" dot.c e^(- "0,0005" dot.c x), "ha" x > 0)) $; \
az eloszlásfüggvény: 
$ F (x) = \{binom(("0," "ha" x <= 0), (1 - e^(- "0,0005" dot.c x), "ha" x > 0)) $.

A keresett valószínűség: 
$ P (ξ >= 4000) = 1 - P (ξ < 4000) = 1 - F (4000) = 1 - (1 - e^(- "0,0005" dot.c 4000)) = e^(- 2) approx "0,135" $. \
Vagyis az alkatrész 0,135 valószínűséggel működik hibátlanul legalább 4000 óráig.

#strong[4. feladat] Egy berendezésben 100 egyforma alkatrész található, melyek egyenként átlagosan 10 000 órát bírnak ki meghibásodás nélkül. Az egyes elemek élettartama egymástól független, exponenciális eloszlású valószínűségi változó. Tudjuk, hogy a berendezés akkor üzemel hiba nélkül, ha a 100-ból legalább 95 alkatrész hiba nélkül működik. Mekkora annak a valószínűsége, hogy legalább 1000 órát működik a berendezés hiba nélkül?

#strong[Megoldás:] Jelölje $ξ$ egy alkatrész élettartamának megfelelő valószínűségi változót!

$ λ = (1)/(10000) $, így a sűrűségfüggvény: 
$ f (x) = (1)/(10000) dot.c e^(- "0,0001" dot.c x) $, az eloszlásfüggvény: $F (x) = 1 - e^(- "0,0001" dot.c x)$, ha $x > 0$.

$P ("a berendezés legalább 1000 óráig bírja") =$$P ("100 alkatrészből legalább 95 bírja 1000 óráig") =$
$ P ("pontosan 95 bírja") + P ("pontosan 96 bírja") + P ("pontosan 97 bírja") + $

$ P ("pontosan 98 bírja") + P ("pontosan 99 bírja") + P ("pontosan 100 bírja") $

Legyen $p$ annak a valószínűsége, hogy egy alkatrész legalább 1000 órát üzemel hiba nélkül! Ekkor 
$ p = P (ξ >= 1000) = 1 - F (1000) = e^(- (1000)/(10000)) = e^(- "0,1") approx "0,9" $
 és ebből $1 - p approx "0,1"$.

Ezzel $P ("a berendezés legalább 1000 óráig bírja") =$
$ binom((100), (95)) dot.c p^(95) dot.c ((1 - p))^(5) + binom((100), (96)) dot.c p^(96) dot.c ((1 - p))^(4) + binom((100), (97)) dot.c p^(97) dot.c ((1 - p))^(3) + $

$ binom((100), (98)) dot.c p^(98) dot.c ((1 - p))^(2) + binom((100), (99)) dot.c p^(99) dot.c ((1 - p))^(1) + binom((100), (100)) dot.c p^(100) dot.c ((1 - p))^(0) approx $
 \

$ "0,034" + "0,016" + "0,006" + "0,0016" + "0,00003" + "0,000026" approx "0,0576" $. \
Vagyis a berendezés 0,0576 valószínűséggel üzemel legalább 1000 órát.

#strong[5. feladat] Egy üzemben 2 m hosszú munkadarabokat gyártanak 3 cm szórással. 1000 db elkészítésekor várhatóan hány darab selejt keletkezik, ha a 195 és 205 cm közötti termékeket még elfogadhatónak tekinthetjük? (A munkadarabok mérete normális eloszlásúnak tekinthető.)

#strong[Megoldás:] A feladat szerint egy munkadarab mérete $m = 200$és $σ = 3$ paraméterű normális eloszlású valószínűségi változó, melyet jelöljünk $ξ$-vel. \
Annak valószínűsége, hogy egy elkészült munkadarab hossza 195 és 205 cm közé esik: \

$ P (195 <= ξ <= 205) = P (- 5 <= ξ - 200 <= 5) = P (- (5)/(3) <= (ξ - 200)/(3) <= (5)/(3)) $

Mivel $ξ$ normális eloszlású, ezért ha kivonjuk belőle a várható értékét és elosztjuk a szórásával, akkor standard normális eloszlású valószínűségi változót kapunk. Tehát a fenti valószínűségre írhatjuk, hogy: \

$ Φ ((5)/(3)) - Φ (- (5)/(3)) = Φ ((5)/(3)) - (1 - Φ ((5)/(3))) = 2 dot.c Φ ((5)/(3)) - 1 approx $
$2 dot.c Φ ("1,67") - 1 approx 2 dot.c "0,9525" - 1 approx "0,905"$.

(A $Φ$ függvény értékét természetesen táblázat segítségével határoztuk meg.) \
A kapott eredmény szerint 1000 darabból átlagosan 905 a megadott intervallumba esik, így átlagosan 95 selejtes munkadarab készül.

#strong[6. feladat] Egy búzaföld évi hozama átlagosan 140 mázsa. A feljegyzések szerint átlagosan 8 évente történik meg, hogy a termés meghaladja a 170 mázsát. Hány évente fordul elő 100 mázsánál kevesebb termés?

#strong[Megoldás:] A termés évenkénti eloszlása normálisnak vehető (hiszen az egyes kalászok termésmennyisége független, azonos eloszlású valószínűségi változónak tekinthető, így összegük közel normális eloszlású) $m$ = 140 várható értékkel. Jelöljük $ξ$-vel a valószínűségi változónkat!

$ P (ξ < "170") = P ((ξ - m)/(σ) < (170 - m)/(σ)) = Φ ((170 - m)/(σ)) = Φ ((30)/(σ)) = (7)/(8) = "0,875" $, ugyanis 8 évből 7-szer a termés nem haladja meg a 170 mázsát.

A $Φ$ függvény táblázatából kiolvasható, hogy $Φ ("1,15") approx "0,875"$, így 
$ (30)/(σ) approx "1,15" $, vagyis $σ approx 26$.

Ezzel a keresett valószínűség: $P ("100 mázsánál kevesebb termés") =$
$ P (ξ < 100) = P ((ξ - m)/(σ) < (100 - m)/(σ)) = Φ ((100 - m)/(σ)) = Φ ((100 - 140)/(26)) = $
 \
$Φ (- "1,54") = 1 - Φ ("1,54") approx "0,06"$.

Tehát annak valószínűsége, hogy egy évben 100 mázsánál kevesebb búza terem kb. 0,06; vagyis 
$ (1)/("0,06") approx "16,18" $, tehát kb. 16 évente fordul elő 100 mázsánál kevesebb termés.

#strong[7. feladat] Egy alkatrész élettartama exponenciális eloszlású valószínűségi változó, 5000 óra várható értékkel.

a)

Mi a valószínűsége annak, hogy az alkatrész kevesebb, mint 100 óra múlva meghibásodik?

b)

Feltéve, hogy 4000 óráig működött, mi a valószínűsége, hogy még legalább 6000 óráig működni fog?

#strong[Megoldás:] Exponenciális eloszlású valószínűségi változóról van szó, keressük az eloszlás paraméterét. Mivel 
$ M (ξ) = (1)/(λ) $
 exponenciális eloszlás esetén, ezért 
$ (1)/(λ) = 5000 $, így 
$ λ = (1)/(5000) = "0,0002" $.

Ebből meghatározható a valószínűségi változó sűrűségfüggvénye: $f (x) = "0,0002" dot.c e^(- "0,0002" dot.c t)$, valamint eloszlásfüggvénye: $F (x) = 1 - e^(- "0,0002" dot.c x)$ (nyilván pozitív $x$-ek esetén, egyébként pedig 0).

a)

A esemény jelentse, hogy az alkatrész kevesebb, mint 100 óra múlva meghibásodik.Ekkor $P (A) = P (ξ < 100) = F (100) =$$1 - e^(- "0,0002" dot.c 100) = 1 - e^(- "0,02") approx "0,019"$.

b)

Vezessük be a következő jelöléseket:B: az alkatrész már 4000 óráig működöttC: az alkatrész még legalább 6000 óráig működni fogEkkor $P (C | B)$ a kérdés.Definíció szerint 
$ P (C | B) = (P (C dot.c B))/(P (B)) $.$P (C dot.c B) =$annak a valószínűsége, hogy az alkatrész már 4000 óráig működött és még legalább 6000 óráig működni fog, vagyis annak a valószínűsége, hogy összesen legalább 10 000 óráig működni fog.A fenti esemény valószínűsége így $P (C dot.c B) = P (ξ >= 10000) = 1 - P (ξ < 10000) =$
$ 1 - (1 - e^(- "0,0002" dot.c 10000)) = 1 - (1 - e^(- 2)) = e^(- 2) approx "0,135" $.A B esemény valószínűsége: $P (B) = P (ξ >= 4000) = 1 - P (ξ < 4000) =$$1 - (1 - e^(- "0,8")) = e^(- "0,8") approx "0,449"$.Ezekkel a keresett valószínűség: 
$ P (C | B) = (P (C dot.c B))/(P (B)) = (e^(- 2))/(e^(- "0,8")) = e^(- "1,2") approx "0,301" $.Megjegyzés: Vegyük észre, hogy a kapott érték megegyezik annak valószínűségével, hogy az alkatrész legalább 6000 óráig fog működni.(
$ P (ξ >= 6000) = 1 - P (ξ < 6000) = 1 - 1 - e^(- "0,0002" dot.c 6000) = e^(- "1,2") $
) Tehát annak valószínűsége, hogy feltéve, hogy már 4000 órát működött, még legalább 6000 óráig bírja, megegyezik annak valószínűségével, hogy legalább 6000 óráig működik hiba nélkül. Asz ilyen tulajdonságú eloszlást örökifjú eloszlásnak nevezzük. Mint láttuk, az exponenciális eloszlás örökifjú tulajdonságú.

#strong[8. feladat] Egy normális eloszlású valószínűségi változó várható értéke 10, szórása 3. Határozzuk meg annak valószínűségét, hogy a valószínűségi változó értéke

a)

kisebb, mint 10;

b)

8 és 15 közé esik;

c)

Nagyobb, mint 0.

#strong[Megoldás:] Jelölje $ξ$ a valószínűségi változónkat. Mivel most $m = 10$ és $σ = 3$, ezért nem standard normális eloszlású valószínűségi változóval állunk szemben, vagyis a megoldás során a valószínűségi változót standardizálni kell. Erre azért van szükség, mert a standard normális eloszlás értékei állnak rendelkezésünkre táblázat formájában.

A standardizált valószínűségi változó: 
$ ξ^(times) = (ξ - m)/(σ) $.

a)

A esemény jelentse, hogy a valószínűségi változó értéke kisebb 10-nél.
$ P (A) = P (ξ < 10) = P ((ξ - 10)/(3) < (10 - 10)/(3)) = P ((ξ - 10)/(3) < 0) = $
$P (ξ^(times) < 0) = Φ (0) = "0,5"$

b)

B esemény jelentse, hogy a valószínűségi változó értéke 8 és 15 közé esik.
$ P (B) = P (8 < ξ < 15) = P ((8 - 10)/(3) < (ξ - 10)/(3) < (15 - 10)/(3)) = $

$ P (- (2)/(3) < ξ^(times) < (5)/(3)) = Φ ((5)/(3)) - Φ (- (2)/(3)) = Φ ((5)/(3)) - (1 - Φ ((2)/(3))) = $

$ Φ ((5)/(3)) + Φ ((2)/(3)) - 1 approx "0,9515" + "0,7454" - 1 = "0,6969" $

c)

C esemény jelentse, hogy a valószínűségi változó értéke nagyobb, mint 0.$P (C) = P (ξ > 0) = 1 - P (ξ <= 0) = 1 - [P (ξ < 0) + P (ξ = 0)]$Mivel folytonos eloszlású valószínűségi változóról van szó, ezért annak valószínűsége, hogy egy konkrét értéket felvesz, minden pontban 0. Így $P (ξ = 0) = 0$.Ezzel 
$ P (C) = 1 - P (ξ < 0) = 1 - P ((ξ - 10)/(3) < (0 - 10)/(3)) = $

$ 1 - Φ (- (10)/(3)) = 1 - (1 - Φ ((10)/(3))) = Φ ((10)/(3)) approx "0,9995" $

#strong[9. feladat] Egy város lakosainak magasságáról a következőket tudjuk:

a lakosság 70%-a 180 cm-nél alacsonyabba lakosság 5%-a 190 cm-nél magasabb.

Tételezzük fel, hogy a város lakosainak magasság adatai normális eloszlású valószínűségi változót alkotnak. Határozzuk meg ennek várható értékét és szórását!

#strong[Megoldás:] Jelölje $ξ$ a valószínűségi változót, $m$ a várható értéket, $σ$ pedig a szórást. \
Az első kijelentés szerint: $P (ξ < 180) = "0,7"$ \
A második kijelentés szerint: $P (ξ > 190) = "0,05"$ \
Standardizáljuk $ξ$-t! \

$ P ((ξ - m)/(σ) < (180 - m)/(σ)) = Φ ((180 - m)/(σ)) = "0,7" $. \
Táblázatból visszakeresve 
$ (180 - m)/(σ) $
-ra 0,52 értéket kapjuk.

A második esetben: \
$P (ξ > 190) = 1 - P (ξ <= 190) = 1 - P (ξ < 190)$, hiszen folytonos eloszlású valószínűségi változóról van szó. Standardizálva: \

$ P (ξ > 190) = 1 - P (ξ < 190) = 1 - P ((ξ - m)/(σ) < (190 - m)/(σ)) = "0,05" $. \
Vagyis: 
$ 1 - Φ ((190 - m)/(σ)) = "0,05" $, ebből 
$ Φ ((190 - m)/(σ)) = "0,95" $.

Táblázatból visszakeresve megkapjuk, hogy 
$ (190 - m)/(σ) $
=1,65. \
Így a következő egyenletrendszert kapjuk: \

$ binom(((180 - m)/(σ) = "0,52"), ((190 - m)/(σ) = "1,65")) \} $

Szorozzuk meg mindkét egyenletet $σ$-val, majd a 2. egyenletből vonjuk ki az 1.-t. Így: \

$ binom((10 = "1,13" dot.c σ), (σ = "8,85")) $
 \
$σ$ értékét az első egyenletbe visszahelyettesítve: \

$ binom((180 - m = "0,52" dot.c "8,85"), (m = "175,4")) $

#strong[10. feladat] Egy egyenletes eloszlású valószínűségi változó várható értéke 20, annak valószínűsége, hogy a valószínűségi változó 5-nél kisebb értéket vesz fel: 0,1. Határozzuk meg azt az intervallumot, melyen ezt a valószínűségi változót értelmezzük. Mennyi a valószínűségi változó szórása?

#strong[Megoldás:] Legyen az egyenletes eloszlás értelmezve az \[$a$; $b$\] intervallumon. A várható értéke: 
$ M (ξ) = (a + b)/(2) = 20 $, vagyis $a + b = 40$.

Az 5-nél kisebb érték valószínűsége 0,1. Az egyenletes eloszlás miatt: 
$ (5 - a)/(b - a) = "0,1" $.

Tehát az alábbi egyenletrendszert kaptuk: \

$ binom((a + b = 40), ((5 - a)/(b - a) = "0,1")) \} $

A 2. egyenletet rendezve: \

$ mat(delim: #none, (5 - a = "0,1" dot.c b - "0,1" dot.c a); (50 - 10 dot.c a = b - a); (50 - 9 dot.c a = b)) $

Ezt visszahelyettesítve az 1.-be: \

$ mat(delim: #none, (a + 50 - 9 dot.c a = 40); (50 - 8 dot.c a = 40); (8 dot.c a = 10); (a = (10)/(8) = "1,25")) $

Ebből 
$ b = 50 - 9 dot.c (10)/(8) = (310)/(8) = "38,75" $

Tehát az egyenletes eloszlású $ξ$ valószínűségi változót az $["1,25"; "38,75"]$ intervallumon értelmeztük. \
A valószínűségi változó szórása: 
$ D (ξ) = (b - a)/(sqrt(12)) = ("38,75" - "1,25")/(sqrt(12)) = ("37,5")/(sqrt(12)) approx "10,825" $.

== Ellenőrző feladatok

#strong[1. 4 m hosszú anyagot vásárolunk egy új ruhához. Az anyag hossza mentén bárhol lehet szálhiba, a hiba helye egyenletes eloszlású valószínűségi változó. Mi a valószínűsége, hogy az anyag első 80 cm-e hibátlan?]

#emph[a)]0,4

#emph[b)]0,2

#emph[c)]0,8

#emph[d)]0,32

#emph[Helyes válasz: c)]

#strong[2. Mi a valószínűsége, hogy az előző feladatban vásárolt anyag pontosan a felénél hibás?]

#emph[a)]0

#emph[b)]0,5

#emph[c)]0,2

#emph[d)]0,32

#emph[Helyes válasz: a)]

#strong[3. Egy alkatrész élettartama exponenciális eloszlású valószínűségi változó. Egy ilyen típusú alkatrész átlagosan 500 óra időtartam alatt megy tönkre. Mi a valószínűsége, hogy 800 órát kibír?]

#emph[a)]0,798

#emph[b)]0,202

#emph[c)]0,625

#emph[d)]0,375

#emph[Helyes válasz: b)]

#strong[4. A fenti alkatrész egy újabb változatánál azt tapasztalták, hogy az esetek 70%-ában 800 órát is működik hiba nélkül. Hány óra lehet most az átlagos élettartam?]

#emph[a)]664

#emph[b)]2243

#emph[c)]571

#emph[d)]1867

#emph[Helyes válasz: b)]

#strong[5. Az új alkatrész piacra dobásakor a cég 10 000 Ft kárpótlást ígér, ha az 500 óránál hamarabb tönkre megy. Átlagosan mennyi kárpótlást fizetnek egy termék után?]

#emph[a)]1998 Ft

#emph[b)]2005 Ft

#emph[c)]2006 Ft

#emph[d)]1990 Ft

#emph[Helyes válasz: a)]

#strong[6. Mennyi legyen egy exponenciális eloszlású valószínűségi változó várható értéke ahhoz, hogy a valószínűségi változó értéke az esetek 90 %-ában 1000-nél nagyobb legyen?]

#emph[a)]555

#emph[b)]4343

#emph[c)]9491

#emph[d)]2358

#emph[Helyes válasz: c)]

#strong[7. Egy normális eloszlású valószínűségi változó várható értéke 3, szórása 1. mi a valószínűsége, hogy a valószínűségi változó értéke 4-nél kisebb lesz?]

#emph[a)]0,999

#emph[b)]0,841

#emph[c)]0,773

#emph[d)]0,629

#emph[Helyes válasz: b)]

#strong[8. Mi a valószínűsége, hogy egy 10 várható értékű, 3 szórású normális eloszlású valószínűségi változó értéke 7 és 12 közé esik?]

#emph[a)]0,841

#emph[b)]0,741

#emph[c)]0,600

#emph[d)]0,587

#emph[Helyes válasz: d)]

#strong[9. Egy üzemben 30 dkg töltőtömegű konzervet gyártanak. A töltőtömeg normális eloszlásúnak tekinthető. A termékek 90%-ának töltőtömege 28 és 32 dkg közötti. Mekkora a töltőtömeget leíró valószínűségi változó szórása?]

#emph[a)]1,212

#emph[b)]2,000

#emph[c)]0,351

#emph[d)]0,725

#emph[Helyes válasz: a)]

A leckét befejeztem.
