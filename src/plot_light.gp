# @file   plot.gp
# @brief  Plot of my favorite topics for Github README page.
# @author nimisbert
# @date   2026/12/12
# @note   license MIT

set terminal gif animate enhanced size 1200,600
set output "./asset/favorites-light.gif"
set key noautotitle
set grid

n = 120
period = 2*pi

do for [i=0:n-1] {
    phase = period*i/n

	set xrange [0:2*pi]
	set yrange [-0.5:2.5]
	set title "Fourier Series"
    plot "./build/fourier.dat" i 0 u ($1-phase-period):2 w l lc rgb "#416CC3" notitle, \
        "" i 0 u ($1-phase):2 w l lc rgb "#416CC3" notitle, \
        "" i 0 u ($1-phase+period):2 w l lc rgb "#416CC3" notitle, \
        "" i 0 u ($1-phase+2*period):2 w l lc rgb "#416CC3" notitle, \
        "" i 0 u ($1-phase-period):3 w l lc rgb "#81C276" notitle, \
        "" i 0 u ($1-phase):3 w l lc rgb "#81C276" notitle, \
        "" i 0 u ($1-phase+period):3 w l lc rgb "#81C276" notitle, \
        "" i 0 u ($1-phase+2*period):3 w l lc rgb "#81C276" notitle
}
set output
