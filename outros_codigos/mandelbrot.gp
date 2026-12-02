reset

set terminal pngcairo enhanced color size 6400, 4800
set output "mandelbrot.png"

set title "Mandelbrot"
set xlabel "Re(z)"
set ylabel "Im(z)"
set grid
set size ratio -1

plot "mandelbrot.dat" using 1:2 with dots lc rgb "navy" notitle

unset output
