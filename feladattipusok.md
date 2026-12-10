# Matematika 3 – feladattípusok

Egy típus = ugyanazokkal a lépésekkel és logikával megoldható feladatok. ★ = szerepel a gyakorló feladatokban vagy próbavizsgán (vizsgaszerű típus).

**Jelölések (forrás):**
- `L5/3` = tananyag 5. lecke, 3. kidolgozott feladat; `L5/E3` = 5. lecke 3. ellenőrző feladat
- `MZ1/4`, `MZ2/4`, `MZ3/4` = I., II., III. modulzáró feladatsor 4. feladata
- `Gy12` = gyakorló feladatok 12.; `PV1/3`, `PV2/3` = 1., 2. próbavizsga 3. feladata
- `K1/3` = 1. konzultáció 3. feladata
- `S 2.5` = segédanyag (Harmati) 2.5. Példa/Feladat
- `J 2.1` = jegyzet (Hajba–Harmati–Környei–Szalay) 2.1. feladat; `J 2-1ö` = önálló feladat; `J L5/3` = 5. lecke ellenőrző/modulzáró 3. kérdése; `J L1p2` = 1. lecke 2. szövegközi példa; `J L1a1` = 1. lecke 1. aktivitás; `J L1/ö1` = leckeközi önellenőrzés


**Összesen 87 számolási feladattípus** (17 témakörben) + elméleti kérdések.


## K – Kombinatorika (darabszám kérdés)

- **K1** Ismétlés nélküli permutáció: n különböző elem sorrendje (n!), esetleg rögzített elemmel (15!+15!)
  - Tananyag: L1/1, L1/2, L1/E1, L2/7
  - Konzultáció: K1/1
  - Segédanyag: S 2.2
  - Jegyzet: J 3.1
- **K2** Ismétléses permutáció: sorrend azonos elemekkel n!/(k1!k2!...)
  - Tananyag: L1/3, L1/4, L1/E3, L1/E4, L1/E7
  - Segédanyag: S 2.3
  - Jegyzet: J 3.2
- **K3** Ismétlés nélküli variáció: k elem kiválasztása sorrendben n!/(n-k)!
  - Tananyag: L1/5, L1/6, L1/10, L1/E5, L1/E8, L2/E6
  - Konzultáció: K1/5
  - Segédanyag: S 2.4
  - Jegyzet: J 3.3
- **K4** Ismétléses variáció: n^k (számjegyek ismétlődhetnek, totó-kitöltések)
  - Tananyag: L1/10, L1/E2, L1/E6, L2/2
  - Konzultáció: K1/3, K1/5
  - Segédanyag: S 2.5
  - Jegyzet: J 3.4
- **K5** Kombináció / szorzatos kombináció: C(n,k), több csoportból C(a,i)*C(b,j) (lottó, kártyaosztás)
  - Tananyag: L1/7, L1/8, L1/9, L1/E9, L2/3, L2/9, L2/E1, L2/E3, L2/E5
  - Konzultáció: K1/4, K1/5
  - Segédanyag: S 2.6
  - Jegyzet: J 3.5
- **K6** Ismétléses kombináció: C(n+k-1,k) (pénz szétosztása)
  - Tananyag: L2/4
  - Segédanyag: S 2.7
  - Jegyzet: J 3.6
- **K7** Esetszétválasztás / komplementer / szita a darabszámban (pl. 0-val nem kezdődő számok, átfedő feltételek "piros vagy ász", azonos színű ruhák kizárása, fixpontmentes)
  - Tananyag: L1/E10, L2/1, L2/6, L2/8, L2/E2, L2/E4, L2/E7, MZ1/1, MZ1/2
  - Konzultáció: K1/2
  - Segédanyag: S 2.16
  - Jegyzet: J 3.7, J L2/1, J L5/4
- **K8** Blokkos és körpermutáció (párok egymás mellett, kerek asztal, párosával sorban)
  - Tananyag: L2/5, L2/7
  - Jegyzet: J L2/3, J L5/3

## E – Eseményalgebra

- **E1** Esemény jelentése / kifejezése műveletekkel (+, ·, −, komplementer, de Morgan)
  - Tananyag: L3/1, L3/2, L3/6, L3/7, L3/E1, L3/E2, L3/E3, L3/E4, L3/E5, L3/E6, L3/E7, L3/E8, MZ1/3
  - Konzultáció: K1/6
  - Segédanyag: S 1.2, S 1.3, S 1.4, S 1.5, S 1.6, S 1.9, S 1.10, S 1.11
  - Jegyzet: J 2-1ö, J 2.1, J 2.2, J L1/1, J L1/2, J L1/3, J L1/ö1, J L1a1, J L1p1, J L1p2, J L1p3, J L1p4, J L5/1
- **E2** Eseményazonosság igazolása átalakítással
  - Tananyag: L3/3, L3/4, L3/5, L3/8
  - Segédanyag: S 1.12, S 1.13
  - Jegyzet: J 2.3, J L1a3, J L1a4

