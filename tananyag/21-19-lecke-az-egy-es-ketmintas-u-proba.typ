// Forrás: lesson21.html — 19. lecke: Az egy- és kétmintás u-próba
= 19. lecke: Az egy- és kétmintás u-próba

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 3.5., 3.6.2. és 3.6.3. fejezet

== Elméleti összefoglaló

#strong[Statisztikai hipotézis]en (#strong[feltevés]en) egy vagy több, valószínűség-eloszlásra vonatkozó feltevést értünk.

#strong[Statisztikai próbá]nak nevezzük azt az eljárást, amely alapján egy statisztikai hipotézisről döntünk.

#strong[Elméleti lépések:]

1.

Az ismeretlen eloszlásra vagy az eloszlás ismeretlen paraméterére (például az előző tapasztalatok alapján) egy $H_(0)$nullhipotézist állítunk fel. Az eloszlás vagy paraméter számára a nullhipotézistől eltérő más lehetőségek bizonyos halmazát, esetleg az összes más lehetőséget együttesen ellenhipotézisnek, vagy alternatív hipotézisnek nevezzük és $H_(1)$-gyel jelöljük.

2.

A feltevésünk ellenőrzésére mintavételen alapuló konzisztens$(hat(α))_(n) = (hat(α))_(n) (ξ_(1), ξ_(2),..., ξ_(n))$ statisztikai függvényt konstruálunk.

3.

Meghatározzuk a $(hat(α))_(n)$ statisztikai függvény eloszlását.

4.

Kijelöljük az eloszlás kritikus tartományát, ahova a statisztikai $(hat(α))_(n)$ függvény, mint valószínűségi változó, értéke csak kicsiny $ε$(pl.: 5%, 1%, 0,1%) valószínűséggel esik. A kritikus tartományt #strong[elutasítási tartomány]nak is nevezzük. A kritikus tartomány komplementerét #strong[elfogadási tartomány]nak hívjuk. A döntés szintjét jellemző $100 dot.c (1 - ε) "%"$ számot a próba #strong[szignifikancia szint]jének vagy röviden a #strong[próba szintjé]nek nevezzük.

A kritikus tartomány kijelölése:

1.

A $P (α_(ε / 2) < (hat(α))_(n) < α_(1 - ε / 2)) = 1 - ε$ feltétellel megadott kétoldali próba esetén a kritikus tartomány egy $(- infinity; α_(ε / 2))$ és egy $(α_(1 - ε / 2); infinity)$ intervallum uniójából áll. Az intervallumok $α_(ε / 2)$ és a $α_(1 - ε / 2)$ határait az $(hat(α))_(n)$$F_(α)$ eloszlásfüggvényének felhasználásával az 
$ F_(α) (α_(ε / 2)) = (ε)/(2) $
 és az 
$ F_(α) (1 - α_(ε / 2)) = 1 - (ε)/(2) $
 feltételekből határozzuk meg. Az elfogadási tartomány ekkor az $(α_(ε / 2); α_(1 - ε / 2))$ intervallum. (Egyenlőséggel megfogalmazott $H_(0)$hipotézis esetén alkalmazzuk.)

2.

A $P (α_(ε) < (hat(α))_(n)) = 1 - ε$ feltétellel megadott egyoldali próba esetén a kritikus tartomány egy $(- infinity; α_(ε))$ intervallum. Az intervallum $α_(ε)$ határát az $(hat(α))_(n)$$F_(α)$ eloszlásfüggvényének felhasználásával a $F_(α) (α_(ε)) = ε$ feltételből határozzuk meg. Az elfogadási tartomány ekkor az $(α_(ε); infinity)$ intervallum. (Egyenlőtlenséggel (nagyobb) megfogalmazott $H_(0)$hipotézis esetén alkalmazzuk.)

3.

