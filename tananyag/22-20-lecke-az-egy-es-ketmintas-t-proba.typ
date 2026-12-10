// Forrás: lesson22.html — 20. lecke: Az egy- és kétmintás t-próba
= 20. lecke: Az egy- és kétmintás t-próba

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 3.6.4., és 3.6.5. fejezet

== Elméleti összefoglaló

#strong[Az egymintás]#emph[#strong[t]]#strong[-próba]

#strong[Alkalmazása:] Ismeretlen $D (ξ) = σ$ szórású és ismeretlen $M (ξ) = m$ várható értékű normális eloszlású $ξ$ valószínűségi változó várható értékére vonatkozó $m_(0)$hipotézis helyességének ellenőrzése.

#strong[A próba statisztika:] 
$ (hat(t))_(n - 1) = ((hat(m))_(n) - m)/(((hat(s))_(n))/(sqrt(n))) $, ahol $n$a minta elemszáma.

#strong[Eloszlása:]A $(hat(t))_(n - 1)$ (#emph[n-]1) szabadságfokú Student-eloszlású valószínűségi változó.

#strong[Megjegyzés.] Általában csak kis minta elemszám esetén használjuk, mivel nagy elemszámú minta esetén az eloszlása közelítőleg standard normális eloszlású és az $u$próba megfelelő alakjával helyettesíthető.

#strong[A kétmintás]#emph[#strong[t]]#strong[-próba]

#strong[Alkalmazása:] Ismeretlen $D (ξ) = σ_(1)$ és $D (η) = σ_(2)$, de megegyező $σ = σ_(1) = σ_(2)$ szórású és ismeretlen $M (ξ) = m_(1)$és $M (η) = m_(2)$ várható értékű normális eloszlású $ξ$ és $η$ valószínűségi változók várható értékének különbségére vonatkozó $m_(0) = m_("0,1") - m_("0,2")$ hipotézis helyességének ellenőrzése.

#strong[A próba statisztika:]
$ (hat(t))_((n_(1) + n_(2) - 2)) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(sqrt(((n_(1) - 1) dot.c (hat(s))_(n_(1))^(2) + (n_(2) - 1) dot.c (hat(s))_(n_(2))^(2))/(n_(1) + n_(2) - 2))) dot.c (1)/(sqrt((1)/(n_(1)) + (1)/(n_(2)))) $, ahol $n_(1)$ a $ξ$-re, $n_(2)$ pedig az $η$-ra vonatkozó független minta elemszáma.

#strong[Eloszlása:] A $(hat(t))_((n_(1) + n_(2) - 2))$ $(n_(1) + n_(2) - 2)$-szabadságfokú Student-eloszlású valószínűségi változó.

#strong[Megjegyzés:] Általában csak kis minta elemszám esetén használjuk, mivel nagy elemszámú minta esetén az eloszlása közelítőleg standard normális eloszlású és az $u$próba megfelelő alakjával helyettesíthető.

== Kidolgozott feladatok

#strong[1. feladat] Egy bizonyos típusú csavar tömege normális eloszlást követ, de sem a szórást, sem a várható értéket nem ismerjük. Egy 10 elemű mintát vizsgálva a csavarok tömegére az alábbiakat kaptuk (g): 12,01; 12,03; 11,95; 12,1; 11,9; 11,96; 12,12; 11,16; 11,87; 12,22. Igaz-e 95%-os szignifikanciaszinten, hogy a csavarok tömegének várható értéke 12 g?

#strong[Megoldás:] Kis elemszámú, normális eloszlásból származó minta áll rendelkezésünkre, várható értékét vizsgáljuk, tehát jogosan alkalmazzuk a t-próbát. \
nullhipotézis: $("H")_("0"): m = 12 "g"$ \
ellenhipotézis: $("H")_("1"): m!= 12 "g"$ \
Az egyenlőséggel megfogalmazott nullhipotézis miatt kétoldali próbát alkalmazunk. A minta elemszáma $n = 10$, ezért a 
$ (hat(t))_(n - 1) = ((hat(m))_(n) - m)/(((hat(s))_(n))/(sqrt(n))) $
 próbastatisztika $n - 1 = 9$ szabadsági fogú Student ($t$) eloszlású. \