## A – Valószínűség az axiómákból

- **A1** P(A), P(B), P(AB) (vagy A⊂B, AB=Ø) adott → P(A+B), P(A−B), P(Ā), P(Ā+B̄) ...
  - Tananyag: L4/1, L4/2, L4/E1, L4/E2, L4/E3, L4/E4, L4/E5, L4/E6, MZ1/4
  - Segédanyag: S 1.25, S 1.26
  - Jegyzet: J 2.4, J 2.5, J 2.6, J L1/4, J L1/5, J L1/6, J L4/1

## C – Klasszikus / geometriai valószínűség, mintavétel

- **C1** ★ Visszatevés nélküli mintavétel = hipergeometrikus: P = C(s,k)C(m−s,n−k)/C(m,n); "legalább/legfeljebb" összeggel vagy komplementerrel; M = n·s/m
  - Tananyag: L5/1, L5/2, L5/3, L5/5, L5/E2, L5/E3, L5/E7, L5/E8, L12/6, L12/7, L12/10, L12/E5, L12/E6, L12/E7, MZ1/5
  - Gyakorló/próbavizsga: Gy4, Gy5, PV2/1
  - Konzultáció: K1/7
  - Segédanyag: S 2.9, S 2.11, S 2.12, S 2.13, S 2.14, S 4.11, S 6.8, S 6.9, S 8.10, S 8.11
  - Jegyzet: J 3.10, J 9.3, J 9.4, J 9.6, J 11.1, J 11.3, J L2/2, J L2p1, J L5/5, J L11/4, J L11/5, J L11/6, J L15/2
- **C2** ★ Visszatevéses mintavétel = binomiális: P = C(n,k)p^k(1−p)^(n−k); "legalább/legfeljebb" összeggel vagy komplementerrel
  - Tananyag: L5/E1, L12/1, L12/2, L12/8, L12/E1, L12/E2, L12/E3, L12/E4, MZ1/6, MZ2/1
  - Gyakorló/próbavizsga: Gy1, Gy2, Gy3, Gy19, Gy20, PV1/1, PV1/4
  - Konzultáció: K1/8, K1/14, K2/2, K2/3, K2/4, K2/7
  - Segédanyag: S 2.10, S 2.12, S 2.13, S 4.10, S 6.3, S 6.6, S 6.17, S 8.4, S 8.5, S 8.6
  - Jegyzet: J 3.9, J 9.1, J 9.2, J 18.4, J 18.5, J 20-1ö, J 20.1, J 20.2, J L2/4, J L11/1, J L11/2, J L11/3, J L15/1
- **C3** Klasszikus valószínűség sorrendi/ismétléses összes esettel (n^k, n!), gyakran komplementerrel (születésnap, kockák, kártya teteje-alja, verseny sorrendje)
  - Tananyag: L5/4, L5/6, L5/10, L5/11, L5/E4, L5/E5, L5/E6
  - Segédanyag: S 2.8, S 2.15, S 2.16, S 2.17
  - Jegyzet: J 3.7, J 3.8, J 3.9, J 3.11, J 4.3, J L2/3, J L2/5, J L2a1, J L5/3, J L5/4
- **C4** Geometriai valószínűség (hossz/terület arány, találkozási probléma, |x−y|<d)
  - Tananyag: L5/7, L5/8, L5/9, L13/1, MZ1/7
  - Segédanyag: S 2.19, S 2.20, S 2.21, S 2.22, S 2.23, S 2.24
  - Jegyzet: J 3-1ö, J 3.13, J 3.14, J 3.15, J 3.16, J L3/2, J L3/3, J L3/4, J L3/5, J L3p1, J L5/9, J L20/4, J L20/5, J L26/4, J L27/4, J L27/5
- **C5** Hipergeometrikus közelítése binomiálissal: sokaság ≫ n → p=s/m, binomiális képlet
  - Segédanyag: S 2.14, S 8.9, S 8.10, S 8.11
  - Jegyzet: J 3.12, J 11.1, J 11.2, J 11.3, J L14/3, J L14/4, J L15/9

## F – Feltételes valószínűség, függetlenség

- **F1** ★ Feltételes valószínűség definíciója P(A|B)=P(AB)/P(B) (kombinatorikus vagy adott számokból)
  - Tananyag: L6/2, L6/4, L6/5, L6/6, L6/E1, L6/E3
  - Gyakorló/próbavizsga: Gy6
  - Konzultáció: K1/9
  - Segédanyag: S 3.1, S 3.3, S 3.5, S 3.6, S 3.7, S 3.8
  - Jegyzet: J 4.1, J 4.2, J 4.3, J 9.11, J 14.6, J L4/1, J L4/2, J L4p1, J L5/8, J L20/4, J L20/5, J L26/4, J L27/5
- **F2** Szorzási szabály / láncszabály: P(A1A2A3)=P(A1)P(A2|A1)P(A3|A1A2) (sorozatos húzás visszatevés nélkül)
  - Tananyag: L6/1, L6/E2, L6/E4, L6/E5, L6/E6
  - Segédanyag: S 3.10
  - Jegyzet: J 4.4
