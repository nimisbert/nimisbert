# Dependencies
CC=gcc
GP=gnuplot
SPICE=ngspice
TEX=lualatex

# Fourier Series exemple
fourier.dat: ./src/fourier_series/fourier.c
	$(CC) $< -o ./build/fourier.out -lm
	./build/fourier.out >> ./build/fourier.dat

lorenz.dat: ./src/lorenz_attractor/lorenz.cir
	$(SPICE) -b $<

asset.gif: ./build/fourier.dat
	$(GP) -e "fourier_dataset='./build/fourier.dat'" -e "theme='dark'" ./src/plot.gp
	$(GP) -e "fourier_dataset='./build/fourier.dat'" -e "theme='light'" ./src/plot.gp

asset: asset.gif

clean:
	@rm -rf build/
