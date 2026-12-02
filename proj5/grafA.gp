reset

set terminal pngcairo enhanced color size 1200, 900
set output "grafA.png"

set title "Dinâmica de G(x) para r = 1.0d0"
set ylabel "G(x)"
set xlabel "x"
set grid
set size ratio -1

plot "arq1_out.dat" using 2:1 with lines lc rgb "navy" notitle

unset output