- **F3** Ismeretlen P(A), P(B) meghatározása feltételes valószínűségekből (egyenletrendszer)
  - Tananyag: L6/3
- **F4** Független események: P(AB)=P(A)P(B), majd A1-es képletek (P(Ā·B), P(A|B)...)
  - Tananyag: L6/7, L6/E7, L6/E8, MZ1/8
  - Segédanyag: S 3.24, S 3.26
  - Jegyzet: J 4.8, J L5/2
- **F5** ★ Független kísérletek sorozata / geometriai eloszlás: "legalább egy" = 1−q^n, "először a k-adiknál" = q^(k−1)p, "több mint k kell" = q^k, független gépek/alkatrészek egyszerre működése
  - Gyakorló/próbavizsga: Gy7, Gy17, Gy18, PV2/2
  - Konzultáció: K1/13, K2/5, K2/6
  - Segédanyag: S 4.9, S 6.11, S 6.12, S 6.13, S 6.14, S 6.15, S 14.15
  - Jegyzet: J 4.9, J 6.2, J 9.5, J 9.6, J 18-3ö, J L4/5, J L12/1, J L12/3, J L15/3, J L23/5
- **F6** Függetlenség ellenőrzése: P(AB) vs P(A)P(B) (több eseménynél páronként és együtt is)
  - Segédanyag: S 3.19, S 3.22
- **F7** Geometriai eloszlás inverze: (1−p)^k = c → k = ln c / ln(1−p) → kerekítés
  - Segédanyag: S 6.11

## T – Teljes valószínűség, Bayes

- **T1** ★ Teljes valószínűség tétele: P(A)=Σ P(A|Bi)P(Bi)
  - Tananyag: L7/1, L7/2, L7/3, L7/9, L7/E1, L7/E2, L7/E3, L7/E5, MZ1/9
  - Gyakorló/próbavizsga: Gy8, Gy9, PV1/2
  - Konzultáció: K1/9, K1/10, K1/11
  - Segédanyag: S 3.12, S 3.15, S 3.17
  - Jegyzet: J 4.5, J 4.6, J 4.7, J L4/3, J L5/6, J L27/6, J L27/7
- **T2** Teljes valószínűség tétele visszafelé: ismeretlen arány p meghatározása P(A)-ból
  - Tananyag: L7/4
- **T3** ★ Bayes-tétel: P(Bi|A)
  - Tananyag: L7/5, L7/6, L7/7, L7/8, L7/10, L7/E4, L7/E6, L7/E7, MZ1/10
  - Gyakorló/próbavizsga: Gy10
  - Konzultáció: K1/10, K1/11, K1/12
  - Segédanyag: S 3.14, S 3.15, S 3.16, S 3.17
  - Jegyzet: J 4.7, J L4/4, J L4a1, J L5/7

## V – Diszkrét valószínűségi változó

- **V1** Diszkrét eloszlás felírása egy kísérletből (értékek + valószínűségek)
  - Tananyag: L8/3, L8/4, L8/5, L8/E4, L8/E5, L8/E6, MZ2/1
  - Konzultáció: K2/1
  - Segédanyag: S 4.8, S 4.9, S 4.10, S 4.11, S 5.4, S 6.8
  - Jegyzet: J 6.1, J 6.2, J 7.9, J 13-1ö, J 15.1, J L6/1, J L8/2, J L9/3, J L10/1
- **V2** Diszkrét eloszlásfüggvény felírása/ábrázolása, valószínűség a táblázatból
  - Tananyag: L9/1, L12/2
  - Segédanyag: S 4.16
  - Jegyzet: J 6.3, J L6/1
- **V3** ★ Diszkrét várható érték és szórás táblázatból: M=Σx p, D²=M(ξ²)−M² (nyereményjáték is)
  - Tananyag: L11/1, L11/2, L11/4, L11/E1, L11/E2
  - Gyakorló/próbavizsga: Gy12, Gy13, Gy14, Gy15, PV2/3
  - Konzultáció: K2/1
  - Segédanyag: S 5.2, S 5.4, S 5.14, S 5.17, S 5.18, S 5.19, S 9.1, S 9.2
  - Jegyzet: J 7.1, J 7.2, J 7.3, J 7.4, J 7.7, J 7.8, J 7.9, J 15-1ö, J 15-3ö, J 15-4ö, J 15.1, J 15.10, J L8/1, J L8/2, J L8/3, J L9/2, J L9/3, J L9/6, J L9p1, J L10/1, J L10/2, J L18/4
- **V4** ★ Várható érték/szórás tulajdonságai képlettel: M(aX+b)=aM+b, D(aX+b)=|a|D, D=√(M(X²)−M²)
  - Tananyag: L11/E8, L11/E9
  - Gyakorló/próbavizsga: Gy11, Gy26, PV1/3, PV2/6
  - Segédanyag: S 5.10, S 5.16
  - Jegyzet: J 7.7, J 7.12, J 7.13, J 13.8, J 15.9, J L9/6, J L10/2
