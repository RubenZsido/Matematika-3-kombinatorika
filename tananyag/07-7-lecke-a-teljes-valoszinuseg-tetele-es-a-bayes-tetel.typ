// Forrás: lesson6.html — 7. lecke: A teljes valószínűség tétele és a Bayes-tétel
= 7. lecke: A teljes valószínűség tétele és a Bayes-tétel

#strong[Tananyag:] Kiss Béla - Krebsz Anna: #emph[Valószínűség-számítás és matematikai statisztika] 2.7. fejezet

== Elméleti összefoglaló

A $("B")_("1") (", B")_("2") ","..., ("B")_("n")$ események #strong[teljes eseményrendszer]t alkotnak, ha $B_(1) + B_(2) + dots.c + B_(n) = Ω$ és $B_(i) dot.c B_(j) = "Ø"$, ha $i!= j$ $("i" = "1" ", 2" "," dots.c "" ",n; j" = "1" ", 2" ","..., "n")$.

\[Másképpen $P (B_(1)) + dots.c + P (B_(n)) = 1$ és $P (B_(i) dot.c B_(j)) = 0$\]

#strong[A teljes valószínűség tétele]

Ha a $("B")_("1") (", B")_("2") ","..., ("B")_("n")$ események teljes eseményrendszert alkotnak, és $P (B_(i))!= 0$ $("i" = "1" ", 2" "," dots.c "" ",n")$, akkor tetszőleges A esemény valószínűségére érvényes a következő: 
$ P (A) = P (A | B_(1)) dot.c P (B_(1)) + P (A | B_(2)) dot.c P (B_(2)) + dots.c + P (A | B_(n)) dot.c P (B_(n)) = sum_(i = 1)^(n) P (A | B_(i)) dot.c P (B_(i)) $.

#strong[A Bayes-tétel]

Ha a $("B")_("1") (", B")_("2") ","..., ("B")_("n")$ események teljes eseményrendszert alkotnak, és $P (B_(i))!= 0$ $("i" = "1" ", 2" "," dots.c "" ",n")$, továbbá A tetszőleges olyan esemény, amelyre $P (A)!= 0$, akkor 
$ P (B_(i) | A) = (P (A | B_(i)) dot.c P (B_(i)))/(sum_(j = 1)^(n) P (A | B_(j)) dot.c P (B_(j))) $.

== Kidolgozott feladatok

#strong[1. feladat] Egy gyárban 4 gépsoron ugyanazt a terméket készítik. Az elsőn készült darabok 5%-a, a másodikon készültek 8%-a, a harmadikon és negyediken készültek 10%-a hibás. A gépek az összes termelésnek rendre 40, 30, 20, 10 százalékát adják. Mekkora annak a valószínűsége, hogy egy véletlenszerűen kiválasztott termék hibás?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
A: a választott termék hibás \
$B_(1)$: a választott termék az 1. gépen készült \
$B_(2)$: a választott termék a 2. gépen készült \
$B_(3)$: a választott termék a 3. gépen készült \
$B_(4)$: a választott termék a 4. gépen készült

A $B_(1)$, $B_(2)$, $B_(3)$, $B_(4)$ események teljes eseményteret alkotnak, hisz egymást kizáróak és összegük a biztos esemény (egy munkadarab csak egy gépen készül).

A feladat szerint $P (B_(1)) = "0,4"$, $P (B_(2)) = "0,3"$, $P (B_(3)) = "0,2"$ és $P (B_(4)) = "0,1"$.

Mi lehet $P (A | B_(1))$? Ez annak az eseménynek a valószínűsége, hogy a termék hibás, feltéve, hogy az 1. gépen készült. Mivel az 1. gép 5%-ban termel selejtet, ezért $P (A | B_(1)) = "0,05"$. Hasonlóan $P (A | B_(2)) = "0,08"$, $P (A | B_(3)) = "0,1"$ és $P (A | B_(4)) = "0,1"$.

Így felírhatjuk a teljes valószínűség tételét: \

$ P (A) = sum_(i = 1)^(4) P (A | B_(i)) dot.c P (B_(i)) = $

$ P (A | B_(1)) dot.c P (B_(1)) + P (A | B_(2)) dot.c P (B_(2)) + P (A | B_(3)) dot.c P (B_(3)) + P (A | B_(4)) dot.c P (B_(4)) = $
 \

$ "0,05" dot.c "0,4" + "0,08" dot.c "0,3" + "0,1" dot.c "0,2" + "0,1" dot.c "0,1" = "0,074" $
 \
