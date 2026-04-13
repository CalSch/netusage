set datafile separator ','
set terminal kittycairo size 1000,800

set xdata time
set timefmt '%Y-%m-%dT%H:%M:%S'

set key autotitle columnhead
set key right bottom

set xlabel 'Time'
set ylabel 'GB'

set grid ls 100

plot '/var/lib/netusagehist.csv' using 1:($2/1e9) with lines, '' using 1:($3/1e9) with lines