A $P ((hat(α))_(n) < α_(1 - ε)) = 1 - ε$ feltétellel megadott egyoldali próba esetén a kritikus tartomány egy $(α_(1 - ε); infinity)$ intervallum. Az intervallum $α_(1 - ε)$ határát az $(hat(α))_(n)$$F_(α)$ eloszlásfüggvényének felhasználásával a $F_(α) (α_(1 - ε)) = 1 - ε$ feltételből határozzuk meg. Az elfogadási tartomány ekkor a $(- infinity; α_(1 - ε))$ intervallum. (Egyenlőtlenséggel (kisebb) megfogalmazott $H_(0)$hipotézis esetén alkalmazzuk.)

#strong[Gyakorlati lépések:]

1.

Mintát veszünk az alapsokaságból.

2.

A minta adatokból kiszámítjuk a statisztikai függvény helyettesítési értékét.

3.

A kapott számérték alapján döntünk:

a)

Megtartjuk a nullhipotézist, ha a kiszámított helyettesítési érték az elfogadási tartományba esik.

b)

Elvetjük a nullhipotézist, ha a kiszámított helyettesítési érték a kritikus (elutasítási) tartományba esik. Ekkor a feltételezett eloszláshoz képest egy valószínűtlen esemény következett be. Ekkor szignifikáns (jelentős) az adatokban tükröződő eltérés a feltétevésünkhöz képest.

Egy statisztikai próbát #strong[paraméteres próbá]nak nevezünk, ha az alapsokaság valamely paraméterére vagy paramétereire vonatkozik.

A továbbiakban egy statisztikai mintát #strong[nagy elemszámú]nak mondunk, ha a mintaelemek $n$száma legalább 30, mivel ekkor a standard normális és a Student-eloszlással számított valószínűség értékek már alig különböznek.

#strong[Az egymintás]#emph[#strong[u]]#strong[-próba]

#strong[Alkalmazása:] Egy ismert $D (ξ) = σ$ szórású, de ismeretlen $M (ξ) = m$várható értékű normális eloszlású $ξ$ valószínűségi váltózó várható értékére vonatkozó $m_(0)$hipotézis helyességének ellenőrzése.

#strong[A próba statisztika:] 
$ hat(u) = ((hat(m))_(n) - m_(0))/((σ)/(sqrt(n))) $, ahol $n$a minta elemszáma.

#strong[Eloszlása:] A nullhipotézis fennállása esetén $hat(u)$ standard normális eloszlású valószínűségi változó.

#strong[Megjegyzések.]

1.

Nagy elemszámú minta esetén, a centrális határérték tétel miatt a próba a $ξ$ eloszlásától függetlenül közelítőleg normális eloszlású, ezért ebben az esetben a próba nem normális eloszlású valószínűségi változó esetén is alkalmazható.

2.

Nagy elemszámú minta esetén a próba akkor is alkalmazható, ha a $σ$ szórás nem ismert. Ekkor a szórás a mintából történő becslésével helyettesíthető és a próba statisztika 
$ hat(u) = ((hat(m))_(n) - m_(0))/(((hat(s))_(n))/(sqrt(n))) $
 alakúra módosul.

3.

Nagy elemszámú minta esetén, ha $ξ$ egy A esemény karakterisztikus valószínűségi változója, akkor a próbával az A esemény $p = P (A)$ valószínűségére vonatkozó $p_(0)$ hipotézis ellenőrzésére is alkalmazható, mivel ekkor $M (ξ) = p$.

#strong[A kétmintás]#emph[#strong[u]]#strong[-próba]

#strong[Alkalmazása:] Ismert $D (ξ) = σ_(1)$ és $D (η) = σ_(2)$ szórású, de ismeretlen $M (ξ) = m_(1)$ és $M (η) = m_(2)$ várható értékű normális eloszlású $ξ$ és $η$ valószínűségi változók várható értékének különbségére vonatkozó $m_(0) = m_("0,1") - m_("0,2")$ hipotézis helyességének ellenőrzése.

#strong[A próba statisztika:] 
$ hat(u) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(sqrt((σ_(1)^(2))/(n_(1)) + (σ_(2)^(2))/(n_(2)))) $, ahol $n_(1)$ a $ξ$-re, $n_(2)$ pedig az $η$-ra vonatkozó független minta elemszáma.

#strong[Eloszlása:] A nullhipotézis fennállása esetén $hat(u)$ standard normális eloszlású valószínűségi változó.