Tehát a véletlenszerűen kiválasztott termék 0,074 valószínűséggel hibás.

#strong[2. feladat] Eltévedtünk a piacon. A közelünkben négy ruhaárus, egy újságos és két virágárus van. A távol-keleti ruhákat menedzselők 0,6 valószínűséggel tudják megmondani a helyes irányt, a virágárus nénik 0,7 valószínűséggel, Józsi bácsi, az újságos szinte biztosan, 0,95 valószínűséggel. Mekkora a valószínűsége, hogy helyes útbaigazítást kapunk, ha a közülük véletlenszerűen kérdezünk meg valakit?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
A: jó útra térítenek \
$B_(1)$: valamelyik ruhaárustól kérdezünk \
$B_(2)$: valamelyik virágárustól kérdezünk \
$B_(3)$: Józsi bácsit kérdezzük

Összesen 4+2+1=7 árus van a környéken. Annak a valószínűsége, hogy ruhaárust választunk: 
$ P (B_(1)) = (4)/(7) $; hogy virágárust választunk 
$ P (B_(2)) = (2)/(7) $; hogy Józsi bácsit választjuk 
$ P (B_(3)) = (1)/(7) $. A feladat szövege szerint annak a valószínűsége, hogy helyes útbaigazítást kapunk feltéve, hogy ruhaárustól kérdezünk: $P (A | B_(1)) = "0,6"$. A többi: $P (A | B_(2)) = "0,7"$ és $P (A | B_(3)) = "0,95"$.

Írjuk fel a teljes valószínűség tételét: \

$ P (A) = P (A | B_(1)) dot.c P (B_(1)) + P (A | B_(2)) dot.c P (B_(2)) + P (A | B_(3)) dot.c P (B_(3)) = $

$ "0,6" dot.c (4)/(7) + "0,7" dot.c (2)/(7) + "0,95" dot.c (1)/(7) = ("4,75")/(7) approx "0,678" $
 \
Vagyis 0,678 valószínűséggel kapunk helyes útmutatást.

#strong[3. feladat] Egy rekeszben (20 üveg) fele-fele arányban van barna és világos sör. Az üvegeket véletlenszerűen választva elkezdjük pusztítani a készletet. Mi a valószínűsége, hogy a harmadik kivett üveg barna nedűt tartalmaz?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
A: a 3. üvegben barna sör van \
$B_(1)$: a 3. sör előtt 10 világos és 8 barna sör van a rekeszben \
$B_(2)$: a 3. sör előtt 9 világos és 9 barna sör van a rekeszben \
$B_(3)$: a 3. sör előtt 8 világos és 10 barna sör van a rekeszben \
$C_(1)$: elsőre világos sört választunk \
$C_(2)$: másodikra világos sört választunk \
$overline((C_(1)))$: elsőre barna sört választunk \
$overline((C_(2)))$: másodikra barna sört választunk

$B_(1)$, $B_(2)$, $B_(3)$ teljes eseményrendszert alkotnak. Fejezzük ki ezeket $C_(1)$ és $C_(2)$-vel!

$ P (B_(1)) = P (overline((C_(1))) dot.c overline((C_(2)))) = P (overline((C_(2))) | overline((C_(1)))) dot.c P (overline((C_(1)))) = $

$ (9)/(19) dot.c (10)/(20) = (9)/(38) $
 \

$ P (B_(2)) = P (C_(1) dot.c overline((C_(2))) + overline((C_(1))) dot.c C_(2)) = P (C_(1) dot.c overline((C_(2)))) + P (overline((C_(1))) dot.c C_(2)) = P (overline((C_(2))) | C_(1)) dot.c P (C_(1)) + P (overline((C_(1))) | C_(2)) dot.c P (C_(2)) = $

$ (10)/(19) dot.c (10)/(20) + (10)/(19) dot.c (10)/(20) = (20)/(38) $
 \

$ P (B_(3)) = P (C_(1) dot.c C_(2)) = P (C_(2) | C_(1)) dot.c P (C_(1)) = $

$ (9)/(19) dot.c (10)/(20) = (9)/(38) $
 \

$ P (A | B_(1)) = (8)/(18) $, 
$ P (A | B_(2)) = (9)/(18) $, 
$ P (A | B_(3)) = (10)/(18) $
 \

$ P (A) = sum_(i = 1)^(3) P (A | B_(i)) dot.c P (B_(i)) = $