Tudjuk, hogy $P (t_(1) < hat(t) < t_(2)) = "0,95"$; $P (hat(t) < t_(1)) = "0,025"$ és $P (t_(2) < hat(t)) = "0,025"$. A Student-eloszlás táblázatát felhasználva $t_(1)$ és $t_(2)$ értéke meghatározható. Jelöljük a k-szabadsági fokú Student eloszlású valószínűségi változó eloszlásfüggvényét $T_(k) (x)$-szel. Ekkor mivel $P (t_(2) < hat(t)) = "0,025"$, ezért $P (hat(t) < t_(2)) = "0,975"$. Tehát $T_(9) (t_(2)) = "0,975"$, ebből $t_(2) = "2,2622"$ adódik, a szimmetria miatt pedig $t_(1) = - "2,2622"$. \
Tehát az elfogadási tartomány: $(- "2,2622"; "2,2622")$. \
Az elutasítási tartomány: $(- infinity; - "2,2622")$ és $("2,2622"; infinity)$. \
A megadott minta jellemzői: \
$(hat(m))_(n) = "11,932"$ \
$(hat(s))_(n) = "0,2914"$ \
$n = 10$ \
A próbastatisztika helyettesítési értéke: \

$ (hat(t))_(n - 1) = ((hat(m))_(n) - m)/(((hat(s))_(n))/(sqrt(n))) = ("11,932" - 12)/(("0,2914")/(sqrt(10))) = - "0,7379" $
 \
Mivel a kapott érték az elfogadási tartományba esik, ezért a hipotézist elfogadjuk.

#strong[2. feladat] Egy iskola egyik évfolyamán a tanulók magassága normális eloszlást követ. 16 tanuló magasságát megmérve azt tapasztaljuk, hogy az átlagmagasságuk 165,2 cm, a korrigált tapasztalati szórás pedig 6,3 cm. Igaz-e 98%-os szignifikanciaszinten, hogy a tanulók magasságának várható értéke legalább 166 cm?