#strong[Megjegyzések.]

1.

Nagy elemszámú minta esetén a centrális határérték tétel miatt a próba a $ξ$ és $η$ eloszlásától függetlenül közelítőleg normális eloszlású. Ezért ebben az esetben a próba nem normális eloszlású valószínűségi változók esetében is alkalmazható.

2.

Ha $σ = σ_(1) = σ_(2)$, azaz a szórások megegyeznek, akkor a próbastatisztika 
$ hat(u) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(σ dot.c sqrt((1)/(n_(1)) + (1)/(n_(2)))) $
 alakúra egyszerűsíthető.

3.

Nagy elemszámú minta esetén ha $σ = σ_(1) = σ_(2)$, de a közös $σ$ szórás nem ismert, akkor az a mintából történő becslésével helyettesíthető és a próba statisztika: 
$ hat(u) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(sqrt(((n_(1) - 1) dot.c (hat(s))_(n_(1))^(2) + (n_(2) - 1) dot.c (hat(s))_(n_(2))^(2))/(n_(1) + n_(2) - 2))) dot.c (1)/(sqrt((1)/(n_(1)) + (1)/(n_(2)))) $
 alakúra módosul.

== Kidolgozott feladatok

#strong[1. feladat] Egy bizonyos alkatrész egyik jellemző mérete az előírás szerint 3,2 mm. Tudjuk, hogy ez a méret normális eloszlást követ, továbbá az is ismert, hogy a szórás 0,054 mm. 10 db véletlenszerűen kiválasztott alkatrész megfelelő méretének átlaga 3,28 mm. Igaz-e 98%-os szignifikanciaszinten, hogy az alkatrész jellemző méretének várható értéke 3,2 mm?

#strong[Megoldás:] Ismert szórású, normális eloszlású valószínűségi változó várható értékére vonatkozó hipotézist vizsgálunk, ezért jogos az u-próba alkalmazása. \
nullhipotézis: $("H")_("0"): m = "3,2" "mm"$ \
ellenhipotézis: $("H")_("1"): m!= "3,2" "mm"$ \
Kétoldali próbát alkalmazunk, mert $("H")_("0")$-t egyenlőséggel fogalmaztuk meg (nem egyenlő lehet kisebb is és nagyobb is). \
A kritikus és az elfogadási tartomány kijelölése: \
Tudjuk, hogy a próbastatisztika standard normális eloszlású, ezért a standard normális eloszlás eloszlásfüggvényéből tudjuk meghatározni a tartományok határait. \
Az elfogadási tartomány $(u_(1); u_(2))$ alakú, míg az elutasítási (kétoldali) tartomány $(- infinity; u_(1))$ és $(u_(2); infinity)$. \
A feltétel szerint $P (u_(1) < hat(u) < u_(2)) = "0,98"$, $P (hat(u) < u_(1)) = "0,01"$ és $P (u_(2) < hat(u)) = "0,01"$. Az utóbbi másként $P (hat(u) < u_(2)) = "0,99"$, vagyis $Φ (u_(2)) = "0,99"$. Ebből $u_(2) = "2,32"$. A szimmetria miatt $u_(1) = - "2,32"$. \
Tehát az elfogadási tartomány: $(- "2,32"; "2,32")$. \
Az elutasítási (kritikus) tartomány: $(- infinity; - "2,32")$ és $("2,32"; infinity)$. \
Határozzuk meg a próbastatisztika helyettesítési értékét! \

$ hat(u) = ((hat(m))_(n) - m_(0))/((σ)/(sqrt(n))) = ("3,28" - "3,2")/(("0,054")/(sqrt(10))) = "4,6848" $
 \
Mivel a kapott érték a kritikus tartományba esik, ezért a hipotézist az adott szinten elvetjük.

#strong[2. feladat] Egy konzerv töltőtömege normális eloszlású valószínűségi változó, 15 g szórással. A konzervgyár szerint a töltőtömeg várható értéke legalább 250 g. Ennek ellenőrzésére egy villámteszten 12 mérést végeztek. A kapott mintaátlag 248,2 g. Igaz-e a konzervgyár állítása 95%-os szignifikanciaszinten?