$ (8)/(18) dot.c (9)/(38) + (9)/(18) dot.c (20)/(38) + (10)/(18) dot.c (9)/(38) = (8 + 20 + 10)/(76) = (1)/(2) $

(Megjegyzés: Az eredmény nem meglepő, ha belegondolunk.)

#strong[4. feladat] Egy évfolyamon a lányok 0,7, a fiúk 0,6 valószínűséggel vizsgáznak sikeresen egy bizonyos tárgyból. Mi lehet az évfolyam százalékos összetétele, ha tudjuk, hogy az évfolyam 63%-a vizsgázik sikeresen?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
A: sikeresen vizsgázik egy hallgató $P (A) = "0,63"$ \
$B_(1)$: egy véletlenszerűen választott hallgató lány $P (B_(1)) = p$ \
$B_(2)$: egy véletlenszerűen választott hallgató fiú $P (B_(2)) = 1 - p$

$P (A | B_(1)) = "0,7"$ \
$P (A | B_(1)) = "0,7"$

A teljes valószínűség tételét alkalmazva: \

$ P (A) = P (A | B_(1)) dot.c p + P (A | B_(2)) dot.c (1 - p) arrow.r.double $
$"0,63" = "0,7" dot.c p + "0,6" dot.c (1 - p) arrow.r.double$$"0,03" = "0,1" dot.c p arrow.r.double$ \
$p = "0,3"$ \
$1 - p = "0,7"$

Vagyis az évfolyam 30%-a lány, 70%-a pedig fiú.

#strong[5. feladat] Egy üzemben 3 gépsor gyártja ugyanazt a terméket. Az első a termékek 30%-át, a második az 50%-át, a harmadik a 20%-át adja. Az elsőn készült termékek 5%-a, a másodikon készültek 7%-a, a harmadikon készültek 3%-a selejt. Mekkora annak a valószínűsége, hogy egy véletlenszerűen kiválasztott selejtes termék az első gépsoron készült?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
A: a termék selejtes \
$B_(1)$: a termék az 1. gépsorral készült \
$B_(2)$: a termék a 2. gépsorral készült \
$B_(3)$: a termék a 3. gépsorral készült

Így a feladatban megadott valószínűségek: \
$P (B_(1)) = "0,3"$, $P (B_(2)) = "0,5"$, $P (B_(3)) = "0,2"$. \
$P (A | B_(1)) = "0,05"$, $P (A | B_(2)) = "0,07"$, $P (A | B_(3)) = "0,03"$.

Ezekre alkalmazva a Bayes-tételt: \

$ P (B_(1) | A) = (P (A | B_(1)) dot.c P (B_(1)))/(sum_(i = 1)^(3) P (A | B_(i)) dot.c P (B_(i))) = $

$ ("0,05" dot.c "0,3")/("0,05" dot.c "0,3" + "0,07" dot.c "0,5" + "0,03" dot.c "0,2") = $

$ ("0,015")/("0,015" + "0,035" + "0,006") = $

$ ("0,015")/("0,056") = (15)/(56) approx "0,268" $.

Tehát 0,268 a valószínűsége, hogy egy véletlenszerűen kiválasztott selejtes termék az első gépsoron készült.

#strong[6. feladat] Egy gyárban készült termékek 70%-a másodosztályú, 30%-a első osztályú. A termékek minősítésekor a következő hibát követik el: első osztályú terméket 5% valószínűséggel minősítenek másodosztályúnak, másodosztályú terméket 2% valószínűséggel minősítenek első osztályúvá. Mi a valószínűsége annak, hogy egy első osztályúnak minősített termék valóban első osztályú?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
$B_(1)$: a termék első osztályú \
$B_(2)$: a termék másodosztályú \
A: a terméket első osztályúnak minősítik

A valószínűségek: \
$P (B_(1)) = "0,3"$ \
$P (B_(2)) = "0,7"$ \
$P (A | B_(1)) = 1 - "0,05" = "0,95"$ \
$P (A | B_(2)) = "0,02"$

Ezekkel a Bayes-tétel: \

$ P (B_(1) | A) = (P (A | B_(1)) dot.c P (B_(1)))/(P (A | B_(1)) dot.c P (B_(1)) + P (A | B_(2)) dot.c P (B_(2))) = $

$ ("0,95" dot.c "0,3")/("0,95" dot.c "0,3" + "0,02" dot.c "0,7") = (285)/(299) approx "0,953" $.