#strong[Megoldás:] Normális eloszlásból származó, kis elemszámú, ismeretlen szórású mintát vizsgálunk, tehát alkalmazhatjuk a t-próbát. \
nullhipotézis: $("H")_("0"): m >= 166 "cm"$ \
ellenhipotézis: $("H")_("1"): m < 166 "cm"$ \
Az egyenlőtlenséggel megadott nullhipotézis miatt egyoldali próbát alkalmazunk. Mivel a minta elemszáma $n = 16$, ezért a próbastatisztika $n - 1 = 15$ szabadsági fokú Student (t) eloszlású. \
A $P (hat(t) < t_(1)) = "0,02"$ és $P (hat(t) > t_(1)) = "0,98"$ kifejezésekből $t_(1)$-et meghatározhatjuk. A szimmetria miatt $P (hat(t) > t_(1)) = P (hat(t) < - t_(1)) = "0,98"$, vagyis $T_(15) (- t_(1)) = "0,98"$. Táblázatból visszakeresve azt kapjuk, hogy $- t_(1) = "2,2485"$, így $t_(1) = - "2,2485"$. \
Az elutasítási tartomány: $(- infinity; - "2,2485")$. \
Az elfogadási tartomány: $(- "2,2485"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ (hat(t))_(n - 1) = ((hat(m))_(n) - m)/(((hat(s))_(n))/(sqrt(n))) = ("165,2" - 166)/(("6,3")/(sqrt(16))) = - "0,5079" $
 \
Mivel a kapott érték az elfogadási tartományba esik, ezért a hipotézist elfogadjuk.

#strong[3. feladat] Egy fagylaltárus által kiadott gombócok tömegét vizsgáltuk, és a következő eredményeket kaptuk (dkg): 4,1; 4,6; 4,5; 3,9; 4,2; 4,5; 3,8; 4,3. Tételezzük fel, hogy a gombócok tömege normális eloszlást követ. Igaz-e 95%-os szignifikanciaszinten, hogy a tömeg várható értéke kevesebb, mint 4 dkg?

#strong[Megoldás:] Kis elemszámú, normális eloszlásból származó minta alapján akarunk dönteni a várható értékről, tehát alkalmazhatjuk a t-próbát. \
nullhipotézis: $("H")_("0"): m >= 4 "dkg"$ \
ellenhipotézis: $("H")_("1"): m < 4 "dkg"$ \
Az egyenlőtlenséggel megfogalmazott nullhipotézis miatt egyoldali próbát alkalmazunk. \
A $P (hat(t) < t_(1)) = "0,95"$ és $P (hat(t) > t_(1)) = "0,05"$ kifejezésekből $t_(1)$ értéke meghatározható. Mivel a minta elemszáma $n = 8$, ezért $hat(t)$ eloszlása $n - 1 = 7$ szabadsági fokú Student (t) eloszlás. Így $P (hat(t) < t_(1)) = "0,95"$-ből $T_(7) (t_(1)) = "0,95"$. Táblázatból visszakeresve $t_(1) = "1,8946"$ adódik. \
Tehát az elfogadási tartomány: $(- infinity; "1,8946")$. \
Az elutasítási tartomány: $("1,8946"; infinity)$. \
A feladatban szereplő minta jellemzői: \
$(hat(m))_(n) = "4,2375"$ \
$(hat(s))_(n) = "0,2924"$ \
$n = 8$ \
A próbastatisztika helyettesítési értéke: \

$ (hat(t))_(n - 1) = ((hat(m))_(n) - m)/(((hat(s))_(n))/(sqrt(n))) = ("4,2375" - 4)/(("0,2924")/(sqrt(8))) = "2,2973" $
 \
A kapott érték az elutasítási tartományba esik, ezért a hipotézist nem fogadjuk el az adott szignifikanciaszinten.

#strong[4. feladat] Egy termék hossza névlegesen 10 mm. Ellenőrzésképp 12 mérést végeztek. A kapott eredmények 10,2; 9,4; 10,1; 9,8; 10,4; 10,0; 10,2; 9,6; 11,1; 10,8; 10,3; 10,4. Tételezzük fel, hogy a termék hossza normális eloszlást követ. Igaz-e 98%-os szignifikanciaszinten, hogy a hossz várható értéke 10 mm?

#strong[Megoldás:] Most is jogos a t-próba alkalmazása, akárcsak az előző esetekben. \
nullhipotézis: $("H")_("0"): m = 10 "mm"$ \
ellenhipotézis: $("H")_("1"): m!= 10 "mm"$ \
Az egyenlőséggel megfogalmazott nullhipotézis miatt kétoldali próbát alkalmazunk. \
A $P (t_(1) < hat(t) < t_(2)) = "0,98"$; $P (hat(t) < t_(1)) = "0,01"$ és $P (t_(2) < hat(t)) = "0,01"$ egyenlőségekből $t_(1)$ és $t_(2)$ értéke meghatározható. \
Mivel $P (t_(2) < hat(t)) = "0,01"$, ezért $P (hat(t) < t_(2)) = "0,99"$. A minta elemszáma $n = 12$, ezért $hat(t)$ eloszlása $n - 1 = 11$ szabadsági fokú Student (t) eloszlás. Így $T_(11) (t_(2)) = "0,99"$. Ebből $t_(2) = "2,7181"$ adódik, a szimmetria miatt pedig $t_(1) = - "2,7181"$. \
Tehát az elfogadási tartomány: $(- "2,7181"; "2,7181")$. \
Az elutasítási tartomány: $(- infinity; - "2,7181")$ és $("2,7181"; infinity)$. \
A feladatban szereplő minta jellemzői: \
$(hat(m))_(n) = "10,1916"$ \
$(hat(s))_(n) = "0,4738"$ \
$n = 12$ \
A próbastatisztika helyettesítési értéke: \

$ (hat(t))_(n - 1) = ((hat(m))_(n) - m)/(((hat(s))_(n))/(sqrt(n))) = ("10,1916" - 10)/(("0,4738")/(sqrt(12))) = "1,4008" $
 \
A kapott érték az elfogadási tartományba esik, ezért a hipotézist elfogadjuk.

#strong[5. feladat] Két különböző (A és B) gyár által készített, ugyanolyan célt szolgáló termékek tömegét vizsgáltuk. A kapott eredmények (g): \

$ mat(delim: #none, (A:), ("8,2"), ("8,1"), ("8,8"), ("8,4"), ("8,4"), ("8,0"), ("8,5"), ("8,9"), ("8,6"); (B:), ("8,6"), ("8,3"), ("8,9"), ("8,2"), ("8,9"), ("8,1"), ("8,9"), (-), (-)) $
 \
Tételezzük fel, hogy a termékek hossza mindkét esetben normális eloszlású, a szórás pedig mindkét esetben azonos. Igaz-e 95%-os szignifikanciaszinten, hogy a két gyár által készített termékek tömegének várható értéke egyenlő?

#strong[Megoldás:] Két kis elemszámú, azonos szórású normális eloszlásból származó minta alapján hasonlítjuk össze a két sokaság várható értékét, tehát alkalmazhatjuk a kétmintás t-próbát. \
nullhipotézis: $("H")_("0"): m_(1) = m_(2)$ (azaz $m = m_(1) - m_(2) = 0$) \
ellenhipotézis: $("H")_("1"): m = m_(1) - m_(2)!= 0$ \
Az egyenlőséggel megfogalmazott nullhipotézis miatt kétoldali próbát alkalmazunk. A minták elemszáma $n_(1) = 9$ és $n_(2) = 7$, így $hat(t)$ $n_(1) + n_(2) - 2 = 14$ szabadsági fokú Student (t) eloszlású. \
$P (t_(1) < hat(t) < t_(2)) = "0,95"$, $P (hat(t) < t_(1)) = "0,025"$ és $P (t_(2) < hat(t)) = "0,025"$. Mivel $P (t_(2) < hat(t)) = "0,025"$, ezért $P (hat(t) < t_(2)) = "0,975"$. Így $T_(14) (t_(2)) = "0,975"$. Ebből $t_(2) = "2,1448"$ adódik, a szimmetria miatt pedig $t_(1) = - "2,1448"$. \
Az elfogadási tartomány: $(- "2,1448"; "2,1448")$. \
Az elutasítási tartomány: $(- infinity; - "2,1448")$ és $("2,1448"; infinity)$. \
Az adott minták jellemzői: \
$(hat(m))_(n_(1)) = "8,4333"$ \
$(hat(s))_(n_(1)) = "0,3041"$ \
$n_(1) = 9$ \
$(hat(m))_(n_(2)) = "8,5571"$ \
$(hat(s))_(n_(2)) = "0,3552"$ \
$n_(2) = 7$ \
A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(sqrt(((n_(1) - 1) dot.c (hat(s))_(n_(1))^(2) + (n_(2) - 1) dot.c (hat(s))_(n_(2))^(2))/(n_(1) + n_(2) - 2))) dot.c (1)/(sqrt((1)/(n_(1)) + (1)/(n_(2)))) = ("8,4333" - "8,5571" - 0)/(sqrt((8 dot.c "0,0924" + 6 dot.c "0,1261")/(9 + 7 - 2)) dot.c sqrt((1)/(9) + (1)/(7))) = - "0,7518" $
 \
A kapott érték az elfogadási tartományba esik, azaz a két gyár által készített termékek hosszának várható értéke az adott szignifikanciaszinten megegyezik.

#strong[6. feladat] Józsi bácsi és Mari néni szomszédok, mindketten dinnyét termesztenek. Egy alkalommal megmértek 6-6 véletlenszerűen kiválasztott dinnyét. A kapott értékek (kg): \

$ mat(delim: #none, ("Józsi bácsi:"), ("8,1"), ("5,3"), ("7,6"), ("6,9"), ("7,2"), ("8,2"); ("Mari néni:"), ("5,2"), ("6,7"), ("9,1"), ("8,3"), ("7,1"), ("6,6")) $. \
Tételezzük fel, hogy a dinnyék tömege mindkét esetben normális eloszlást követ, és a szórásuk megegyezik. Igaz-e 95%-os szignifikanciaszinten, hogy Józsi bácsi dinnyéi tömegének nagyobb a várható értéke?

#strong[Megoldás:] Kis elemszámú, egyező szórású, normális eloszlásból származó mintákat vizsgálunk a várható érték szempontjából, így alkalmazhatjuk a kétmintás t-próbát. Vizsgáljuk a feltett kérdés (igaz-e, hogy $m_(1) > m_(2)$) helyett az ellentettjét (igaz-e, hogy $m_(1) <= m_(2)$). Ekkor alkalmazhatjuk a már eddig is használt módszereket. \
nullhipotézis: $("H")_("0"): m_(1) <= m_(2)$ (azaz $m = m_(1) - m_(2) <= 0$) \
ellenhipotézis: $("H")_("1"): m = m_(1) - m_(2) > 0$

Az egyenlőtlenséggel megfogalmazott nullhipotézis miatt egyoldali próbát alkalmazunk. \
$P (hat(t) < t_(1)) = "0,95"$ és $P (t_(1) < hat(t)) = "0,05"$. Mivel a minták elemszáma $n_(1) = 6$ és $n_(2) = 6$, ezért $hat(t)$ eloszlása $n_(1) + n_(2) - 2 = 10$ szabadsági fokú t-eloszlás.

$P (hat(t) < t_(1)) = "0,95"$-ből $T_(10) (t_(1)) = "0,95"$ adódik, amiből $t_(1) = "1,8125"$ adódik. \
Az elfogadási tartomány: $(- infinity; "1,8125")$. \
Az elutasítási tartomány: $("1,8125"; infinity)$.

Az adatok jellemzői: \
Józsi bácsi: \
$(hat(m))_(n_(1)) = "7,2167"$ \
$(hat(s))_(n_(1)) = "1,0648"$ \
$n_(1) = 6$ \
Mari néni: \
$(hat(m))_(n_(2)) = "7,1667"$ \
$(hat(s))_(n_(2)) = "1,3735"$ \
$n_(2) = 6$

A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(sqrt(((n_(1) - 1) dot.c (hat(s))_(n_(1))^(2) + (n_(2) - 1) dot.c (hat(s))_(n_(2))^(2))/(n_(1) + n_(2) - 2))) dot.c (1)/(sqrt((1)/(n_(1)) + (1)/(n_(2)))) = ("7,2167" - "7,1667" - 0)/(sqrt((5 dot.c "1,1338" + 5 dot.c "1,8865")/(6 + 6 - 2)) dot.c sqrt((1)/(6) + (1)/(6))) = "0,0705" $

A kapott érték az elfogadási tartományba esik, ezért a hipotézist elfogadjuk az adott szignifikanciaszinten, vagyis az adott szignifikanciaszinten nem igaz, hogy Józsi bácsi dinnyéi tömegének nagyobb a várható értéke (hiszen ennek ellenkezőjét fogadtuk el).

== Ellenőrző kérdések

#strong[1. Az $m = m_(0)$ hipotézist vizsgáljuk 95%-os szignifikanciaszinten egymintás t-próbával. Ha 14 elemű mintával dolgozunk, akkor az elfogadási tartomány:]

#emph[a)]$(- "1,7613"; "" "1,7613")$

#emph[b)]$(- "2,1604"; "" "2,1604")$

#emph[c)]$(- "1,7709"; "" "1,7709")$

#emph[d)]$(- "2,7613"; "" "2,7613")$

#emph[Helyes válasz: b)]

#strong[2. Az $m <= m_(0)$ hipotézist vizsgáljuk 98%-os szignifikanciaszinten egymintás t-próbával. Ha 10 elemű mintával dolgozunk, akkor a kritikus tartomány:]

#emph[a)]$("2,3984"; "" infinity)$

#emph[b)]$("2,3593"; "" infinity)$

#emph[c)]$("2,8214"; "" infinity)$

#emph[d)]$("2,7638"; "" infinity)$

#emph[Helyes válasz: a)]

#strong[3. Az $m >= m_(0)$ hipotézist vizsgáljuk 99%-os szignifikanciaszinten egymintás t-próbával. Ha 15 elemű mintával dolgozunk, akkor az elfogadási tartomány tartomány:]

#emph[a)]$(- "2,9467"; "" infinity)$

#emph[b)]$(- "2,6025"; "" infinity)$

#emph[c)]$(- "2,9768"; "" infinity)$

#emph[d)]$(- "2,6245"; "" infinity)$

#emph[Helyes válasz: d)]

#strong[4. Egy bizonyos üdítőital palackban lévő mennyiségét vizsgálva az alábbi eredményeket kaptuk ($"cm"^(3)$): 246, 243, 251, 251, 247, 248, 252, 250. tudjuk, hogy a palackba került ital mennyisége normális eloszlást követ. Igaz-e 95%-os szignifikanciaszinten, hogy a térfogat várható értéke 250 $"cm"^(3)$?]

#emph[a)]A próbastatisztika értéke -1,3817, a hipotézist elvetjük.

#emph[b)]A próbastatisztika értéke -1,6333, a hipotézist elfogadjuk.

#emph[c)]A próbastatisztika értéke -1,6333, a hipotézist elvetjük.

#emph[d)]A próbastatisztika értéke -1,3817, a hipotézist elfogadjuk.

#emph[Helyes válasz: d)]

#strong[5. Egy normális eloszlású valószínűségi változót 12 elemű minta alapján vizsgálunk. A minta jellemzői: $(hat(m))_(n) = "81,3"$ és $(hat(s))_(n) = "3,4"$. Igaz-e 98%-os szignifikanciaszinten, hogy a valószínűségi változó várható értéke 80?]

#emph[a)]A próbastatisztika értéke 1,3245, a hipotézist elfogadjuk.

#emph[b)]A próbastatisztika értéke 1,3245, a hipotézist elvetjük.

#emph[c)]A próbastatisztika értéke 1,5673, a hipotézist elfogadjuk.

#emph[d)]A próbastatisztika értéke 1,5673, a hipotézist elvetjük.

#emph[Helyes válasz: a)]

#strong[6. Két indián néptörzs, a toltékok és a truztékok fiainak magasságát vizsgáljuk. Feltételezhetjük, hogy a magasság mindkét esetben normális eloszlást követ, és ezen normális eloszlású valószínűségi változók szórása megegyezik. A mérési adatok (cm): Toltékok: 165, 163, 170, 158, 162, 159, 173, 168, 167. Truztékok: 162, 159, 172, 163, 180, 173, 161.Igaz-e 98%-os szignifikanciaszinten, hogy a magasságok várható értéke megegyezik?]

#emph[a)]A próbastatisztika értéke 2,3457, a hipotézist elvetjük.

#emph[b)]A próbastatisztika értéke -0,6659, a hipotézist elfogadjuk.

#emph[c)]A próbastatisztika értéke -1,5017, a hipotézist elfogadjuk.

#emph[d)]A próbastatisztika értéke 1,8522, a hipotézist elfogadjuk.

#emph[Helyes válasz: b)]

#strong[7. Két azonos szórású normális eloszlásból származó minta alapján vizsgáljuk a várható értékek egyenlőségét 95%-os szignifikanciaszinten. A minták elemszáma 10 és 12. Ekkor az elfogadási tartomány:]

#emph[a)]$(- "2,0739"; "" "2,0739")$

#emph[b)]$(- "1,7171"; "1" ",7171")$

#emph[c)]$(- "2,0860"; "" "2,0860")$

#emph[d)]$(- "1,7247"; "1" ",7247")$

#emph[Helyes válasz: c)]

A leckét befejeztem.
