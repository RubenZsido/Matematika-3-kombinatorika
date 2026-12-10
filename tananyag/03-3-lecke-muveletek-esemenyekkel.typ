// Forrás: lesson2.html — 3. lecke: Műveletek eseményekkel
= 3. lecke: Műveletek eseményekkel

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.1. és 2.2. fejezet

== Elméleti összefoglaló

Véletlen tömegjelenségek megfigyelését kísérletnek nevezzük, a kísérlet egy lehetséges kimenete: az #strong[elemi esemény]. Ezen elemi események összessége az #strong[eseménytér] ($Ω$). Az eseménytér részhalmazait #strong[események]nek nevezzük ($A subset Ω$)

$Ω$: biztos esemény \
$"Ø"$: lehetetlen esemény \
$A subset B$: A bekövetkezése maga után vonja B bekövetkezését

#strong[Műveletek eseményekkel (A és B eseményekre):]

$A + B$: A és B közül legalább az egyik bekövetkezik \
$A dot.c B$: A is és B is bekövetkezik \
$A - B$: A bekövetkezik, de B nem \
$overline(A)$: A nem következik be (az A esemény ellentettje, komplementere) \
Ha $A dot.c B = "Ø"$, akkor A és B egymást kizáró események.

#strong[Műveleti tulajdonságok:]

#{
set text(size: 8pt)
table(
  columns: 2,
  inset: 3.5pt,
  stroke: 0.4pt,
  [$A + B = B + A$ \
$(A + B) + C = A + (B + C)$ \
$A dot.c (B + C) = A dot.c B + A dot.c C$],
  [$A dot.c B = B dot.c A$ \
$(A dot.c B) dot.c C = A dot.c (B dot.c C)$ \
$A + B dot.c C = (A + B) dot.c (A + C)$],
  [$A + A = A$ \
$A + "Ø" = A$ \
$A + Ω = Ω$ \
$A + overline(A) = Ω$],
  [$A dot.c A = A$ \
$A dot.c "Ø" = "Ø"$ \
$A dot.c Ω = A$ \
$A dot.c overline(A) = "Ø"$],
)
}

$A - B = A dot.c overline(B)$

#strong[de Morgan azonosságok:]

$overline((A + B)) = overline(A) dot.c overline(B)$ \
$overline((A dot.c B)) = overline(A) + overline(B)$

Az #strong[eseményalgebra] az $Ω$ eseménytér olyan G részhalmaza, amelyre

1.

ha $A in G$, akkor $overline(A) in G$

2.

ha $A, B in G$, akkor $A + B in G$

3.

ha $A_(1), A_(2),... in G$, akkor $A_(1) + A_(2) + dots.c in G$

== Kidolgozott feladatok

#strong[1. feladat] Kirándulni megyünk a hétvégén. Legyen az A esemény az, hogy esni fog az eső, B pedig, hogy vonattal megyünk. Értelmezzük a következő eseményeket: $A dot.c B$, $overline(A) dot.c overline(B)$, $overline((A + B))$, $overline((A dot.c B))$, $A - B$!

#strong[Megoldás:] \
$A dot.c B$: Esni fog az eső, és vonattal megyünk. \
$overline(A) dot.c overline(B)$: Nem fog esni az eső és nem vonattal megyünk. \
$overline((A + B))$: A de Morgan azonosság szerint $overline((A + B)) = overline(A) dot.c overline(B)$, vagyis ez megegyezik az előzővel. \
$overline((A dot.c B))$: A de Morgan azonosság szerint $overline((A dot.c B)) = overline(A) + overline(B)$, vagyis a nem fog esni az eső és a nem vonattal megyünk események közül legalább az egyik bekövetkezik. (Tipikus hibás válasz: nem fog esni az eső és nem vonattal megyünk.) \
$A - B$: $A - B = A dot.c overline(B)$, vagyis esni fog, de nem vonattal megyünk.

#strong[2. feladat] Kockával dobunk kétszer egymás után. Jelentse A azt az eseményt, hogy az első dobás eredménye páros, B pedig azt, hogy a második páros. Fejezzük ki A és B segítségével az alábbiakat:

a)

a dobott számok összege páros

b)

a dobott számok szorzata páros

c)

a dobott számok különbsége páratlan

d)

a dobott számok szorzata páratlan

e)

a dobott számok összege páratlan

