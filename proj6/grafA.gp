reset

arquivo = "trajA1_out.dat"
arquivo_areas = "areaA1_out.dat"
stats arquivo using 1 name "Tempo" nooutput
T = Tempo_max
stats arquivo_areas using (($1 == 1) ? $4 : 1/0) nooutput
A1 = STATS_mean
stats arquivo_areas using (($1 == 2) ? $4 : 1/0) nooutput
A2 = STATS_mean
stats arquivo_areas using (($1 == 3) ? $4 : 1/0) nooutput
A3 = STATS_mean
stats arquivo_areas using (($1 == 4) ? $4 : 1/0) nooutput
A4 = STATS_mean
stats arquivo using 2 name "X" nooutput
stats arquivo using 3 name "Y" nooutput
limite_x = abs(X_min) > abs(X_max) ? abs(X_min) : abs(X_max)
limite_y = abs(Y_min) > abs(Y_max) ? abs(Y_min) : abs(Y_max)
limite = 1.1 * (limite_x > limite_y ? limite_x : limite_y)

stats arquivo using (($1 <= T/4) ? $1 : 1/0) nooutput
t1 = STATS_max
stats arquivo using (($1 == t1) ? $2 : 1/0) nooutput
x1 = STATS_mean
stats arquivo using (($1 == t1) ? $3 : 1/0) nooutput
y1 = STATS_mean

stats arquivo using (($1 <= T/2) ? $1 : 1/0) nooutput
t2 = STATS_max
stats arquivo using (($1 == t2) ? $2 : 1/0) nooutput
x2 = STATS_mean
stats arquivo using (($1 == t2) ? $3 : 1/0) nooutput
y2 = STATS_mean

stats arquivo using (($1 <= 3*T/4) ? $1 : 1/0) nooutput
t3 = STATS_max
stats arquivo using (($1 == t3) ? $2 : 1/0) nooutput
x3 = STATS_mean
stats arquivo using (($1 == t3) ? $3 : 1/0) nooutput
y3 = STATS_mean

stats arquivo using (($1 <= T) ? $1 : 1/0) nooutput
t4 = STATS_max
stats arquivo using (($1 == t4) ? $2 : 1/0) nooutput
x4 = STATS_mean
stats arquivo using (($1 == t4) ? $3 : 1/0) nooutput
y4 = STATS_mean

stats arquivo using (($1 == 0) ? $2 : 1/0) nooutput
x0 = STATS_mean
stats arquivo using (($1 == 0) ? $3 : 1/0) nooutput
y0 = STATS_mean

set terminal pdfcairo enhanced color size 11, 8
set output "grafA.pdf"
set multiplot layout 2, 2 rowsfirst title "Órbita elíptica: T dividido em 4, r = 1 UA, V0 = π (pi) UA/ano, Δt = 0.001 anos"
set grid
set xlabel "x (UA)"
set ylabel "y (UA)"
set size ratio -1
set xrange [-limite:limite]
set yrange [-limite:limite]

set object 1 circle at 0, 0 size 0.025*limite fillcolor rgb "gold" fillstyle solid border
set label 1 "Sol" at 0.04*limite, 0.04*limite

set title sprintf("2º quarto: t = %.4f a %.4f anos, Área = %.6f UA^{2}", T/4, T/2, A2)
set arrow 1 from 0, 0 to x1, y1 nohead dt 2 lc rgb "gray"
set arrow 2 from 0, 0 to x2, y2 nohead dt 2 lc rgb "gray"
plot arquivo using (($1 >= T/4 && $1 <= T/2) ? $2 : 1/0):(($1 >= T/4 && $1 <= T/2) ? $3 : 1/0) with lines lw 2 lc rgb "blue" notitle
unset arrow 1
unset arrow 2

set title sprintf("1º quarto: t = 0 a %.4f anos, Área = %.6f UA^{2}", T/4, A1)
set arrow 1 from 0, 0 to x0, y0 nohead dt 2 lc rgb "gray"
set arrow 2 from 0, 0 to x1, y1 nohead dt 2 lc rgb "gray"
plot arquivo using (($1 >= 0 && $1 <= T/4) ? $2 : 1/0):(($1 >= 0 && $1 <= T/4) ? $3 : 1/0) with lines lw 2 lc rgb "blue" title "Trecho da orbita"
unset arrow 1
unset arrow 2

set title sprintf("3º quarto: t = %.4f a %.4f anos, Área = %.6f UA^{2}", T/2, 3*T/4, A3)
set arrow 1 from 0, 0 to x2, y2 nohead dt 2 lc rgb "gray"
set arrow 2 from 0, 0 to x3, y3 nohead dt 2 lc rgb "gray"
plot arquivo using (($1 >= T/2 && $1 <= 3*T/4) ? $2 : 1/0):(($1 >= T/2 && $1 <= 3*T/4) ? $3 : 1/0) with lines lw 2 lc rgb "blue" notitle
unset arrow 1
unset arrow 2

set title sprintf("4º quarto: t = %.4f a %.4f anos, Área = %.6f UA^{2}", 3*T/4, T, A4)
set arrow 1 from 0, 0 to x3, y3 nohead dt 2 lc rgb "gray"
set arrow 2 from 0, 0 to x4, y4 nohead dt 2 lc rgb "gray"
plot arquivo using (($1 >= 3*T/4 && $1 <= T) ? $2 : 1/0):(($1 >= 3*T/4 && $1 <= T) ? $3 : 1/0) with lines lw 2 lc rgb "blue" notitle
unset arrow 1
unset arrow 2

unset multiplot
unset output
