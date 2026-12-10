// Forrás: lesson3.html — 4. lecke: Valószínűségek meghatározása
= 4. lecke: Valószínűségek meghatározása

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.3. és 2.4. fejezet

== Elméleti összefoglaló

A valószínűség-számítás axiómái a következők:

1.

Az adott $Ω$ eseménytér minden egyes$A$ eseményéhez tartozik egy $0$ és $1$ közé eső $P (A)$ szám, azaz $0 <= P (A) <= 1$, amelyet az $A$ esemény valószínűségének (valószínűségimértékének) nevezünk.

2.

A biztos esemény valószínűsége $1$, azaz $P (Ω) = 1$.

3.

Az egymást páronként kizáró események összegének valószínűsége az egyes események valószínűségének összegével egyenlő, azaz ha az $A_(1), A_(2), dots.c, A_(i), dots.c$ események esetén$A_(j) dot.c A_(k) = emptyset$ ha $j!= k$, akkor 
$ P (sum_(i) A_(i)) = sum_(i) P (A_(i)) $. (Ezt a tulajdonságot $σ$-additivitásnak nevezzük.)

Az $A$ esemény ellentettjének valószínűsége $P (overline(A)) = 1 - P (A)$.

Események egy összességét #strong[teljes] #strong[eseményrendszer]nek nevezzük, ha az események páronként kizárják egymást és az összegük a biztos esemény, azaz az $A_(1), A_(2), dots.c, A_(n)$ események teljes eseményrendszert alkotnak, ha $A_(i) dot.c A_(j) = emptyset$ (ha $i!= j$) és $A_(1) + A_(2) + dots.c + A_(n) = Ω$.

Ha az $A_(1), A_(2), dots.c, A_(n)$ események teljes eseményrendszert alkotnak, akkor a valószínűségük összege 1, vagyis $P (A_(1)) + P (A_(2)) + dots.c + P (A_(n)) = 1$.

Az $A$ és $B$ események $B - A$ különbségének valószínűsége $P (B - A) = P (B) - P (A dot.c B)$.

Ha $A subset B$, akkor $P (B - A) = P (B) - P (A)$.

Az $A$ és $B$ események összegének valószínűsége $P (A + B) = P (A) + P (B) - P (A dot.c B)$.

== Kidolgozott feladatok

#strong[1. feladat] Legyen $A$ esemény valószínűsége 0,7, a $B$ esemény valószínűsége 0,5, az együttes bekövetkezés valószínűsége pedig 0,3. Határozzuk meg az alábbiakat:

a)

$P (overline(A)) =?$

b)

$P (A + B) =?$

c)

$P (A - B) =?$

d)

$P (B - A) =?$

e)

$P (overline(A) + overline(B)) =?$

f)

$P (overline(A) + B) =?$

g)

$P (A dot.c overline(B)) =?$

#strong[Megoldás:] A megoldás során az elméleti összefoglalóban leírtakat fogjuk alkalmazni.

a)

$P (overline(A)) = 1 - P (A) = 1 - "0,7" = "0,3"$

b)

$ P (A + B) = P (A) + P (B) - P (A dot.c B) = "0,7" + "0,5" - "0,3" = "0,9" $

c)

$P (A - B) = P (A) - P (A dot.c B) = "0,7" - "0,3" = "0,4"$

d)

$P (B - A) = P (B) - P (A dot.c B) = "0,5" - "0,3" = "0,2"$

e)

használjuk fel az előző leckében megismert de Morgan-féle összefüggést: $overline(A) + overline(B) = overline((A dot.c B))$, továbbá alkalmazzuk az a) kérdésben felhasznált tételt: 
$ P (overline(A) + overline(B)) = P (overline((A dot.c B))) = 1 - P (A dot.c B) = 1 - "0,3" = "0,7" $

f)

A megoldás menete ugyanaz, mint a b) pontban, csak A helyett $overline(A)$-t kell írni:
$ P (overline(A) + B) = P (overline(A)) + P (B) - P (overline(A) dot.c B) $. Az a) pont alapján $P (overline(A)) = "0,3"$, $P (B)$ értéke ismert: 0,5, már csak $P (overline(A) dot.c B)$-t kell meghatározni. Ehhez írjuk fel a B eseményt egy kicsit másképp (lásd előző lecke). 
$ B = Ω dot.c B = (A + overline(A)) dot.c B = A dot.c B + overline(A) dot.c B $
Vagyis a B esemény valószínűsége: $P (B) = P (A dot.c B + overline(A) dot.c B)$.Ebből 
$ P (overline(A) dot.c B) = P (B) - P (A dot.c B) = "0,5" - "0,3" = "0,2" $
Másképp is megkaphatjuk ezt az eredményt: $overline(A) dot.c B = B - A$, vagyis $P (overline(A) dot.c B) = P (B - A) = "0,2"$, mint láttuk a d) pontban. Vagyis a kérdéses valószínűség: 
$ P (overline(A) + B) = P (overline(A)) + P (B) - P (overline(A) dot.c B) = "0,3" + "0,5" - "0,2" = "0,6" $.

g)