#strong[Megoldás:] Ismert szórású, normális eloszlású valószínűségi változó várhatóértékére vonatkozó hipotézist vizsgálunk, ezért alkalmazhatjuk az u-próbát. \
nullhipotézis: $("H")_("0"): m >= 250 "g"$ \
ellenhipotézis: $("H")_("1"): m < 250 "g"$ \
Egyoldali próbát alkalmazunk, mert $("H")_("0")$-t egyenlőtlenséggel fogalmaztuk meg. \
A kritikus és az elfogadási tartomány kijelölése: \
A kritikus tartomány $(- infinity; u)$, az elfogadási tartomány pedig $(u; infinity)$ alakú. $u$-t most is a standard normális eloszlás eloszlásfüggvényéből határozzuk meg. \
A feltétel szerint $P (hat(u) < u) = "0,05"$ és $P (hat(u) > u) = "0,95"$. \
Az előbbi szerint $Φ (u) = "0,05"$, de tudjuk, hogy $Φ (u) = 1 - Φ (- u)$, így $Φ (- u) = "0,95"$, ebből $- u = "1,65"$, vagyis $u = - "1,65"$. \
Tehát a kritikus tartomány $(- infinity; - "1,65")$, az elfogadási tartomány pedig $(- "1,65"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n) - m_(0))/((σ)/(sqrt(n))) = ("248,2" - 250)/((15)/(sqrt(12))) = - "0,4157" $
 \
Mivel a kapott érték az elfogadási tartományba esik, ezért a konzervgyár állítását igaznak fogadjuk el az adott szignifikanciaszinten.

#strong[3. feladat] Egy termék élettartamának vizsgálatakor 150 mérést végeztek. A kapott eredmények (órában) $(hat(m))_(n) = "984,6"$ és $(hat(s))_(n) = "72,1"$. Igaz-e 98%-os szignifikancia szinten, hogy a termék élettartamának várható értéke legfeljebb 1000 óra?

#strong[Megoldás:] Bár nem tudjuk, hogy az élettartam milyen eloszlást követ és a szórás sem ismert, de a nagy elemszámú minta (150 mérés) miatt alkalmazhatjuk az u-próbát. \
nullhipotézis: $("H")_("0"): m <= 1000 "óra"$ \
ellenhipotézis: $("H")_("1"): m > 1000 "óra"$ \
Most is egyoldali próbát alkalmazunk az egyenlőtlenséggel megfogalmazott $("H")_("0")$ miatt. \
A kritikus és az elfogadási tartomány kijelölése: \
Az elfogadási tartomány $(- infinity; u)$, a kritikus tartomány pedig $(u; infinity)$ alakú. $u$ meghatározását most is $Φ (x)$segítségével végezzük. \
$P (hat(u) < u) = "0,98"$ és $P (hat(u) > u) = "0,02"$. Az elsőből $u$ meghatározható: $Φ (u) = "0,98"$, vagyis $u = "2,06"$. \
Tehát az elfogadási tartomány: $(- infinity; "2,06")$, a kritikus tartomány pedig $("2,06"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n) - m_(0))/((σ)/(sqrt(n))) = ("984,6" - 1000)/(("72,1")/(sqrt(150))) = - "2,6159" $
 \
Mivel a kapott érték az elfogadási tartományba esik, ezért a nullhipotézist az adott szignifikancia szinten elfogadjuk.

#strong[4. feladat] Egy termék hossza névlegesen 100 mm. Ennek ellenőrzésére 120 mérést végeztek. A kapott eredmények $(hat(m))_(n) = "100,6" "mm"$ és $(hat(s))_(n) = "2,3" "mm"$. Igaz-e 98%-os szignifikanciaszinten, hogy a hossz várható értéke 100 mm?

