reset

set terminal pngcairo enhanced color size 12800, 9600
set output "m2.png"

set title "Mandelbrot"
set xlabel "Re(z)"
set ylabel "Im(z)"
set grid front
set size ratio -1
unset colorbox

# Define 0 como branco (fundo) e 1 como azul marinho (fractal)
set palette defined (0 "white", 1 "navy")

# Mesmos limites usados no Fortran
xmin = -2.0; xmax = 1.0
ymin = -1.0; ymax = 1.0
dx = (xmax - xmin) / (12800.0 - 1.0)
dy = (ymax - ymin) / (9600 - 1.0)

plot "mandelbrot.bin" binary array=(12800, 9600) format="%int8" \
     origin=(xmin,ymin) dx=dx dy=dy with image notitle

unset output