#strong[Megoldás:]

a)

A dobott számok összege úgy lehet páros, ha vagy mindkettő páros ($A dot.c B$), vagy mindkettő páratlan ($overline(A) dot.c overline(B)$), tehát az összeg páros: $A dot.c B + overline(A) dot.c overline(B)$.

b)

A szorzat úgy lehet páros, ha valamelyik tényező páros: $A + B$.

c)

A különbség úgy lehet páratlan, ha az egyik páros, a másik pedig páratlan. Az első páros, a második páratlan: $A dot.c overline(B)$; az első páratlan, a második páros: $overline(A) dot.c B$. A kettő közül valamelyiknek teljesülnie kell ahhoz, hogy a különbség páratlan legyen, tehát: $A dot.c overline(B) + overline(A) dot.c B$.

d)

A szorzat akkor lesz páratlan, ha mindkettő páratlan, tehát: $overline(A) dot.c overline(B)$.

e)

Az összeg akkor lesz páratlan, ha egyik páros, a másik páratlan, tehát ugyanúgy, mint a c) pontban: $A dot.c overline(B) + overline(A) dot.c B$.Másképpen: ez az a) feladat ellentettje, vagyis $overline((A dot.c B + overline(A) dot.c overline(B)))$. A de Morgan azonosság alapján:
$ overline((A dot.c B + overline(A) dot.c overline(B))) = overline((A dot.c B)) dot.c overline((overline(A) dot.c overline(B))) = (overline(A) + overline(B)) dot.c (A + B) = A dot.c overline(A) + overline(A) dot.c B + overline(B) dot.c A + overline(B) dot.c B = overline(A) dot.c B + overline(B) dot.c A $, mivel $A dot.c overline(A)$ és $B dot.c overline(B)$ lehetetlen esemény.

#strong[3. feladat] Igazoljuk, hogy tetszőleges A, B, C eseményekre: $(A - C) dot.c (B - C) = A dot.c B - C$!

#strong[Megoldás:] Alakítsuk át mindkét oldalt!

Bal oldal: 
$ (A - C) dot.c (B - C) = (A dot.c overline(C)) dot.c (B dot.c overline(C)) = A dot.c B dot.c overline(C) $
 \
Jobb oldal: $A dot.c B - C = A dot.c B dot.c overline(C)$ \
Azonos átalakításokkal mindkét oldalra ugyanazt az eredményt kaptuk, tehát ezzel igazoltuk az egyenlőséget.

#strong[4. feladat] Igazoljuk, hogy tetszőleges A, B, C, D eseményekre:
$ overline((A dot.c B + C dot.c D)) = (overline(A) + overline(B)) dot.c (overline(C) + overline(D)) $
!

#strong[Megoldás:] A baloldalt a de Morgan azonosság felhasználásával átalakítjuk: 
$ overline((A dot.c B + C dot.c D)) = overline((A dot.c B)) dot.c overline((C dot.c D)) = (overline(A) + overline(B)) dot.c (overline(C) + overline(D)) $. Ezzel igazoltuk az egyenlőséget.

#strong[5. feladat] Igazoljuk, hogy tetszőleges A, B, eseményekre: 
$ (A + B) dot.c (A + overline(B)) dot.c (overline(A) + B) dot.c (overline(A) + overline(B)) = "Ø" $
!

#strong[Megoldás:] \

$ (A dot.c A + A dot.c overline(B) + A dot.c B + B dot.c overline(B)) dot.c (overline(A) dot.c overline(A) + overline(A) dot.c overline(B) + overline(A) dot.c B + B dot.c overline(B)) = $

$ (A + A dot.c (overline(B) + B) + "Ø") dot.c (overline(A) + overline(A) dot.c (overline(B) + B) + "Ø") = $
$(A + A) dot.c (overline(A) + overline(A)) = A dot.c overline(A) = "Ø"$ \
Ezzel az egyenlőséget igazoltuk.

#strong[6. feladat] Egy irodában több telefon is van. Tekintsük a következő eseményeket: \
#emph[A:] minden készlék jó; \
#emph[B:] van rossz készülék. \
Értelmezzük az alábbi eseményeket:

a)

$A + B$

b)

$A dot.c B$

c)

$overline(A)$

d)

$overline(B)$

#strong[Megoldás:]

a)