Az f) pont alapján ez már egyszerű:$P (A dot.c overline(B)) = P (A - B) = P (A) - P (A dot.c B) = "0,4"$ (lásd c) pont)

#strong[2. feladat] Legyen $B subset A$, és $P (A) = "0,6"$, $P (B) = "0,1"$. Határozzuk meg az alábbiakat:

a)

$P (A dot.c B) =?$

b)

$P (A + B) =?$

c)

$P (A - B) =?$

d)

$P (B - A) =?$

#strong[Megoldás:]

a)

Mivel $B subset A$, ezért az $A dot.c B$ esemény valószínűsége maga a B esemény lesz. Így $P (A dot.c B) = P (B) = "0,1"$.

b)

Az előzőhöz hasonlóan, mivel $B subset A$, ezért $P (A + B) = P (A)$, így $P (A + B) = "0,6"$.

c)

$P (A - B) = P (A) - P (A dot.c B) = "0,6" - "0,1" = "0,5"$

d)

$P (B - A) = P (B) - P (A dot.c B) = "0,1" - "0,1" = 0$Másképp: $B - A$ az az esemény, amikor B bekövetkezik, de A nem. Mivel tudjuk, hogy $B subset A$, ezért ha B bekövetkezik, akkor A is. Vagyis az az esemény, amikor B bekövetkezik, de A nem, a lehetetlen esemény, amelynek valószínűsége 0.

== Ellenőrző kérdések

#strong[1. Legyen $A subset B$, $P (B) = "0,7"$ és $P (A) = "0,2"$. Ekkor $P (A + B) =?$]

#emph[a)]0,9

#emph[b)]0,5

#emph[c)]0,7

#emph[d)]0,2

#emph[Helyes válasz: c)]

#strong[2. Legyen $A subset B$, $P (B) = "0,8"$ és $P (A) = "0,5"$. Ekkor $P (B - A) =?$]

#emph[a)]0,8

#emph[b)]0,5

#emph[c)]0,3

#emph[d)]0,2

#emph[Helyes válasz: c)]

#strong[3. Legyen az $A$ esemény valószínűsége 0,6, a $B$ esemény valószínűsége 0,4, az együttes bekövetkezés valószínűsége pedig 0,2. Ekkor $P (A + B) =?$]

#emph[a)]0,96

#emph[b)]1

#emph[c)]0,6

#emph[d)]0,8

#emph[Helyes válasz: d)]

#strong[4. Legyen az $A$ esemény valószínűsége 0,7, a $B$ esemény valószínűsége 0,7, az együttes bekövetkezés valószínűsége pedig 0,6. Ekkor $P (A + overline(B)) =?$]

#emph[a)]0,8

#emph[b)]0,9

#emph[c)]0,7

#emph[d)]0,6

#emph[Helyes válasz: b)]

#strong[5. Legyen $A subset B$, $P (B) = "0,7"$ és $P (A) = "0,3"$. Ekkor $P (overline((A dot.c B))) =?$]

#emph[a)]0,21

#emph[b)]0,3

#emph[c)]0,7

#emph[d)]0,79

#emph[Helyes válasz: c)]

#strong[6. Legyen az $A$ esemény valószínűsége 0,2, a $B$ esemény valószínűsége 0,6, és teljesüljön, hogy $A dot.c B = "Ø"$. Ekkor $P (overline(B) - A) =?$]

#emph[a)]0,4

#emph[b)]0,16

#emph[c)]0,24

#emph[d)]0,2

#emph[Helyes válasz: d)]

#strong[7. Legyen $P (A) + P (B) = 1$. Ekkor...]

#emph[a)]az A és B események egymást kizáróak.

#emph[b)]az A és B események összege a biztos esemény.

#emph[c)]az A és B események szorzata a lehetetlen esemény.

#emph[d)]a fentiek közül egyik sem feltétlenül igaz.

#emph[Helyes válasz: d)]

#strong[8. Legyen $A + B = Ω$. Ekkor biztosan igaz, hogy]

#emph[a)]$P (A) + P (B) = 1$

#emph[b)]$P (A dot.c B) = 0$

#emph[c)]$P (A + B) = 1$

#emph[d)]$P (overline((A dot.c B))) = 1$

#emph[Helyes válasz: c)]

#strong[9. Ha az $A$ és $B$ eseményekre $P (A - B) = P (B - A)$, akkor biztosan igaz, hogy...]

#emph[a)]$A = B$

#emph[b)]$A dot.c B = "Ø"$

#emph[c)]$P (A + B) = 1$

#emph[d)]$P (A) = P (B)$

#emph[Helyes válasz: d)]

#strong[10. Ha az $A$, $B$, $C$ események teljes eseményrendszert alkotnak, akkor...]

#emph[a)]$P (A + B) = P (A + C) = P (B + C)$

#emph[b)]$P (A) = P (B) = P (C)$

#emph[c)]$P (A + B + C) = P (A) + P (B) + P (C) = 1$

#emph[d)]$P (A dot.c B dot.c C) = P (A) dot.c P (B) dot.c P (C) = 1$

#emph[Helyes válasz: c)]

A leckét befejeztem.
