reset

set terminal pngcairo enhanced color size 1200, 900
set output "grafA1.png"

set title "Dinâmica de G(x) para r = -0.001d0"
set xlabel "x"
set ylabel "G(x)"
set grid

set arrow 1 from -5, 0 to 5,0 nohead dt 2 lc rgb "red"
plot "arq1_out.dat" using 2:1 with lines lc rgb "navy" notitle
unset arrow 1

unset output