Definíció szerint az $A + B$ esemény jelentése az, hogy A és B közül legalább az egyik bekövetkezik. Mivel a "minden készülék jó" és a "van rossz készülék" események közül az egyik mindig fennáll, ezért $A + B = Ω$ (biztos esemény).

b)

$A dot.c B$ jelentése: A és B közül mindegyik bekövetkezik. Vagyis itt annak kellene teljesülni, hogy egyrészt minden készülék jó, másrészt van rossz készülék is. E kettő természetesen kizárja egymást, így $A dot.c B = "Ø"$.

c)

$overline(A)$ az az esemény, ami akkor következik be, amikor A nem következik be. Vigyázzunk a "minden készülék jó" esemény ellentettje (komplementere) nem a "minden készlék rossz" esemény, hanem a "van rossz készülék" esemény lesz. (Gondoljunk bele $overline(A)$ jelentésébe!) Így $overline(A) = B$.

d)

$overline(B)$ jelentése: nem következik be a "van rossz készülék" esemény. Ezek szerint nincs rossz készülék, vagyis minden készülék jó. Tehát most $overline(B) = A$.

#strong[7. feladat] Egy pénzérmét háromszor egymás után feldobunk. Tekintsük a következő eseményeket: \
#emph[A:] csak fejet dobunk; \
#emph[B:] egy fej és két írás lesz; \
#emph[C:] két fej és egy írás lesz. \
Fejezzük ki $A$, $B$ és $C$ esemény segítségével a "csak írás lesz" eseményt!

#strong[Megoldás:] Vezessük be a következő jelölést: \
#emph[D:] csak írást dobunk. \
Tipikus rossz megoldás:

#emph[A:] csak fejet dobunk, tehát $overline(A)$: csak írást dobunk.

Az $A$ esemény ellentettje (komplementere) az az esemény, amely akkor következik be, ha $A$ nem következik be.

Mikor fordul elő, hogy nem következik be a "csak fejet dobunk"? \
Ha mindhárom dobás eredménye írás, vagy két írás - egy fej, vagy két fej - egy írás dobásunk van. Vagyis $overline(A) = D + B + C = D + (B + C)$. \
Ebből, mivel $A$, $D$, $B$, $C$ egymást kizáró események: $D = overline(A) - (B + C)$. (Vagyis azokból az eseményekből, ahol nem teljesül, hogy csak fejet dobunk, elhagyjuk azokat, amikor egy fej - két írást, illetve két fej - egy írást dobunk. Marad a csak írást dobunk esemény.

#strong[8. feladat] Igazoljuk, hogy tetszőleges $A$, $B$ eseményekre $A - (A - B) = B - (B - A)$!

#strong[Megoldás:] Használjuk az alábbi összefüggést (lásd elméleti összefoglaló): $A - B = A dot.c overline(B)$. \
Ezzel az egyenlőség bal oldala: $A - A dot.c overline(B)$.

Hasonló elven átalakítható az egyenlőség jobb oldala is, csak most $A$ és $B$ szerepe felcserélődik: $B - (B - A) = B - B dot.c overline(A)$.

Ezzel az egyenlőség: $A - A dot.c overline(B) = B - B dot.c overline(A)$.

Mindkét oldalon különbség áll, alakítsuk az oldalakat a már felhasznált azonosság ismételt alkalmazásával: \
$A - A dot.c overline(B) = A dot.c overline((A dot.c overline(B)))$ \
$B - B dot.c overline(A) = B dot.c overline((B dot.c overline(A)))$

Használjuk fel a de Morgan azonosságokat: \

$ overline((A dot.c overline(B))) = overline(A) + overline((overline(B))) = overline(A) + B $
 \

$ overline((B dot.c overline(A))) = overline(B) + overline((overline(A))) = overline(B) + A $

Ezzel az egyenlőség: \
$A dot.c (overline(A) + B) = B dot.c (overline(B) + A)$ \
$A dot.c overline(A) + A dot.c B = B dot.c overline(B) + B dot.c A$ \
Mivel $A dot.c overline(A) = "Ø"$, illetve $B dot.c overline(B) = "Ø"$, továbbá $A dot.c B = B dot.c A$, ezért a két oldal megegyezik.

A bizonyítás során csak ekvivalens átalakításokat végeztünk, ezért az eredeti egyenlőség is fennáll, tehát az állítást igazoltuk.

== Ellenőrző feladatok

#strong[1. Egy szervizbe három készüléket visznek. Jelentse $B_(1)$ azt, hogy az első javíthatatlan; $B_(2)$ azt, hogy a második; $B_(3)$ pedig azt, hogy a harmadik. Mit jelent $B_(1) dot.c B_(2) dot.c B_(3)$?]

#emph[a)]Mindhárom javíthatatlan.

#emph[b)]Van köztük javíthatatlan.

#emph[c)]Nincs köztük javíthatatlan.

#emph[d)]Mindhárom készlék jó.

#emph[Helyes válasz: a)]

#strong[2. Mit jelent $overline((B_(1))) dot.c B_(2) dot.c B_(3)$?]

#emph[a)]Legalább egy javíthatatlan.

#emph[b)]Legalább az 1. javítható.

#emph[c)]Az 1. javítható, a másik kettő nem.

#emph[d)]Legalább egy javítható.

#emph[Helyes válasz: c)]

#strong[3. Fejezzük ki a következőt: az 1. és a 2. javítható, a harmadik nem!]

#emph[a)]$B_(1) + B_(2) + overline((B_(3)))$

#emph[b)]$overline((B_(1) dot.c B_(2))) + B_(3)$

#emph[c)]$overline((B_(1))) + overline((B_(2))) + B_(3)$

#emph[d)]$overline((B_(1))) dot.c overline((B_(2))) dot.c B_(3)$

#emph[Helyes válasz: d)]

#strong[4. Fejezzük ki a következőt: van köztük javítható!]

#emph[a)]$overline((B_(1))) dot.c overline((B_(2))) dot.c overline((B_(3)))$

#emph[b)]$B_(1) + B_(2) + B_(3)$

#emph[c)]$overline((B_(1))) + overline((B_(2))) + overline((B_(3)))$

#emph[d)]$overline((B_(1) + B_(2) + B_(3)))$

#emph[Helyes válasz: c)]

#strong[5. Mit jelent a 
$ (overline((B_(1))) + B_(1)) dot.c (overline((B_(2))) + B_(2)) dot.c B_(3) $
 esemény?]