#strong[Megoldás:] A termék hosszának eloszlása és szórása nem ismert, de a nagy elemszámú minta (120) miatt most is használhatjuk az u-próbát. \
nullhipotézis: $("H")_("0"): m = 100 "mm"$ \
ellenhipotézis: $("H")_("1"): m!= 100 "mm"$ \
Kétoldali próbát alkalmazunk, mert $("H")_("0")$-t egyenlőséggel fogalmaztuk meg. \
Az elfogadási tartományra $P (u_(1) < hat(u) < u_(2)) = "0,98"$, míg a kritikus tartományra $P (hat(u) < u_(1)) = "0,01"$ és $P (u_(2) < hat(u)) = "0,01"$. $u_(1)$, és $u_(2)$ $Φ (x)$ segítségével meghatározható. Az utolsó kifejezésből $P (hat(u) < u_(2)) = "0,99"$, tehát $Φ (u_(2)) = "0,99"$, amiből $u_(2) = "2,32"$ és a szimmetria miatt $u_(1) = - "2,32"$. \
Tehát az elfogadási tartomány: $(- "2,32"; "2,32")$, az elutasítási tartomány pedig $(- infinity; - "2,32")$ és $("2,32"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n) - m_(0))/((σ)/(sqrt(n))) = ("100,6" - 100)/(("2,3")/(sqrt(120))) = "2,8576" $
 \
Mivel a kapott érték az elutasítási (kritikus) tartományba esik, ezért a nullhipotézist elvetjük.

#strong[5. feladat] Egy horgászzsinór teherbírása névlegesen 20 kg. Ennek ellenőrzésére 400 mérést végeztek. A kapott eredmények: $(hat(m))_(n) = "19,8" "kg"$ és $(hat(s))_(n) = "1,08" "kg"$. Igaz-e 99%-os szignifikanciaszinten, hogy a teherbírás várható értéke 20kg?

#strong[Megoldás:] Ismeretlen az eloszlás típusa és szórása, de a nagy elemszámú minta miatt most is használhatjuk az u-próbát. \
nullhipotézis: $("H")_("0"): m = 20 "kg"$ \
ellenhipotézis: $("H")_("1"): m!= 20 "kg"$ \
Kétoldali próbát alkalmazunk. Az elfogadási tartományra $P (u_(1) < hat(u) < u_(2)) = "0,99"$, míg a kritikus tartományra $P (hat(u) < u_(1)) = "0,005"$ és $P (u_(2) < hat(u)) = "0,005"$. \
Az utóbbi kifejezésből $P (hat(u) < u_(2)) = "0,995"$, tehát $Φ (u_(2)) = "0,995"$. Ebből $u_(2) = "2,57"$ és a szimmetria miatt $u_(1) = - "2,57"$. \
Tehát az elfogadási tartomány: $(- "2,57"; "2,57")$, az elutasítási tartomány pedig $(- infinity; - "2,57")$ és $("2,57"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n) - m_(0))/((σ)/(sqrt(n))) = ("19,8" - 20)/(("1,08")/(sqrt(400))) = - "3,7037" $
 \
Mivel a kapott érték az elutasítási (kritikus) tartományba esik, ezért a nullhipotézist nem fogadjuk el, nem igaz, hogy a teherbírás várható értéke 20 kg.

#strong[6. feladat] Az előző példában igaz-e 99%-os szignifikancaiszinten, hogy a teherbírás várható értéke legalább 19,5 kg?

#strong[Megoldás:] nullhipotézis: $("H")_("0"): m >= "19,5" "kg"$ \
ellenhipotézis: $("H")_("1"): m < "19,5" "kg"$ \
Egyoldali próbát alkalmazunk: $P (hat(u) < u) = "0,01"$ és $P (hat(u) > u) = "0,99"$. \
$P (hat(u) < u) = "0,01"$ miatt $Φ (u) = "0,01"$. Mivel $Φ (- u) = 1 - Φ (u)$, ezért $Φ (- u) = "0,99"$, amiből $- u = "2,32"$, vagyis $u = - "2,32"$. \
Tehát a kritikus tartomány $(- infinity; - "2,32")$, az elfogadási tartomány pedig $(- "2,32"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n) - m_(0))/((σ)/(sqrt(n))) = ("19,8" - "19,5")/(("1,08")/(sqrt(400))) = "5,5556" $
 \
