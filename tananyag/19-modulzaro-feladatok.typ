// Forrás: lesson18.html — Modulzáró feladatok
= Modulzáró feladatok

#strong[1. Egy pakli kártyából négyszer húzunk visszatevéssel. Jelentse $ξ$ a kihúzott ászok számát. Ekkor $ξ$ eloszlása:]

#emph[a)]
$ ξ: \{mat(delim: #none, (1), (2), (3), (4); (), (), (), (); ((1)/(8)), ((3)/(8)), ((3)/(8)), ((1)/(8))) $

#emph[b)]
$ ξ: \{mat(delim: #none, (0), (1), (2), (3), (4); (), (), (), (), (); ((((7)/(8)))^(4)), ((1)/(8) dot.c (((7)/(8)))^(3)), ((((1)/(8)))^(2) dot.c (((7)/(8)))^(2)), ((((1)/(8)))^(3) dot.c (7)/(8)), ((((1)/(8)))^(4))) $

#emph[c)]
$ ξ: \{mat(delim: #none, (0), (1), (2), (3), (4); (), (), (), (), (); ((7^(4))/(8^(4))), ((4 dot.c 7^(3))/(8^(4))), ((6 dot.c 7^(2))/(8^(4))), ((4 dot.c 7)/(8^(4))), ((1)/(8^(4)))) $

#emph[d)]
$ ξ: \{mat(delim: #none, (0), (1), (2), (3), (4); (), (), (), (), (); ((7^(4))/(8^(4))), ((7^(3))/(8^(4))), ((2 dot.c 7^(3))/(8^(4))), ((4 dot.c 7)/(8^(4))), ((1)/(8^(4)))) $

1 pont

#strong[2. A $ξ$ valószínűségi változó eloszlásfüggvénye: 
$ F (x) = \{binom((1 - (16)/(x^(2)), "ha" x > 4), (0 "különben")) $. Ekkor $P (ξ > 6 | ξ < 8) =?$]

#emph[a)]
$ (7)/(27) $

#emph[b)]
$ (20)/(27) $

#emph[c)]
$ (7)/(9) $

#emph[d)]
$ (2)/(9) $

1 pont

#strong[3. A $ξ$ valószínűségi változó sűrűségfüggvénye: 
$ f (x) = \{binom(((a)/(x^(6)), "ha" x > 3), (0 "különben")) $. Ekkor $a$=?]

#emph[a)]
$ (1)/(1215) $

#emph[b)]1215

#emph[c)]
$ (243)/(5) $

#emph[d)]
$ (5)/(243) $

1 pont

#strong[4. A $ξ$ valószínűségi változó eloszlásfüggvénye: 
$ F (x) = \{mat(delim: #none, ("0," "ha" x <= 2); ((x^(2) - 4)/(32), "ha 2" < x <= 6); ("1," "ha" x > 6)) $. Ekkor $ξ$ várhatóértéke és szórása:]

#emph[a)]
$ M (ξ) = (13)/(3), "" D (ξ) = sqrt(20) $

#emph[b)]
$ M (ξ) = (13)/(3), "" D (ξ) = (11)/(9) $

#emph[c)]
$ M (ξ) = (13)/(3), "" D (ξ) = (11)/(3) $

#emph[d)]
$ M (ξ) = (13)/(3), "" D (ξ) = (sqrt(11))/(3) $

1 pont

#strong[5. Legyen $ξ$ Poisson-eloszlású valószínűségi változó, a várható értéke pedig legyen 3. Ekkor $P (ξ <= 2) =?$]

#emph[a)]0,4232

#emph[b)]0,1991

#emph[c)]0,2240

#emph[d)]0,5767

1 pont

#strong[6. Egy üzemben gyártott termékek hossza normális eloszlású valószínűségi változó 100 cm várható értékkel és 0,8 cm szórással. Az elkészült termékek átlagosan hány százaléka lesz 102 cm-nél hosszabb?]

#emph[a)]0,0062

#emph[b)]0,62

#emph[c)]0,9938

#emph[d)]6,2

1 pont

#strong[7. Egy téglalap egyik oldala 2$ξ$, másik oldala 5$ξ$, ahol $ξ$ egyenletes eloszlású valószínűségi változó az $(1; 4)$ intervallumon. Ekkor a téglalap területének várható értéke:]

#emph[a)]62,5

#emph[b)]85

#emph[c)]210

#emph[d)]70

1 pont

#strong[8. Egy valószínűségi változó várható értéke 140, szórása 7. Annak valószínűsége, hogy a valószínűségi változó értéke 120 és 160 közé esik (a Csebisev-egyenlőtlenséggel becsülve):]

#emph[a)]legfeljebb 0,8775

#emph[b)]legalább 0,8775

#emph[c)]legfeljebb 0,1225

#emph[d)]legalább 0,1225

1 pont

9. A $ξ$ és $η$ valószínűségi változók együttes eloszlását az alábbi táblázat adja meg:

#{
set text(size: 8pt)
table(
  columns: 4,
  inset: 3.5pt,
  stroke: 0.4pt,
  [$η$#emph[#strong[\\]]$ξ$],
  [#strong[-1]],
  [#strong[0]],
  [#strong[1]],
  [#strong[-1]],
  [0,1],
  [0,05],
  [0,15],
  [#strong[0]],
  [0,1],
  [0,2],
  [0,1],
  [#strong[1]],
  [0,15],
  [0,05],
  [0,1],
)
}

#strong[$R (ξ, η) =?$]

#emph[a)]-0,1543

#emph[b)]-0,0420

#emph[c)]-0,9523

#emph[d)]-0,3086

1 pont

#strong[10. Egy pakli magyar kártyából húzogatunk lapokat visszatevéssel (sok időnk van, ráérünk). A nagy számok Bernoulli-féle törvénye alapján adjunk becslést arra, hogy legalább hányszor kell húznunk ahhoz, hogy a kihúzott pirosak relatív gyakorisága legalább 0,9 valószínűséggel 0,05-nál kevesebbel térjen el 
$ (1)/(4) $
-től!]

#emph[a)]1000

#emph[b)]812

#emph[c)]38

#emph[d)]750

1 pont
