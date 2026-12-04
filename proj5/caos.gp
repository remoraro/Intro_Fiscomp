reset

set terminal pngcairo enhanced color font "Arial,64" size 8000, 6000
set output "caos.png"

set title "Diagrama de órbita" font "Arial,120"
set xlabel "r" font "Arial,80"
set ylabel "x" font "Arial,80"
set xrange [2.8:4]
set arrow 1 from 3.00000, 1 to 3.00000, 0 nohead dt 2 lw 2.5 lc rgb "#C97924"
set arrow 2 from 3.44949, 1 to 3.44949, 0 nohead dt 2 lw 2.5 lc rgb "#C97924"
set arrow 3 from 3.54409, 1 to 3.54409, 0 nohead dt 2 lw 2.5 lc rgb "#C97924"
set arrow 4 from 3.56441, 1 to 3.56441, 0 nohead dt 2 lw 2.5 lc rgb "#C97924"
set arrow 5 from 3.56995, 1 to 3.56995, 0 nohead dt 2 lw 2.5 lc rgb "#52616B"
set arrow 6 from 3.82843, 1 to 3.82843, 0 nohead dt 2 lw 2.5 lc rgb "#75589A"
set arrow 7 from 3.84150, 1 to 3.84150, 0 nohead dt 2 lw 2.5 lc rgb "#75589A"

set object 4 rect from 3.6265, graph 0 to 3.6355, graph 1 behind fc rgb "light-red" fs transparent solid 0.25 noborder
set object 8 rect from 3.7385, graph 0 to 3.7445, graph 1 behind fc rgb "light-red" fs transparent solid 0.25 noborder
set object 9 rect from 3.8285, graph 0 to 3.8565, graph 1 behind fc rgb "light-red" fs transparent solid 0.25 noborder

set label 1 "Primeira bifurcacao" at 2.85, 0.70 textcolor rgb "#C97924" font "Arial,80"
set label 2 "Duplicações de período" at 3.34, 0.90 textcolor rgb "#C97924" font "Arial,80"
set label 5 "Início do caos" at 3.572, 0.95 textcolor rgb "#52616B" font "Arial,80"
set label 6 "Janela de período 3" at 3.73, 0.98 textcolor rgb "#75589A" font "Arial,80"

set grid
set key top left

plot "caos.dat" using 1:2 with points ps 0.25 lc rgb "navy" notitle, \
     1 - 1/x with lines dt 2 lw 3 lc rgb "#D17A22" title "Ponto fixo", \
     NaN with boxes fs transparent solid 0.25 lc rgb "light-red" title "Janelas estáveis"

unset output
