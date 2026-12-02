reset

set terminal pngcairo enhanced color font "Arial,24" size 2400, 1800
set output "temporal.png"

set multiplot
set origin 0, 0
set size 1, 1
set title "Dinâmica de x_i para r = 1.0d0, r = 2.0d0, r = 3.0d0" font "Arial,30"
set key top left font "Arial,20"
set xlabel "i" font "Arial,24"
set ylabel "x_i" font "Arial,24"
set tics font "Arial,20"
set grid
set xrange [1:1000]
set yrange [0:0.8]

plot "tempo1.dat" using 1:2 with lines lc rgb "navy" title "r = 1", \
     "tempo2.dat" using 1:2 with lines lc rgb "dark-green" title "r = 2", \
     "tempo3.dat" using 1:2 with lines lc rgb "red" title "r = 3"

set origin 0.44, 0.08
set size 0.54, 0.54
set title "Zoom: 0 <= i <= 50" font "Arial,18"
unset key
set xlabel "i" font "Arial,16"
set ylabel "x_i" font "Arial,16"
set tics font "Arial,14"
set xrange [0:50]
set yrange [0:0.8]

plot "tempo1.dat" using 1:2 with lines lc rgb "navy" title "r = 1", \
     "tempo2.dat" using 1:2 with lines lc rgb "dark-green" title "r = 2", \
     "tempo3.dat" using 1:2 with lines lc rgb "red" title "r = 3"

unset multiplot
unset output