Tehát 0,953 a valószínűsége annak, hogy egy első osztályúnak minősített termék valóban első osztályú.

#strong[7. feladat] Négy doboz mindegyikében 4 golyó van, melyek közül rendre 1, 2, 3, 4 piros. Kiválasztunk egy dobozt és abból visszatevéssel háromszor húzunk. Azt találjuk, hogy mindhárom kihúzott golyó piros. Mi a valószínűsége, hogy a dobozban levő golyók közül éppen kettő volt piros?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
$A$: mindhárom kihúzott golyó piros. \
$B_(1)$: az 1. dobozt választjuk 
$ P (B_(1)) = (1)/(4) $
 \
$B_(2)$: a 2. dobozt választjuk 
$ P (B_(2)) = (1)/(4) $
 \
$B_(3)$: a 3. dobozt választjuk 
$ P (B_(3)) = (1)/(4) $
 \
$B_(4)$: a 4. dobozt választjuk 
$ P (B_(4)) = (1)/(4) $

Az 1. dobozban 1 db piros golyó van, a 2.-ban 2, a 3.-ban 3, a 4.-ben pedig 4.

Annak a valószínűsége, hogy egy húzásra az 1. dobozból piros golyót húzunk: 
$ (1)/(4) $.Annak a valószínűsége, hogy egy húzásra a 2. dobozból piros golyót húzunk: 
$ (2)/(4) $.Annak a valószínűsége, hogy egy húzásra a 3. dobozból piros golyót húzunk: 
$ (3)/(4) $.Annak a valószínűsége, hogy egy húzásra a 4. dobozból piros golyót húzunk: 
$ (4)/(4) $.

Annak a valószínűsége, hogy háromszor egymás után húzva piros golyót húzunk:

az 1. dobozból: 
$ (((1)/(4)))^(3) = P (A | B_(1)) $;a 2. dobozból: 
$ (((2)/(4)))^(3) = P (A | B_(2)) $;a 3. dobozból: 
$ (((3)/(4)))^(3) = P (A | B_(3)) $;a 4. dobozból: 
$ (((4)/(4)))^(3) = P (A | B_(4)) $.

Ezekkel a Bayes-tétel: \

$ P (B_(2) | A) = (P (A | B_(2)) dot.c P (B_(2)))/(sum_(i = 1)^(4) P (A | B_(i)) dot.c P (B_(i))) = $

$ ((8)/(64) dot.c (1)/(4))/((1)/(64) dot.c (1)/(4) + (8)/(64) dot.c (1)/(4) + (27)/(64) dot.c (1)/(4) + (64)/(64) dot.c (1)/(4)) = (8)/(1 + 8 + 27 + 64) = (8)/(100) = "0,08" $.

Tehát 0,08 a valószínűsége, hogy a dobozban levő golyók közül éppen kettő volt piros.

#strong[8. feladat] Labdarúgó edzésen jártunk. Tudjuk, hogy a résztvevő 20 játékos közül a csatárok (5 fő) 0,9 valószínűséggel, a középpályások (7 fő) 0,8, a védők (6 fő) 0,75, a kapusok (2 fő) 0,7 valószínűséggel lövik be a büntetőt. Látunk egy játékost, aki kihagyja a büntetőjét. Mi a valószínűsége, hogy ő csatár?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
$A$: a játékos kihagyja a büntetőt. \
$B_(1)$: a véletlenszerűen választott játékos csatár, 
$ P (B_(1)) = (5)/(20) = "0,25" $
 \
$B_(2)$: a véletlenszerűen választott játékos középpályás, 
$ P (B_(2)) = (7)/(20) = "0,35" $
 \
$B_(3)$: a véletlenszerűen választott játékos védő, 
$ P (B_(3)) = (6)/(20) = "0,3" $
 \
$B_(4)$: a véletlenszerűen választott játékos kapus, 
$ P (B_(4)) = (2)/(20) = "0,1" $

$P (A | B_(1)) = 1 - P (b e l ö v i | B_(1)) = 1 - "0,9" = "0,1"$

Hasonlóan: \
$P (A | B_(2)) = 1 - "0,8" = "0,2"$, \
$P (A | B_(3)) = 1 - "0,75" = "0,25"$, \
$P (A | B_(4)) = 1 - "0,7" = "0,3"$.

Alkalmazzuk a Bayes-tételt: \

$ P (B_(1) | A) = (P (A | B_(1)))/(sum_(i = 1)^(4) P (A | B_(i)) dot.c P (B_(i))) = $

