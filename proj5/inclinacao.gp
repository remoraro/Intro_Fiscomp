reset

set terminal pngcairo enhanced color size 1200, 900
set output "inclinacao.png"

set title "Dinâmica de G(x) para r = 1.0d0"
set ylabel "ln|x_i - x_r^*|"
set xlabel "i"
set grid
set size ratio -1

plot "convergencia_r28.dat" using 1:2 with lines lc rgb "navy" notitle

unset output