- **V5** Várható érték létezésének vizsgálata: Σ|x|p ill. ∫|x|f divergens-e → nincs M
  - Tananyag: L11/3, L11/7
  - Segédanyag: S 5.3, S 5.7

## S – Folytonos valószínűségi változó

- **S1** Valószínűség eloszlásfüggvényből: P(a≤X<b)=F(b)−F(a), P(X≥a)=1−F(a), P(X=a)=0
  - Tananyag: L9/3, L9/4, L9/E1, L9/E2, L9/E3, L9/E4, L9/E6
  - Konzultáció: K3/1
  - Segédanyag: S 4.19
  - Jegyzet: J 6.4, J 6.5, J 10.4, J 13.5, J 14-5ö, J L6/2, J L6/3, J L6/4, J L7/5, J L10/3, J L17/5
- **S2** ★ Feltételes valószínűség eloszlásfüggvénnyel: P(X>a | X<b) = (F(b)−F(a))/F(b) stb.
  - Tananyag: L9/5, L9/6, L9/E7, L9/E8, L9/E9, L9/E10, MZ2/2
  - Gyakorló/próbavizsga: Gy27, PV1/6
  - Konzultáció: K3/1
  - Segédanyag: S 4.19
  - Jegyzet: J 6.4, J 6.11, J 10.1, J 10.6, J L6/5, J L10/4
- **S3** Eloszlás-/sűrűségfüggvény-e? tulajdonságok ellenőrzése (f≥0, ∫f=1, F monoton, határértékek)
  - Tananyag: L9/E5, L10/4, L10/7, L10/E3, L10/E4
  - Jegyzet: J 6.9, J 14-4ö
- **S4** ★ Sűrűségfüggvény eloszlásfüggvényből (deriválás) vagy eloszlásfüggvény sűrűségfüggvényből (integrálás)
  - Tananyag: L10/1, L10/5, L10/E1, L11/6, MZ2/4
  - Gyakorló/próbavizsga: Gy28
  - Konzultáció: K3/1
  - Segédanyag: S 4.24, S 4.25, S 5.6, S 5.20, S 5.21
  - Jegyzet: J 6.6, J 6.7, J 6.10, J 7.6, J 7.11, J 13.8, J 14-11ö, J 14.8, J L8/5, J L9/5, J L10/5
- **S5** Paraméter meghatározása: ∫f=1 normálásból vagy adott valószínűségből
  - Tananyag: L10/2, L10/3, L10/6, L10/E2, MZ2/3
  - Konzultáció: K3/3
  - Segédanyag: S 4.22, S 4.23, S 5.8
  - Jegyzet: J 6.8, J 6.9, J 7.5, J L7/1
- **S6** ★ Valószínűség sűrűségfüggvényből integrálással ∫_a^b f
  - Tananyag: L10/4, L10/7, L10/E5, L10/E6, L10/E7, L10/E8
  - Gyakorló/próbavizsga: Gy30
  - Konzultáció: K3/2
  - Segédanyag: S 4.25
  - Jegyzet: J 6.11, J L7/2, J L7/3, J L7/4, J L10/6
- **S7** Kvantilis: P(X<a)=p → a (F(a)=p megoldása)
  - Tananyag: L10/5
- **S8** ★ Folytonos várható érték és szórás: M=∫x f, M(X²)=∫x² f, D²=M(X²)−M²
  - Tananyag: L11/5, L11/6, L11/8, L11/E3, L11/E4, L11/E5, L11/E6, L11/E7, MZ2/4
  - Gyakorló/próbavizsga: Gy28, Gy29
  - Konzultáció: K3/2, K3/3
  - Segédanyag: S 5.6, S 5.8, S 5.20, S 5.21
  - Jegyzet: J 7.5, J 7.6, J 7.10, J 7.11, J 7.13, J L8/4, J L8/5, J L9/4, J L9/5, J L10/5, J L10/7, J L10/8
- **S9** Eloszlásfüggvény felírása definícióból: F(x)=P(X<x) intervallumonként (geometriai arányokkal)
  - Tananyag: L9/2
  - Segédanyag: S 4.17

## N – Nevezetes diszkrét eloszlások

- **N1** ★ Binomiális paraméterek: M=np, D=√(np(1−p)), illetve n,p visszaszámolása M-ből és D²-ből
  - Tananyag: L12/8
  - Gyakorló/próbavizsga: Gy16, PV2/4
  - Konzultáció: K2/2
  - Segédanyag: S 6.3, S 6.4, S 6.5
  - Jegyzet: J 9.1, J 9.2, J 15.4, J 20.3, J L11/2