$ ("0,1" dot.c "0,25")/("0,1" dot.c "0,25" + "0,2" dot.c "0,35" + "0,25" dot.c "0,3" + "0,3" dot.c "0,1") = (1)/(8) = "0,125" $

Tehát az ismeretlen játékos 0,125 valószínűséggel csatár.

#strong[9. feladat] Egy kereskedő négy beszállítótól kap árut. Az első a teljes áru mennyiségének a felét, a másodiktól a negyedét, a harmadiktól és a negyediktől egyaránt a nyolcadát szerzi be. Tapasztalata szerint a legnagyobb szállítótól kapott áru 60%-a első osztályú, a többi másodosztályú. A másodiknál ez az arány 50-50%, a maradék kettőnél 40-60%. A készletéből választott áru mekkora valószínűséggel lesz első osztályú?

#strong[Megoldás:] Tekintsük a következő eseményeket: \
$B_(1)$: az árut az első szállító hozta \
$B_(2)$: az árut a 2. szállító hozta \
$B_(3)$: az árut a 3. szállító hozta \
$B_(4)$: az árut a 4. szállító hozta \
A: a választott áru első osztályú

A feladat szövege szerint az első szállító a teljes mennyiség felét adja, tehát annak a valószínűsége, hogy egy véletlenszerűen választott áru tőle származik: $P (B_(1)) = "0,5"$. Hasonlóan: $P (B_(2)) = "0,25"$, $P (B_(3)) = P (B_(4)) = "0,125"$.

Az elsőtől kapott áru 60%-a első osztályú, a többi másodosztályú. Vagyis feltéve, hogy egy áru az 1. szállítótól származik, az 0,6 valószínűséggel első osztályú. Tehát: $P (A | B_(1)) = "0,6"$. Hasonlóan a többire: $P (A | B_(2)) = "0,5"$, $P (A | B_(3)) = "0,4"$, $P (A | B_(4)) = "0,4"$.

Most már felírhatjuk a teljes valószínűség tételét: \

$ P (A) = sum_(i = 1)^(4) P (A | B_(i)) dot.c P (B_(i)) = "0,6" dot.c "0,5" + "0,5" dot.c "0,25" + "0,4" dot.c "0,125" + "0,4" dot.c "0,125" = "0,525" $.

Tehát a kereskedőtől vett áru 0,525 valószínűséggel első osztályú.

#strong[10. feladat] Az előbb említett kereskedő a reklamációk miatt szeretné kideríteni, hogy egy véletlenszerűen választott másodosztályú áru mekkora valószínűséggel származik az egyes beszállítóktól. Segítsünk neki!

#strong[Megoldás:] A kérdés az, mi annak a valószínűsége, hogy az áru az 1. (2., 3., 4.) szállítótól származik, feltéve, hogy másodosztályú.

Használjuk fel az előző példa jelöléseit. Mivel csak első és másodosztályú áru fordul elő, ezért $overline(A)$ jelöli azt az eseményt, hogy az áru másodosztályú. Ezek szerint a következő valószínűségeket kell meghatározni: $P (B_(1) | overline(A))$, $P (B_(2) | overline(A))$, $P (B_(3) | overline(A))$, $P (B_(4) | overline(A))$.

Az előző példából ismertek az alábbi valószínűségek: $P (B_(1)) = "0,5"$, $P (B_(2)) = "0,25"$, $P (B_(3)) = "0,125"$, $P (B_(4)) = "0,125"$, $P (A) = "0,525"$, tehát $P (overline(A)) = 1 - P (A) = "0,475"$.

Mivel mindenki csak első vagy másodosztályú árut hoz, ezért \
$P (overline(A) | B_(1)) = 1 - P (A | B_(1)) = "0,4"$, \
$P (overline(A) | B_(2)) = 1 - P (A | B_(2)) = "0,5"$, \
$P (overline(A) | B_(3)) = 1 - P (A | B_(3)) = "0,6"$, \
$P (overline(A) | B_(4)) = 1 - P (A | B_(4)) = "0,6"$.

Most már minden adott a Bayes-tétel alkalmazásához: \

$ P (B_(1) | overline(A)) = (P (overline(A) | B_(1)) dot.c P (B_(1)))/(sum_(i = 1)^(4) P (overline(A) | B_(i)) dot.c P (B_(i))) = ("0,4" dot.c "0,5")/("0,4" dot.c "0,5" + "0,5" dot.c "0,25" + "0,6" dot.c "0,125" + "0,6" dot.c "0,125") = ("0,2")/("0,475") = "0,421" $
 \

