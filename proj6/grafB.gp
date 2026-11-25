set terminal pdfcairo enhanced color size 10, 8
set output "grafB.pdf"

set title "Órbita com Terra, Júpiter e Sol"
set grid
set key top left
set xlabel "x (UA)"
set ylabel "y (UA)"
set size ratio -1

set object 1 circle at 0, 0 size 0.025 fillcolor rgb "gold" fillstyle solid border
set label 1 "Sol" at 0.04, 0.04

plot "terra1.dat" using 1:2 with lines lw 2 lc rgb "dark-violet" title "Terra-x1", \
     "terra2.dat" using 1:2 with lines lw 2 lc rgb "forest-green" title "Terra-x10", \
     "terra3.dat" using 1:2 with lines lw 2 lc rgb "blue" title "Terra-x100", \
     "terra4.dat" using 1:2 with lines lw 2 lc rgb "red" title "Terra-x1000", \
     "jupit4.dat" using 1:2 with lines lw 2 lc rgb "black" title "Júpiter"

unset output