#emph[a)]A 3. javíthatatlan.

#emph[b)]Lehetetlen esemény.

#emph[c)]Biztos esemény.

#emph[d)]Az első kettő javítható.

#emph[Helyes válasz: a)]

#strong[6. Mit jelent a $overline((B_(1))) dot.c (B_(2) + B_(3))$ esemény?]

#emph[a)]Csak az 1. javítható.

#emph[b)]A 2. és a 3. javíthatatlan.

#emph[c)]Az 1. javítható, de a 2. és a 3. közül legalább az egyik nem.

#emph[d)]Az 1. javítható, de a 2. és a 3. közül az egyik nem.

#emph[Helyes válasz: c)]

#strong[7. Írjuk fel a biztos eseményt $B_(1)$, $B_(2)$ és $B_(3)$ segítségével!]

#emph[a)]
$ (B_(1) + overline((B_(1)))) dot.c (B_(2) + overline((B_(2)))) dot.c (B_(3) + overline((B_(3)))) $

#emph[b)]
$ B_(1) dot.c overline((B_(1))) dot.c B_(2) dot.c overline((B_(2))) dot.c B_(3) dot.c overline((B_(3))) $

#emph[c)]
$ B_(1) dot.c overline((B_(1))) + B_(2) dot.c overline((B_(2))) + B_(3) dot.c overline((B_(3))) $

#emph[d)]Nem lehet felírni a biztos eseményt.

#emph[Helyes válasz: a)]

#strong[8. A felsoroltak közül melyik jelent lehetetlen eseményt?]

#emph[a)]
$ B_(1) + overline((B_(1))) + B_(2) + overline((B_(2))) + B_(3) + overline((B_(3))) $

#emph[b)]
$ overline((B_(1))) dot.c B_(2) + overline((B_(2))) dot.c B_(3) + overline((B_(3))) dot.c B_(1) $

#emph[c)]$overline((B_(1) dot.c B_(2) dot.c B_(3)))$

#emph[d)]
$ B_(1) dot.c overline((B_(1))) + B_(2) dot.c overline((B_(2))) + B_(3) dot.c overline((B_(3))) $

#emph[Helyes válasz: d)]

A leckét befejeztem.