- **N2** ★ Poisson: λ meghatározása (átlag, időarányos átskálázás, λ=D²) → P(X=k), P(X≤k), P(X≥k)
  - Tananyag: L12/3, L12/4, L12/E9, L12/E10, MZ2/5
  - Gyakorló/próbavizsga: Gy21, Gy22, Gy23, Gy24, Gy25, PV1/5, PV2/5
  - Konzultáció: K2/7, K3/6
  - Segédanyag: S 6.19, S 6.20, S 6.21, S 6.22, S 6.23
  - Jegyzet: J 9.9, J 9.11, J 20-1ö, J 20.2, J L12/5, J L12/6, J L15/5
- **N3** Poisson inverz: λ meghatározása P(X=0)-ból (vagy más feltételből), majd további valószínűség
  - Tananyag: L12/5, L12/9, L12/E8
  - Konzultáció: K2/8
  - Segédanyag: S 6.19
  - Jegyzet: J 9.10
- **N4** Negatív binomiális: r-edik sikerig: P(X=r+k)=C(r+k−1,r−1)q^k p^r, M=r/p, D=√(rq)/p
  - Segédanyag: S 6.17
  - Jegyzet: J 9.7, J 9.8, J 20.6, J L12/2, J L12/4, J L15/4
- **N5** Geometriai eloszlás paraméterei: M=1/p, D=√(1−p)/p
  - Segédanyag: S 6.13, S 6.14
- **N6** Független Poisson-változók összege: Poisson(λ1+λ2) (konvolúció)
  - Segédanyag: S 6.24
- **N7** Binomiális közelítése Poisson-eloszlással: n nagy, p kicsi → λ=np
  - Segédanyag: S 8.3, S 8.4, S 8.5, S 8.6
  - Jegyzet: J 11.4, J 11.5, J L14/5, J L14/6

## U/X/G – Nevezetes folytonos eloszlások

- **U1** Egyenletes eloszlás: valószínűség (b−a arány), sűrűség/eloszlásfüggvény felírása
  - Tananyag: L13/1, L13/E1, L13/E2
  - Segédanyag: S 7.2, S 10.15
  - Jegyzet: J 10.1, J 15.12, J 17.4, J L13/1, J L13/2, J L15/7, J L17/4
- **U2** Egyenletes eloszlás paramétereinek (a,b) meghatározása M, D vagy valószínűség alapján
  - Tananyag: L10/8, L13/2, L13/10
  - Jegyzet: J 17.1, J 17.3, J 17.4
- **X1** ★ Exponenciális: λ=1/M (=1/D) → P(X<a)=1−e^(−λa), P(X≥a)=e^(−λa), P(a<X<b)
  - Tananyag: L13/3, L13/7, L13/E3, L13/E5, L15/2
  - Gyakorló/próbavizsga: Gy31, Gy32, Gy33, Gy34, PV1/7
  - Konzultáció: K3/4, K3/5, K3/6, K4/4
  - Segédanyag: S 7.5, S 10.5, S 10.15
  - Jegyzet: J 10.2, J 10.3, J 17.1, J 17.7, J L13/3, J L13/4, J L15/6
- **X2** ★ Exponenciális örökifjú tulajdonság: P(X≥s+t | X≥s)=e^(−λt)
  - Tananyag: L13/7
  - Gyakorló/próbavizsga: Gy35, PV2/7
  - Konzultáció: K3/5
  - Segédanyag: S 7.5, S 7.7
  - Jegyzet: J 10.3
- **X3** Exponenciális inverz: adott valószínűségből λ vagy M meghatározása
  - Tananyag: L13/E4, L13/E6
  - Segédanyag: S 7.6, S 7.7, S 7.8
  - Jegyzet: J 15.5
- **X4** Összetett: exponenciálisból p, majd binomiális (sok alkatrészből legalább k működik)
  - Tananyag: L13/4
  - Segédanyag: S 7.8
- **G1** ★ Normális: standardizálás z=(x−m)/σ, Φ táblázat → P(X<a), P(a<X<b), P(|X−m|<kσ)
  - Tananyag: L13/5, L13/8, L13/E7, L13/E8, L15/4, L15/6, MZ2/6
  - Gyakorló/próbavizsga: Gy37, Gy38, Gy39, PV1/8
  - Konzultáció: K3/7, K3/9, K3/10
  - Segédanyag: S 7.12, S 7.14, S 7.15, S 7.16, S 10.6, S 10.11, S 10.13, S 10.14, S 10.15
  - Jegyzet: J 10.4, J 10.5, J 10.6, J 10.7, J 17-3ö, J 17.3, J 17.4, J L13/5, J L13/6, J L15/8, J L29/2
- **G2** ★ Normális inverz: Φ(z)=p → z → a=m+zσ
  - Gyakorló/próbavizsga: Gy36, Gy40, PV2/8
  - Konzultáció: K3/8, K3/9, K3/10, K3/11
  - Segédanyag: S 7.15, S 14.9
  - Jegyzet: J 10.5, J 18.2, J 20.1, J L13/7
- **G3** Normális paraméter(ek) (σ vagy m és σ) visszakeresése adott valószínűségekből
  - Tananyag: L13/6, L13/9, L13/E9
  - Konzultáció: K3/11
  - Segédanyag: S 7.13, S 7.14
  - Jegyzet: J 10.6

