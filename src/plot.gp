# @file   plot.gp
# @brief  Plot of my favorite topics for Github README page.
# @author nimisbert
# @date   2026/12/12
# @note   license MIT

if (theme eq 'light') {
	var_background_color = "#FFFFFF"
	var_output_name = "./asset/favorites-light.gif"
	var_border_color = "#000000"
	var_tics_color = "#000000"
	var_grid_color = "#45475A"
	var_text_color = "#000000"
} else {
	var_background_color = "#22282F"
	var_output_name = "./asset/favorites-dark.gif"
	var_border_color = "#CCCCCC"
	var_tics_color = "#CCCCCC"
	var_grid_color = "#45475A"
	var_text_color = "#EEEEEE"
}

set terminal gif animate enhanced size 1200,600 background var_background_color
set output var_output_name

set border lc rgb var_border_color
set tics textcolor rgb var_tics_color
set grid lc rgb var_grid_color lw 1

set key noautotitle
set grid

n = 360
period = 2*pi

do for [i=0:n-1] {
    phase = period*i/n
	
	set multiplot layout 1,2
	
	set xrange [0:2*pi]
	set yrange [-0.5:2.5]
	set title textcolor rgb var_text_color
	set title "Fourier Series approximation"
    plot "./build/fourier.dat" i 0 u ($1-phase-period):2 w l lw 2 lc rgb "#416CC3" notitle, \
        "" i 0 u ($1-phase):2 w l lw 2 lc rgb "#416CC3" notitle, \
        "" i 0 u ($1-phase+period):2 w l lw 2 lc rgb "#416CC3" notitle, \
        "" i 0 u ($1-phase+2*period):2 w l lw 2 lc rgb "#416CC3" notitle, \
        "" i 0 u ($1-phase-period):3 w l lw 2 lc rgb "#81C276" notitle, \
        "" i 0 u ($1-phase):3 w l lw 2 lc rgb "#81C276" notitle, \
        "" i 0 u ($1-phase+period):3 w l lw 2 lc rgb "#81C276" notitle, \
        "" i 0 u ($1-phase+2*period):3 w l lw 2 lc rgb "#81C276" notitle
    unset xrange
    unset yrange
    
    set view 60, i*360/n  
    set xyplane 0
    set title "Lorenz Attractor circuit"
	splot "./build/lorenz.dat" u 2:4:($6 * 0 -2) with lines linecolor rgb "#416CC3", \
          "" u 2:4:6 with lines linecolor rgb "#81C276"
	unset view
	unset xyplane
	
	unset multiplot
}

set output
