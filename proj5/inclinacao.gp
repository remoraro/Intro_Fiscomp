reset

set terminal pngcairo enhanced color font "Arial,24" size 2400, 1800
set output "inclinacauo.png"

set title "Decaimento de ln|x_i - x_r^*| para r = 3.0" font "Arial,30"
set ylabel "ln|x_i - x_r^*|" font "Arial,24"
set xlabel "i" font "Arial,24"
set grid

plot "convergencia_r3.dat" using 1:2 with lines lc rgb "navy" lw 2 notitle

unset output