## R – Transzformált valószínűségi változó

- **R1** Diszkrét transzformált (pl. ξ², ξ²+2) eloszlása (azonos értékek valószínűségeit összeadjuk) és várható értéke
  - Tananyag: L14/1, L14/E1
  - Segédanyag: S 9.1, S 9.2
  - Jegyzet: J 13-2ö, J 13.1, J 13.2, J 13.3, J 13.7, J 15.7, J L16/1, J L16/3, J L16/4, J L16/5, J L18/2, J L18/4, J L24/3, J L27/1
- **R2** Folytonos transzformált eloszlás-/sűrűségfüggvénye: G(y)=P(h(ξ)<y)=F(h⁻¹(y)), g=G'
  - Tananyag: L14/2, L14/3, L14/6, L14/7, L14/8, L14/E2, L14/E3, L14/E6, L14/E7, L14/E8
  - Segédanyag: S 9.6, S 9.7, S 9.9
  - Jegyzet: J 13-4ö, J 13.4, J 13.5, J 13.6, J L17/1, J L17/5
- **R3** Transzformált várható értéke: M(h(ξ))=∫h(x)f(x)dx (kocka térfogata, gömb, téglalap területe)
  - Tananyag: L14/3, L14/4, L14/5, L14/E4, L14/E5, MZ2/7
  - Segédanyag: S 9.14, S 9.15
  - Jegyzet: J 13-3ö, J 13-5ö, J 13.8, J 13.9, J L18/5, J L27/2

## M – Egyenlőtlenségek

- **M1** Markov-egyenlőtlenség: P(η≥a) ≤ M(η)/a
  - Tananyag: L15/1, L15/2, L15/E1, L15/E2
  - Segédanyag: S 10.2, S 10.4, S 10.5, S 10.6
  - Jegyzet: J 17-1ö, J 17.1, J 17.2, J 17.3, J 17.6, J 17.7, J L28/2, J L28/3, J L28/4, J L28/5, J L29/1, J L29/4, J L32/1, J L32/2
- **M2** Csebisev-egyenlőtlenség: P(|ξ−m|≥λσ) ≤ 1/λ², illetve P(|ξ−m|<λσ) ≥ 1−1/λ²
  - Tananyag: L15/3, L15/4, L15/5, L15/6, L15/E3, L15/E4, L15/E5, L15/E6, MZ2/8
  - Segédanyag: S 10.9, S 10.10, S 10.11, S 10.13, S 10.14, S 10.15, S 12.20
  - Jegyzet: J 17-2ö, J 17-4ö, J 17-5ö, J 17.4, J 17.5, J 17.6, J 17.7, J 20.1, J L29/1, J L29/3, J L29/4, J L29/5, J L32/1, J L32/3, J L32/4

## J – Több valószínűségi változó

- **J1** Diszkrét együttes eloszlás: peremeloszlás, függetlenség, M(ξη), kovariancia, korrelációs együttható
  - Tananyag: L16/2, L16/3, L16/4, L16/5, L16/E7, MZ2/9
  - Segédanyag: S 11.6, S 11.7, S 11.8, S 11.11, S 11.12, S 11.14, S 11.15, S 12.12, S 12.17, S 12.18, S 15.8
  - Jegyzet: J 14-2ö, J 14.1, J 14.2, J 14.3, J 15-2ö, J 15.1, J 15.6, J 15.7, J 15.14, J L19/3, J L19/4, J L26/3
- **J2** Folytonos együttes sűrűségfüggvény: paraméter (kettős integrál = 1), P tartományra, peremsűrűség, függetlenség (f=f1·f2), M(XY), kovariancia, korreláció kettős integrállal
  - Tananyag: L16/6, L16/7, L16/E8, L16/E9, L16/E10
  - Segédanyag: S 11.23, S 11.25, S 11.28, S 11.29, S 11.33, S 11.34, S 15.9, S 15.10
  - Jegyzet: J 14-7ö, J 14-8ö, J 14-11ö, J 14-12ö, J 14.7, J 14.8, J 14.9, J 15.15
- **J3** Összeg/szorzat várható értéke és szórása: M(ξ+η)=M(ξ)+M(η), független: M(ξη)=M(ξ)M(η), D(ξ+η)=√(D²+D²); korreláció lineáris kapcsolatnál ±1
  - Tananyag: L16/1, L16/3, L16/E1, L16/E2, L16/E3, L16/E4, L16/E5, L16/E6
  - Segédanyag: S 12.1, S 12.6, S 12.16, S 12.17, S 12.18, S 12.20, S 12.21, S 14.10
  - Jegyzet: J 15-1ö, J 15-2ö, J 15-3ö, J 15-5ö, J 15-6ö, J 15-7ö, J 15.1, J 15.2, J 15.3, J 15.4, J 15.5, J 15.6, J 15.7, J 15.8, J 15.9, J 15.10, J 15.11, J 15.12, J 17-5ö, J 17.6, J 20.5, J L23/1, J L23/2, J L23/3, J L23/4, J L23/5, J L24/1, J L24/2, J L24/3, J L25/2, J L25/3, J L25/4, J L25/5, J L27/3, J L27/6, J L27/7, J L27/8, J L32/3, J L32/4