Mivel a kapott érték az elfogadási tartományba esik, ezért a nullhipotézist elfogadjuk, vagyis a teherbírás várható értéke legalább 19,5 kg.

#strong[7. feladat] Két üzemben deszkákat készítenek. A deszkák hossza mindkét esetben normális eloszlást követ, az egyik gyárban $σ_(1) = 2 "cm"$, a másikban $σ_(2) = "2,4" "cm"$ szórással. Az egyik üzemben 10, a másikban 12 elemű mintán vizsgálták a deszkák hosszát. A kapott eredmények: $(hat(m))_(n_(1)) = "201,7" "cm"$ és $(hat(m))_(n_(2)) = "200,1" "cm"$. Igaz-e 95%-os szignifikanciaszinten, hogy a deszkák hosszának várható értéke a két üzemben megegyezik?

#strong[Megoldás:] Mivel a deszkák hossza mindkét esetben normális eloszlást követ és a szórások is ismertek, ezért alkalmazhatjuk a várható értékek különbségeinek vizsgálatára a kétmintás u-próbát. Mivel a várható értékek egyezését vizsgáljuk, ezért \
nullhipotézis: $("H")_("0"): m_(1) - m_(2) = 0$ \
ellenhipotézis: $("H")_("1"): m_(1) - m_(2)!= 0$ \
Az egyenlőség miatt kétoldali próbát használunk. \
Mivel $hat(u)$ standard normális eloszlású, ezért az elfogadási és a kritikus tartományt most is $Φ (x)$ segítségével határozhatjuk meg. \
$P (u_(1) < hat(u) < u_(2)) = "0,95"$, $P (hat(u) < u_(1)) = "0,025"$ és $P (u_(2) < hat(u)) = "0,025"$. \
Mivel $Φ (u_(1)) = "0,025"$, ezért $Φ (- u_(1)) = "0,975"$. Ebből pedig $- u_(1) = "1,96"$, tehát $u_(1) = - "1,96"$ következik. \
A szimmetria miatt $u_(2) = "1,96"$. \
Az elfogadási tartomány: $(- "1,96"; "1,96")$. \
A kritikus tartomány: $(- infinity; - "1,96")$ és $("1,96"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(sqrt((σ_(1)^(2))/(n_(1)) + (σ_(2)^(2))/(n_(2)))) = ("201,7" - "200,1" - 0)/(sqrt((4)/(10) + ("5,76")/(12))) = "1,7056" $
 \
Mivel a kapott érték az elfogadási tartományba esik, ezért a $("H")_("0")$ hipotézist elfogadjuk.

#strong[8. feladat] Az előző két üzemben új gépsort állítottak munkába. Azt nem tudjuk, hogy milyen eloszlást követ az elkészült deszkák hossza, de az ismert, hogy a szórás mindkét esetben kereken 2 cm. Ismét azt vizsgáljuk, hogy a két üzemben készült deszkák hosszának várható értéke egyenlő-e. Az első üzemben 100, a másodikban 120 elemű mintát vizsgáltak. A kapott eredmények: $(hat(m))_(n_(1)) = "200,3" "cm"$ és $(hat(m))_(n_(2)) = "202,1" "cm"$. Most igaz-e 95%-os szignifikanciaszinten, hogy a minták várható értéke egyenlő?

#strong[Megoldás:] Bár a deszkák hosszának eloszlása nem ismert, de a nagy elemszámú minták és az ismert szórások miatt alkalmazhatjuk a kétmintás u-próbát. \
nullhipotézis: $("H")_("0"): m_(1) - m_(2) = 0$ \
ellenhipotézis: $("H")_("1"): m_(1) - m_(2)!= 0$ \
Mivel a szignifikanciaszint azonos az előzővel, ezért az elfogadási és a kritikus tartomány is ugyanaz, mint előbb: az elfogadási tartomány: $(- "1,96"; "1,96")$, a kritikus tartomány: $(- infinity; - "1,96")$ és $("1,96"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ hat(u) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(sqrt((σ_(1)^(2))/(n_(1)) + (σ_(2)^(2))/(n_(2)))) = ("200,3" - "202,1" - 0)/(sqrt((4)/(100) + (4)/(120))) = - "6,6469" $
 \
Mivel a kapott érték az elutasítási (kritikus) tartományba esik, ezért most nem fogadjuk el a hipotézist, vagyis a két új gépsoron készült deszkák hosszának várható értéke nem egyezik meg.

#strong[9. feladat] Ismét lecserélték a gépsort mindkét üzemben, de az új gépekről sem azt nem tudjuk, hogy milyen eloszlás szerint dolgoznak, sem azt, hogy milyen szórással, csupán annyi információ áll rendelkezésünkre, hogy a szórások megegyeznek. Most a mérési adatok: $n_(1) = 110$ és $n_(2) = 140$, $(hat(m))_(n_(1)) = "200,4" "cm"$ és $(hat(m))_(n_(2)) = "201,9" "cm"$, $(hat(s))_(n_(1)) = "1,8" "cm"$ és $(hat(s))_(n_(2)) = "2,1" "cm"$. Igaz-e 98%-os szignifikanciaszinten, hogy a deszkák hosszának várható értéke megegyezik?

#strong[Megoldás:] A nagy elemszámú, ismeretlen eloszlású, ismeretlen, de megegyező szórású minták miatt az u-próba megfelelő alakja használható: \

$ hat(u) = ((hat(m))_(n_(1)) - (hat(m))_(n_(2)) - m_(0))/(sqrt(((n_(1) - 1) dot.c (hat(s))_(n_(1))^(2) + (n_(2) - 1) dot.c (hat(s))_(n_(2))^(2))/(n_(1) + n_(2) - 2))) dot.c (1)/(sqrt((1)/(n_(1)) + (1)/(n_(2)))) $
 \
A nullhipotézis és az ellenhipotézis ugyanaz, mint az előző feladatokban: \
nullhipotézis: $("H")_("0"): m_(1) - m_(2) = 0$ \
ellenhipotézis: $("H")_("1"): m_(1) - m_(2)!= 0$ \
Az elfogadási tartományra: $P (u_(1) < hat(u) < u_(2)) = "0,98"$. \
Az elutasítási tartományra: $P (hat(u) < u_(1)) = "0,01"$ és $P (u_(2) < hat(u)) = "0,01"$. \
Mivel $Φ (u_(1)) = "0,01"$, ezért $Φ (- u_(1)) = "0,99"$, amiből $u_(1) = - "2,32"$ következik. \
Az elfogadási tartomány: $(- "2,32"; "2,32")$. \
Az elutasítási tartomány: $(- infinity; - "2,32")$ és $("2,32"; infinity)$. \
A próbastatisztika helyettesítési értéke: \

$ ("200,4" - "201,9" - 0)/(sqrt((109 dot.c "3,24" + 139 dot.c "4,41")/(248))) dot.c (1)/(sqrt((1)/(110) + (1)/(140))) = - "5,9646" $
 \
A kapott érték az elutasítási tartományba esik, ezért a hipotézist nem fogadjuk el.

== Ellenőrző kérdések

#strong[1. Kétoldali u-próba esetén a 95%-os szignifikanciaszinthez tartozó elfogadási tartomány:]

#emph[a)]$(- "2,32"; "2,32")$

#emph[b)]$(- "1,65"; "1,65")$

#emph[c)]$(- "1,96"; "1,96")$

#emph[d)]$(- "0,95"; "0,95")$

#emph[Helyes válasz: c)]

#strong[2. Egymintás u-próba esetén az $m >= m_(0)$ esetén a 98%-os szignifikanciaszinthez tartozó elutasítási (kritikus) tartomány:]

#emph[a)]$(- infinity; - "2,05")$

#emph[b)]$(- infinity; - "2,32")$

#emph[c)]$(- infinity; - "1,65")$

#emph[d)]$(- infinity; "1,96")$

#emph[Helyes válasz: a)]

#strong[3. Az alábbiak közül melyik hamis:]

#emph[a)]Az egymintás u-próba nagy elemszámú minta esetén akkor is alkalmazható, ha a szórás ismeretlen.

#emph[b)]Az egymintás u-próba nagy elemszámú minta esetén akkor is alkalmazható, ha az eloszlás ismeretlen.

#emph[c)]Az egymintás u-próba kis elemszámú minta esetén nem alkalmazható.

#emph[d)]Az egymintás u-próba esetén a próbastatisztika standard normális eloszlású.

#emph[Helyes válasz: c)]

#strong[4. Az alábbiak közül melyik igaz:]

#emph[a)]A kétmintás u-próba ismeretlen elemszámú minták esetén is alkalmazható.

#emph[b)]A kétmintás u-próba csak normális eloszlású minták esetén alkalmazható.

#emph[c)]A kétmintás u-próba ismeretlen szórás esetén is alkalmazható.

#emph[d)]A kétmintás u-próba csak azonos elemszámú minták esetén alkalmazható.

#emph[Helyes válasz: c)]

#strong[5. Egy termék hosszának vizsgálatakor 200 mérést végeztek. A mérési adatok alapján $(hat(m))_(n) = "199,6" "cm"$ és $(hat(s))_(n) = "1,9" "cm"$. Igaz-e 95%-os szignifikanciaszinten, hogy a hossz várható értéke 200 cm?]

#emph[a)]Nem igaz, a próbastatisztika értéke -2,977.

#emph[b)]Nem igaz, a próbastatisztika értéke -5,374.

#emph[c)]Igaz, a próbastatisztika értéke -2,977.

#emph[d)]Igaz, a próbastatisztika értéke -5,374.

#emph[Helyes válasz: a)]

#strong[6. Egy normális eloszlású valószínűségi változó szórása 1,2, egy 12 elemű mintából meghatározott mintaátlag 11,3. Igaz-e 98%-os szignifikanciaszinten, hogy a valószínűségi változó várható értéke legalább 11,5?]

#emph[a)]A kritikus tartomány $(- infinity; "2,32")$, a hipotézist elfogadjuk.

#emph[b)]A kritikus tartomány $(- infinity; "2,05")$, a hipotézist elvetjük.

#emph[c)]A kritikus tartomány $(- infinity; "2,05")$, a hipotézist elfogadjuk.

#emph[d)]A kritikus tartomány $(- infinity; "2,32")$, a hipotézist elvetjük.

#emph[Helyes válasz: c)]

#strong[7. Két normális eloszlású valószínűségi változó várható értékét szeretnénk összehasonlítani. Az egyik szórása 2,1, a másik szórása 2,4. Mindkét esetben 10 elemű mintát vizsgáltunk, a mintaátlagok 22,3 és 21,8. Igaz-e 95%-os szignifikanciaszinten, hogy a két valószínűségi változó várható értéke megegyezik.]

#emph[a)]A próbastatisztika értéke 0,496, a hipotézist elfogadjuk.

#emph[b)]A próbastatisztika értéke 0,745, a hipotézist elfogadjuk.

#emph[c)]A próbastatisztika értéke 1,111, a hipotézist elfogadjuk.

#emph[d)]A próbastatisztika értéke 0,501, a hipotézist elfogadjuk.

#emph[Helyes válasz: a)]

#strong[8. Két valószínűségi változó várható értékét szeretnénk összehasonlítani. Az egyikből 100, a másikból 160 elemű minta áll rendelkezésünkre. Tudjuk, hogy mindkettő szórása 3,2. Az egyik minta átlaga 110,8, a másiké pedig 108,1. Igaz-e 98%-os szignifikanciaszinten, hogy a két valószínűségi változó várható értéke megegyezik?]

#emph[a)]A próbastatisztika értéke 0,8437, a hipotézist elfogadjuk.

#emph[b)]A próbastatisztika értéke 51,9230, a hipotézist elvetjük.

#emph[c)]A próbastatisztika értéke 6,6189, a hipotézist elvetjük.

#emph[d)]A próbastatisztika értéke 0,7205, a hipotézist elfogadjuk.

#emph[Helyes válasz: c)]

A leckét befejeztem.
