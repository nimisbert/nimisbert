/**
 * @file ex04.c
 * @brief Numeric application of the fourier series of a pulse.
 * 
 * Check for validity of analytic formula with a numeric exemple.
 * 
 * @author NeddLudd
 * @note license MIT
 **/
#include <stdio.h>
#include <math.h>

#define TAU0 (2*M_PI)

typedef double f64;		// To shorten code.
typedef struct c64_ {	// Complex double.
	f64 r, i;
} c64;

f64 fx(f64 t)
{
	if (-TAU0/2 < t && t < -3*TAU0/8) {
		return 0;
	} else if (-3*TAU0/8 <= t && t <= -TAU0/4) {
		return 1;
	} else if (-TAU0/4 <= t && t < TAU0/4) {
		return 2;
	} else if (TAU0/4 <= t && t <= 3*TAU0/8) {
		return 1;
	} else if (3*TAU0/8 < t && t <= TAU0/2) {
		return 0;
	}
	return 0;
}

c64 X0(void) 
{
	c64 z = { 5./4., 0.0 };
	return z;
}

c64 Xk(int k) 
{
	f64 w0 = 2 * M_PI / TAU0;
	c64 z = { (1./2.) * sin(k*w0*TAU0/4)/(k*w0*TAU0/4) + (3./4.) * sin(k*w0*3*TAU0/8)/(k*w0*3*TAU0/8), 0 };
	return z;
}

c64 c_exp(f64 x)
{
	c64 z = { cos(x), sin(x) };
	return z;
}

c64 c_add(c64 z1, c64 z2)
{
	c64 z3 = { z1.r + z2.r, z1.i + z2.i };
	return z3;
}

c64 c_mul(c64 z1, c64 z2)
{
	c64 z3 = { 
		z1.r * z2.r - z1.i * z2.i,
		z1.r * z2.i + z1.i * z2.r
	};
	return z3;
}

c64 fourier_serie(f64 x, int N)
{
	c64 S = X0();
	
	for (int k = -N; k <= -1; k++) {
		S = c_add(S, c_mul(Xk(k), c_exp(k * x)));
	}
	for (int k = 1; k <= N; k++) {
		S = c_add(S, c_mul(Xk(k), c_exp(k * x)));
	}
	
	return S;
}

f64 c_module(c64 z)
{
	return sqrt( z.r * z.r + z.i * z.i );
}

int main(void)
{
	int N = 16;					// Size of the fourier serie sum.
	int M = 256;				// "Sampling" of f(x).
	f64 eps = 0.0;				// Approximation absolute error.
	f64 t, y;					// Function variable and its value.
	c64 ys = {0, 0};			// Fourier serie value at x.
	f64 w0 = 2 * M_PI / TAU0;	// Periodic signal's pulsation	
		
	printf("#x y R(ys) eps\n");
	for (int i = 0; i < M; i++) { // O(M)
		t = -(TAU0/2) + TAU0 * i / M;
		y = fx(t);
		ys = fourier_serie(w0 * t, N); // O(N)
		printf("%lf %lf %lf %lf\n", t, y, ys.r, fabs(ys.r - y));
	}
	printf("\r\n\n");
	
	printf("# k*w0 Amplitude Phase\n");
	for (int k = -N; k <= N; k++) {
		c64 xk = (k == 0) ? X0() : Xk(k);
		f64 Ak = 2*c_module(xk);
		f64 phik = (xk.r < 0) ? -M_PI : 0.0;
		printf("%lf %lf %lf %lf+j%lf\n", w0*k, Ak, phik, xk.r, xk.i);
	}
	
	return 0;
}