- **J4** Együttes eloszlásfüggvény: F(x,y)=∫∫f esetszétválasztással, f=∂²F/∂x∂y, perem-F határértékkel, P téglalapra F-ből
  - Segédanyag: S 11.24
  - Jegyzet: J 14-3ö, J 14-10ö, J 14-11ö, J 14.4, J 14.5, J 14.6, J 14.7, J 14.10, J L21/4
- **J5** Lineáris regresszió: a=r·D(Y)/D(X), b=M(Y)−a·M(X)
  - Segédanyag: S 15.11
- **J6** Kovariancia: cov=M(XY)−M(X)M(Y) (közös változó transzformáltjainál integrállal), cov(aX+bY, cX+dY) bilinearitással, D²(aX+bY)=a²D²X+b²D²Y+2ab·cov
  - Jegyzet: J 15-8ö, J 15.14, J 15.15, J L27/9

## L – Nagy számok törvényei, határeloszlás

- **L1** Nagy számok törvénye (Csebisev-alak, átlagra): P(|átlag−m|≥ε) ≤ σ²/(nε²) – becslés vagy n meghatározása
  - Tananyag: L17/1, L17/E3
  - Segédanyag: S 12.22, S 13.2, S 13.3
  - Jegyzet: J 18-1ö, J 18-2ö, J 18.1, J 18.2, J 18.3, J 20.4, J L30/2, J L30/4, J L32/5, J L32/6
- **L2** Bernoulli-féle nagy számok törvénye (relatív gyakoriságra): p(1−p)/(nε²) vagy 1/(4nε²) – becslés vagy n
  - Tananyag: L17/2, L17/3, L17/4, L17/5, L17/E1, L17/E2, L17/E7, MZ2/10
  - Segédanyag: S 13.6, S 13.7, S 13.8, S 13.9, S 13.10, S 14.18
  - Jegyzet: J 18.4, J 18.5, J 18.6, J L31/4, J L31/5, J L32/7
- **L3** ★ Központi határeloszlás-tétel / összeg és átlag: D(átlag)=σ/√n, D(összeg)=√n·σ, standardizálás, Φ (normális összegére is)
  - Tananyag: L17/6, L17/7, L17/8, L17/E4, L17/E5, L17/E6
  - Gyakorló/próbavizsga: Gy41, Gy42, Gy43, Gy44, Gy45, PV1/9, PV2/9
  - Konzultáció: K4/1, K4/2, K4/3, K4/4
  - Segédanyag: S 14.7, S 14.8, S 14.9, S 14.10, S 14.11
  - Jegyzet: J 15.13, J 17.2, J 18-1ö, J 18-2ö, J 18.1, J 18.2, J 20.4, J 20.5, J 20.6, J L30/3, J L34/2, J L34/3, J L34/4, J L35/1, J L35/2, J L35/5, J L35/6
- **L4** de Moivre–Laplace: binomiális közelítése normálissal: m=np, σ=√(np(1−p)), ±0,5 korrekció, Φ
  - Segédanyag: S 14.14, S 14.15, S 14.16, S 14.17, S 14.18
  - Jegyzet: J 20-1ö, J 20-2ö, J 20.1, J 20.2, J 20.3, J L33/3, J L33/4, J L35/3
- **L5** Határeloszlás-tétel inverz: ismeretlen n (vagy p) → Φ⁻¹ → (másodfokú) egyenlet √n-re → kerekítés (túlfoglalás)
  - Jegyzet: J 20-2ö, J 20.3, J 20.5, J 20.6, J L35/4

## D – Leíró statisztika

- **D1** ★ Mintajellemzők nyers adatokból: átlag, (korrigált) tapasztalati szórás, medián, terjedelem, középpont
  - Tananyag: L18/1, L18/E1, L18/E2, L18/E3, L18/E4, L18/E5
  - Gyakorló/próbavizsga: Gy46
  - Konzultáció: K4/5
  - Jegyzet: J 23.1, J L37/1, J L37/2
- **D2** ★ Gyakorisági / osztályközös táblázatból: átlag, szórás, medián, hisztogram, tapasztalati eloszlásfüggvény
  - Tananyag: L18/2, L18/3
  - Gyakorló/próbavizsga: Gy47
  - Jegyzet: J 23.2, J L37/3, J L37/4
- **D3** Tapasztalati ↔ korrigált szórás átváltás, elméleti kérdések a becslésekről
  - Tananyag: L18/E6, MZ3/1
  - Jegyzet: J L37/5

## I – Konfidencia-intervallum

- **I1** ★ Várható értékre, ismert σ (vagy nagy n): átlag ± u·σ/√n (egyoldali változat is)
  - Tananyag: MZ3/3, MZ3/4
  - Gyakorló/próbavizsga: Gy48, PV1/10, PV2/10
  - Konzultáció: K4/6, K4/7
  - Jegyzet: J 23.3, J L37/6
