# Dependencies
CC=gcc
GP=gnuplot
SPICE=ngspice
TEX=lualatex

# Fourier Series exemple
fourier.dat: ./src/fourier_series/fourier.c
	$(CC) $< -o ./build/fourier.out -lm
	./build/fourier.out >> ./build/fourier.dat


asset.gif: ./build/fourier.dat
	$(GP) -e "fourier_dataset='./build/fourier.dat'" ./src/plot_dark.gp
	$(GP) -e "fourier_dataset='./build/fourier.dat'" ./src/plot_light.gp

asset: asset.gif

clean:
	@rm -rf build/
