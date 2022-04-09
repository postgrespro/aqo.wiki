set terminal png size 500,500
set output 'job_10min_limit.png'
set title 'JOB queries execution'
set xlabel "Query number"
set ylabel "Execution time, min"
set grid
set style line 4 ps 2 pt 7 pi 2 lc black
plot "JOB_pass_10min_limit.txt" using ($1):($3/60000) with points ls 4 notitle