- **I2** ★ Várható értékre, ismeretlen σ, kis minta: átlag ± t(n−1)·s*/√n
  - Gyakorló/próbavizsga: Gy49
- **I3** ★ Konfidencia-intervallum szélessége n függvényében (1/√n)
  - Gyakorló/próbavizsga: Gy50
  - Konzultáció: K4/6

## H – Hipotézisvizsgálat

- **H0** ★ Null- és ellenhipotézis felírása, próba kiválasztása, kritikus érték / elfogadási tartomány leolvasása önmagában
  - Tananyag: L19/E1, L19/E2, L20/E1, L20/E2, L20/E3, L20/E7
  - Gyakorló/próbavizsga: Gy51, Gy52, Gy53, Gy56, Gy57, Gy58, Gy59, Gy60, PV1/12, PV2/11, PV2/12
  - Jegyzet: J 22.1, J 22.2, J 22.3, J 24.1, J 24.2, J 24.3, J 24.4, J 24.5, J L36/1, J L36/2, J L36/3, J L38/2, J L38/3, J L38/4, J L38/5
- **H1** ★ Egymintás u-próba (ismert σ, vagy nagy n esetén s*-gal)
  - Tananyag: L19/1, L19/2, L19/3, L19/4, L19/5, L19/6, L19/E5, L19/E6, MZ3/5, MZ3/6
  - Gyakorló/próbavizsga: Gy54, Gy55, PV1/11
  - Jegyzet: J 25.1, J 25.2, J 25.6, J L39/1, J L39/2, J L42/3, J L42/4, J L42/6
- **H2** Egymintás t-próba (ismeretlen σ, kis n, normális)
  - Tananyag: L20/1, L20/2, L20/3, L20/4, L20/E4, L20/E5, MZ3/9
  - Jegyzet: J 25.3, J 25.4, J 25.5, J 25.6, J L39/3, J L39/4, J L39/5, J L39/6, J L42/5
- **H3** Kétmintás u-próba
  - Tananyag: L19/7, L19/8, L19/9, L19/E7, L19/E8, MZ3/7, MZ3/8
  - Jegyzet: J 25.7, J 25.8, J 25.9, J 25.10, J L40/2, J L42/7
- **H4** Kétmintás t-próba (azonos, ismeretlen szórás)
  - Tananyag: L20/5, L20/6, L20/E6, MZ3/10
  - Jegyzet: J 25.11, J L40/1
- **H5** F-próba: Fp = nagyobb s*² / kisebb s*², Fkr táblázatból (n1−1, n2−1), döntés σ1=σ2-ről
  - Jegyzet: J 25.12
- **H6** χ²-illeszkedésvizsgálat: várt gyakoriság npi, χ²=Σ(νi−npi)²/(npi), szabadsági fok r−1 (−becsült paraméterek)
  - Jegyzet: J 26.1, J L42/9
- **H7** χ²-homogenitásvizsgálat: két minta eloszlása azonos-e, szabadsági fok r−1
  - Jegyzet: J 26.2, J 26.3, J L41/4
- **H8** χ²-függetlenségvizsgálat: kontingenciatábla, várt = sorösszeg·oszlopösszeg/n, szabadsági fok (r−1)(s−1)
  - Jegyzet: J 26.4, J L41/3

## Z – Elméleti / fogalmi kérdés (nincs számolási típus)

- **Z** Definíció, tétel, tulajdonság felismerése (igaz/hamis, melyik állítás helyes)
  - Tananyag: L4/E7, L4/E8, L4/E9, L4/E10, L8/1, L8/2, L8/E1, L8/E2, L8/E3, L10/E9, L10/E10, L11/E10, L18/E7, L18/E8, L18/E9, L19/E3, L19/E4, MZ3/2
  - Segédanyag: S 1.1, S 1.7, S 1.8, S 1.15, S 1.19, S 1.21, S 4.2, S 4.3, S 4.5, S 4.6, S 4.13, S 4.14, S 10.3, S 10.12, S 11.3, S 11.4, S 12.4, S 12.14, S 14.3, S 14.4, S 14.5, S 14.6
  - Jegyzet: J 14-1ö, J 14-6ö, J 14-9ö, J 25.6, J L1a2, J L1p5, J L3/1, J L6a1, J L6a2, J L6p1, J L6p2, J L6p3, J L9/1, J L14/1, J L14/2, J L16/2, J L17/2, J L17/3, J L18/1, J L18/3, J L19/1, J L19/2, J L20/1, J L20/2, J L20/3, J L21/1, J L21/2, J L21/3, J L22/1, J L22/2, J L22/3, J L22/4, J L24/4, J L25/1, J L26/1, J L26/2, J L28/1, J L28/5, J L30/1, J L31/1, J L31/2, J L31/3, J L33/1, J L33/2, J L34/1, J L38/1, J L41/1, J L41/2, J L42/1, J L42/2, J L42/8