$ P (B_(2) | overline(A)) = (P (overline(A) | B_(2)) dot.c P (B_(2)))/(sum_(i = 1)^(4) P (overline(A) | B_(i)) dot.c P (B_(i))) = ("0,5" dot.c "0,25")/("0,475") = ("0,125")/("0,475") = "0,263" $
 \

$ P (B_(3) | overline(A)) = (P (overline(A) | B_(3)) dot.c P (B_(3)))/(sum_(i = 1)^(4) P (overline(A) | B_(i)) dot.c P (B_(i))) = ("0,6" dot.c "0,125")/("0,475") = ("0,075")/("0,475") = "0,158" $
 \

$ P (B_(4) | overline(A)) = (P (overline(A) | B_(4)) dot.c P (B_(4)))/(sum_(i = 1)^(4) P (overline(A) | B_(i)) dot.c P (B_(i))) = ("0,6" dot.c "0,125")/("0,475") = ("0,075")/("0,475") = "0,158" $

== Ellenőrző feladatok

#strong[1. Egy középiskolában 4 érettségiző osztály van. Az egyikben a tanulók negyede, a másikban fele, a harmadikban és a negyedikben ötöde vizsgázott jelesre matematikából. Minden osztályba ugyanannyian járnak. Mennyi a valószínűsége, hogy egy véletlenszerűen választott érettségiző diák jelesre vizsgázott?]

#emph[a)]0,2432

#emph[b)]0,2500

#emph[c)]0,2174

#emph[d)]0,2875

#emph[Helyes válasz: d)]

#strong[2. Egy üzemben 3 munkás szortírozza az elkészült termékeket. Az egyik 0,05 valószínűséggel hibázik a minősítéskor, a második és a harmadik rendre 0,03, illetve 0,02 valószínűséggel. Egy óra alatt az első átlagosan 28, a második 36, a harmadik 42 terméket vizsgál meg. Ha az üzem termékei közül véletlenszerűen választunk egyet, akkor mi a valószínűsége, hogy az hibás minősítést kapott?]

#emph[a)]0,033

#emph[b)]0,031

#emph[c)]0,106

#emph[d)]0,096

#emph[Helyes válasz: b)]

#strong[3. Egy városban a keresőképes lakosság 28%-a rendelkezik diplomával. A munkanélküliek aránya a diplomások között 5,3%, a többiek között 7,8%. Ha véletlenszerűen kiválasztunk egy embert, mekkora a valószínűsége, hogy ő munkanélküli?]

#emph[a)]0,0632

#emph[b)]0,0655

#emph[c)]0,0710

#emph[d)]0,0682

#emph[Helyes válasz: c)]

#strong[4. Az előző feladatban szereplő városban találkoztunk egy emberrel. Megtudtuk, hogy nincs munkája. Mi a valószínűsége, hogy rendelkezik diplomával?]

#emph[a)]0,234

#emph[b)]0,838

#emph[c)]0,280

#emph[d)]0,209

#emph[Helyes válasz: d)]

#strong[5. Egy nemzetközi kézilabda-kupában a legjobb nyolc közé 1 magyar, 2 spanyol, 2 német, 2 orosz és 1 szlovén csapat jutott, vaksorsolással (kiemelés nélkül) párosítják őket. A magyar csapat spanyol ellenféllel szemben 0,2, némettel szemben 0,5, orosszal szemben 0,45, a szlovénnal szemben pedig 0,7 valószínűséggel szerepel sikeresen. Mi a valószínűsége, hogy továbbjut a magyar gárda?]

#emph[a)]0,428

#emph[b)]0,462

#emph[c)]0,264

#emph[d)]0,356

#emph[Helyes válasz: a)]

#strong[6. Feltéve, hogy a fenti magyar csapat továbbjutott, mi a valószínűsége, hogy orosz ellenfelet ejtett ki?]

#emph[a)]0,300

#emph[b)]0,450

#emph[c)]0,225

#emph[d)]0,150

#emph[Helyes válasz: a)]

#strong[7. Feltéve, hogy nem jutott tovább a magyar csapat, mi a valószínűsége, hogy papíron nála erősebbtől kapott ki?]

#emph[a)]0,924

#emph[b)]0,675

#emph[c)]0,462

#emph[d)]0,337

#emph[Helyes válasz: b)]

A leckét befejeztem.
