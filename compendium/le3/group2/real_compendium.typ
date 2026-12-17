#import "../../../template.typ": project
#show: project.with(
  title: "Crank-Nicolson Scheme and Time-Independent PDEs: \n Solved Problems",
  contributor: "Real, Karl Benedict C.",
  date: "December 7, 2026",
)

#show bibliography: set heading(numbering: none)

#import "@preview/zebraw:0.6.3": *
#show: zebraw

#set heading(numbering: none)
#set math.mat(delim: "[")

#set heading(numbering: "1.1")
#counter(heading).update((2, 1))

== Real

#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, stroke: 0.5pt + luma(150), width: 100%)[
*Compedium Problem 1: Crank-Nicolson Scheme on the heat-conduction equation.*
#line(length: 100%)
*Reference*: Adapted from _Numerical Methods for Engineers (7th ed.)_ #cite(<chapra2015numerical>)

*Problem Statement:*

Consider the _heat-conduction equation_
$
  c (partial^2 T)/(partial x^2) = (partial T)/(partial t)
$
with boundary conditions $T_0^(k+1)=f_0(t^(k+1))$ and $T_(m+1)^(k+1)=f_(m+1) (t^(k+1))$. Derive its Crank-Nicolson scheme by discretizing $x$ and $t$ by $Delta x$ and $Delta t$, respectively, and by using forward difference approximation on first derivative(s), and central difference approximation on second derivative(s). Specifically, derive the SLE formed using the scheme. 
]

=== Solution
The approximation of the temporal first derivative ($T_t$) is
$
  T_t approx frac(T_i^(k+1) - T_i^k, Delta t).
$
The second derivative in space can be determined at the midpoint by getting the average of the forward and backward approximations at $t^k$ and $t^(k+1)$:
$
  T_(x x) approx 1/2 [frac(T_(i+1)^(k) - 2T_i^k + T_(i-1)^k, (Delta x)^2) + frac(T_(i+1)^(k+1) - 2T_i^(k+1) + T_(i-1)^(k+1), (Delta x)^2)].
$
Substituting these approximation to the PDE,
$
  c/2 [frac(T_(i+1)^(k) - 2T_i^k + T_(i-1)^k, (Delta x)^2) + frac(T_(i+1)^(k+1) - 2T_i^(k+1) + T_(i-1)^(k+1), (Delta x)^2)] = frac(T_i^(k+1) - T_i^k, Delta t) \
  (c Delta t)/((Delta x)^2) [T_(i+1)^(k) - 2T_i^k + T_(i-1)^k + T_(i+1)^(k+1) - 2T_i^(k+1) + T_(i-1)^(k+1)] = 2T_i^(k+1) - 2T_i^k
$
Let $lambda = (c Delta t)/((Delta x)^2)$ and collect terms on each side:
$
  -2T_i^(k+1) + lambda[T_(i+1)^(k+1) - 2T_i^(k+1) + T_(i-1)^(k+1)] = -2T_i^(k) - lambda[T_(i+1)^(k) - 2T_i^k + T_(i-1)^k] \
  lambda T_(i-1)^(k+1) - 2(1 + lambda) T_i^(k+1) + lambda T_(i+1)^(k+1) = -lambda T_(i-1)^k - 2(1-lambda)T_i^k - lambda T_(i+1)^k
$
For the first interior node $T_1$,
$
  lambda T_(0)^(k+1) - 2(1 + lambda) T_(1)^(k+1) + lambda T_(2)^(k+1) = -lambda T_(0)^k - 2(1-lambda)T_(1)^k - lambda T_(2)^k \
  lambda f_0 (t^(k+1)) - 2(1 + lambda) T_(1)^(k+1) + lambda T_(2)^(k+1) = -lambda f_0(t^(k)) - 2(1-lambda)T_(1)^k - lambda T_(2)^k \
  - 2(1 + lambda) T_(1)^(k+1) + lambda T_(2)^(k+1) = -2(1-lambda)T_(1)^k - lambda T_(2)^k - lambda f_0(t^(k)) - lambda f_0 (t^(k+1)) \
$
For the last interior node $T_m$,
$
  lambda T_(m-1)^(k+1) - 2(1 + lambda) T_m^(k+1) + lambda T_(m+1)^(k+1) = -lambda T_(m-1)^k - 2(1-lambda)T_m^k - lambda T_(m+1)^k \ 
  lambda T_(m-1)^(k+1) - 2(1 + lambda) T_m^(k+1) + lambda f_(m+1)(t^(k+1)) = -lambda T_(m-1)^k - 2(1-lambda)T_m^k - lambda f_(m+1)(t^(k)) \ 
  lambda T_(m-1)^(k+1) - 2(1 + lambda) T_m^(k+1) = -lambda T_(m-1)^k - 2(1-lambda)T_m^k - lambda f_(m+1)(t^(k)) - lambda f_(m+1)(t^(k+1)) \ 
$
Therefore, we get the following matrix SLE solving for unknowns $T_1, T_2, dots, T_m$:
$
  bold(Y) bold(T^((k+1)))= bold(X T^((k))) + bold(b)
$
where
$
  bold(Y) =
  mat(
    -2(1+lambda), lambda, 0, dots, 0;
    lambda, -2(1+lambda), lambda, dots, 0;
    0, lambda, -2(1+lambda), dots, 0;
    dots.v, dots.down, dots.down, dots.down, dots.v;
    0, dots, 0, lambda, -2(1+lambda)
  ), \  
  bold(X) = mat(
    -2(1-lambda), -lambda, 0, dots, 0;
    -lambda, -2(1-lambda), -lambda, dots, 0;
    0, -lambda, -2(1-lambda), dots, 0;
    dots.v, dots.down, dots.down, dots.down, dots.v;
    0, dots, 0, -lambda, -2(1-lambda)
  ), \ 
  bold(b) = mat(
    -lambda f_0(t^(k)) - lambda f_0 (t^(k+1));
    0;
    dots.v;
    0;
    -lambda f_(m+1)(t^(k)) - lambda f_(m+1)(t^(k+1));
  ), quad 
    bold(T^((k))) = mat(
    T_1^(k),
    T_2^(k),
    dots,
    T_m^(k),
  )^top.
$

#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, stroke: 0.5pt + luma(150), width: 100%)[
*Compedium Problem 2: Laplace Equation in a Circle*
#line(length: 100%)
*Reference*: Adapted from _The Laplace Equation_ #cite(<laplace_equation>)

*Problem Statement:*

Consider the Laplace equation $u_(x x) + u_(y y) = 0$ with $x^2 + y^2 < a$, $a in RR$. Using substitutions 
$
  x = r cos theta, quad y = r sin theta
$
the equation can be written using polar coordinates $(r, theta)$ as
$
  (partial^2 u)/(partial r^2) + 1/r (partial u)/(partial r) + 1/r^2 (partial^2)/(partial theta^2) = 0.
$
Using separation of variables, find the solution of the Laplace equation in a circle with radius $r < a$ subject to the boundary condition
$
  u(a, theta) = f(theta), quad
  0 <= theta <= 2pi.
$
]

=== Solution
Let $u(r, theta) = R(r)Theta(theta)$. Then, $u_(r r)=R'' Theta, u_r = R' Theta,$ and $u_(theta theta) = R Theta''$. Substituting yields
$
  R'' Theta + 1/r R' Theta + 1/r^2 R Theta'' = 0 \
  => r^2 R''/R + r R'/R = -Theta''/Theta = lambda
$
where $lambda$ is the separation constant. Thus, we get two ODEs:
$
  r^2 R'' + r R' - lambda R = 0, quad
  Theta'' + lambda Theta = 0.
$
$Theta(theta)$ is solved assuming periodic BCs with period $2pi$. If $lambda < 0$, then no periodic solution exists. If $lambda = 0$, then $Theta$ can be constant. If $lambda = mu^2 > 0$, then
$
  Theta(theta) = A cos (mu theta) + B sin (mu theta),
$
and $Theta$ being periodic with period $2pi$ forces $mu in ZZ$. Therefore,
$
  lambda_n = n^2, quad n = 0, 1, 2, dots, quad
  Theta_n (theta) = A_n cos (n theta) + B_n sin (n theta).
$
This makes the ODE for $R$ become $r^2 R'' + r R' - n^2 R = 0$, which is an Euler equation. Substituting $R = r^s$,
$
  r^2 (r^s)'' + r (r^s)' - n^2 (r^s) = 0 \
  s(s-1)r^(s) + s r^s - n^2 r^s = 0 \ 
  s(s-1) + s - n^2 = 0 \
  s^2 = n^2 => s = plus.minus n.\ 
$
Thus, when $n>0$, $R_n (r) = A r^n + B r^(-n)$. Notice that as $r->0$, $r^(-n) -> infinity$. But $u(r, theta)$ must be finite in the circle. This forces $B=0$ and therefore, $R_n (r) = A r^n$ for $n > 0$.

When $n = 0$, $R(r) = A + B ln r$. And similarly, finite $u(r, theta)$ forces $B = 0$, as $lim_(r->0) (ln r) = infinity$. So, $R(r) = A$ when $n = 0$. 

Therefore, a general solution for $u(r, theta)$ may be written as
$
  u(r, theta) 
  &= sum_(n=0)^infinity R_n (r) Theta_n (theta) \ 
  &= R_0 (r) Theta_0 (theta) + sum_(n=1)^infinity R_n (r) Theta_n (theta) \
  &= A_0 + sum_(n=1)^infinity r^n (A_n cos(n theta) + B_n sin(n theta)) \
$
Using the boundary condition $u(a, theta) = f(theta)$,
$
  f(theta) = u(a, theta) = A_0 + sum_(n=1)^infinity a^n (A_n cos(n theta) + B_n sin(n theta))
$
We obtain Fourier coefficients $A_0, a^n A_n, a^n B_n$ by 
$
  A_0 &= 1/(2pi) integral_0^(2pi) f(phi) d phi \
  a^n A_n &= 1/pi integral_0^(2pi) f(phi) cos(n phi) d phi, quad n=0, 1, 2, dots \
  a^n B_n &= 1/pi integral_0^(2pi) f(phi) sin(n phi) d phi, quad n=1,2,3,dots \
$
Substituting these directly to our general solution for $u$ gives
#set text(size: 10pt)
$
  u(r, theta) 
  &= A_0 + sum_(n=1)^infinity r^n (A_n cos(n theta) + B_n sin(n theta)) \ 
  &= A_0 + sum_(n=1)^infinity r^n/a^n (a^n A_n cos(n theta) + a^n B_n sin(n theta)) \ 
  &= 1/(2pi) integral_0^(2pi) f(phi) d phi + 1/pi sum_(n=1)^infinity r^n/a^n ((integral_0^(2pi) f(phi) cos(n phi) d phi) cos(n theta) + (integral_0^(2pi) f(phi) sin(n phi) d phi) sin(n theta)) \
  &= 1/(2pi) integral_0^(2pi) f(phi) d phi + 1/pi sum_(n=1)^infinity (r/a)^n integral_0^(2pi) f(phi) [cos(n phi) cos(n theta) + sin(n phi) sin(n theta)] d phi \
  &= 1/(2pi) integral_0^(2pi) f(phi) d phi + 1/pi sum_(n=1)^infinity (r/a)^n integral_0^(2pi) f(phi) cos(n phi - n theta) d phi \
  &= 1/(2pi) [integral_0^(2pi) f(phi) d phi + 2 sum_(n=1)^infinity (r/a)^n integral_0^(2pi) f(phi) cos(n phi - n theta) d phi] \
  &= 1/(2pi) integral_0^(2pi) [f(phi) + 2 f(phi) sum_(n=1)^infinity (r/a)^n cos(n phi - n theta)] d phi \
  &= 1/(2pi) integral_0^(2pi) f(phi)[1 + 2 sum_(n=1)^infinity (r/a)^n cos(n phi - n theta)] d phi \
$
#set text(size: 11pt)
We can further simplify by writing $2 cos(n phi - n theta) = e^(i n(phi - theta)) + e^(-i n(phi - theta))$, and using $sum_(n=1)^infinity z^n = z"/"(1-z)$:
$
  1 + 2 sum_(n=1)^infinity (r/a)^n cos(n phi - n theta)
  &= 1 + sum_(n=1)^infinity ((r e^(i (phi - theta)))/a)^n + sum_(n=1)^infinity ((r e^(-i (phi - theta)))/a)^n \
  &= 1 + frac(r e^(i (phi - theta)), a - r e^(i (phi - theta))) + frac(r e^(-i (phi - theta)), a - r e^(-i (phi - theta))) \
  &= frac(a^2 - r^2, a^2 - 2 a r cos(phi - theta) + r^2) \
$
and therefore,
$
  u(r, theta)
  &= frac(a^2-r^2, 2pi) integral_0^(2pi) frac(f(phi), a^2 - 2 a r cos(phi - theta) + r^2) d phi. ^#footnote[Also known as Poisson's formula.]
$

#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, stroke: 0.5pt + luma(150), width: 100%)[
*Compedium Problem 3 (Original Problem): *
#line(length: 100%)

*Problem Statement:*

Electromagnetic wave propagation can be modeled (under certain assumptions) using the Helmholtz equation ($u_(x x)+u_(y y)+lambda u=f(x,y)$):
$
  (partial^2 E)/(partial x^2) + (partial^2 E)/(partial y^2) + k^2/n^2 E = f(x, y)
$
where $k$ is the constant wave number, $n$ is some refractive index distribution, and $f(x, y)$ is some source function @cole2014helmhurts. 

Let $0 <= x, y <= 1$, $h = 1"/"4, k = 2, n = 1, f(x,y)=4$. Given boundary conditions $E(x,0)=E(x,1)=E(y,0)=E(y,1)=0$, solve for the matrix SLE (with 9 unknowns) using three-point central difference approximation on second-order derivatives with $Delta x = Delta y = h$, $x_i = i h, y_j = j h$, $E_(i,j) approx E(x_i, y_j)$, and $f_(i, j)= f(x_i, y_j)$.
]

== Solution
The central difference approximations of $E_(x x)$ and $E_(y y)$ are:
$
  E_(x x) approx frac(E_(i-1, j) - 2E_(i,j) + E_(i+1,j), h^2), quad
  E_(y y) approx frac(E_(i, j-1) - 2E_(i,j) + E_(i,j+1), h^2).
$
Let $lambda = k^2/n^2 = 4$. Substituting,
$
  frac(E_(i-1, j) - 2E_(i,j) + E_(i+1,j), h^2) + frac(E_(i, j-1) - 2E_(i,j) + E_(i,j+1), h^2) + lambda E_(i,j) = f_(i, j) \
  E_(i-1, j) - 2E_(i,j) + E_(i+1,j) + E_(i, j-1) - 2E_(i,j) + E_(i,j+1) + h^2 lambda E_(i,j) = h^2 f_(i, j) \
  (h^2lambda-4)E_(i,j) + E_(i-1, j)  + E_(i+1,j) + E_(i, j-1) + E_(i,j+1) = h^2 f_(i, j) \
  => -3.75E_(i,j) + E_(i-1, j)  + E_(i+1,j) + E_(i, j-1) + E_(i,j+1) = 1 
$
Since we already know $E_(0, j) = E_(4, j) = E_(i, 0) = E_(i,4) = 0$, we only need to know interior points $1 <= i, j <= 3$.
Substituting $(i,j) in {(1,1), (2,1), (3,1), (1,2), (2,2), (3,2), (1,3), (2,3), (3,3)$} gives the SLE
$
  cases(
  -3.75 E_(1,1) + E_(2,1) + E_(1,2) = 1,
  E_(1,1) - 3.75 E_(2,1) + E_(3,1) + E_(2,2) = 1,
  E_(2,1) - 3.75 E_(3,1) + E_(3,2) = 1,
  E_(1,1) - 3.75 E_(1,2) + E_(2,2) + E_(1,3) = 1,
  E_(2,1) + E_(1,2) - 3.75 E_(2,2) + E_(3,2) + E_(2,3) = 1,
  E_(3,1) + E_(2,2) - 3.75 E_(3,2) + E_(3,3) = 1,
  E_(1,2) - 3.75 E_(1,3) + E_(2,3) = 1,
  E_(2,2) + E_(1,3) - 3.75 E_(2,3) + E_(3,3) = 1,
  E_(3,2) + E_(2,3) - 3.75 E_(3,3) = 1,  
  )
$
or in matrix form,
$
  mat(
    -3.75, 1, 0, 1, 0, 0, 0, 0, 0;
    1, -3.75, 1, 0, 1, 0, 0, 0, 0;
    0, 1, -3.75, 0, 0, 1, 0, 0, 0;
    1, 0, 0, -3.75, 1, 0, 1, 0, 0;
    0, 1, 0, 1, -3.75, 1, 0, 1, 0;
    0, 0, 1, 0, 1, -3.75, 0, 0, 1;
    0, 0, 0, 1, 0, 0, -3.75, 1, 0;
    0, 0, 0, 0, 1, 0, 1, -3.75, 1;
    0, 0, 0, 0, 0, 1, 0, 1, -3.75
  ) mat(
    E_(1, 1);
    E_(2, 1);
    E_(3, 1);
    E_(1, 2);
    E_(2, 2);
    E_(3, 2);
    E_(1, 3);
    E_(2, 3);
    E_(3, 3);
  ) = mat(
    1; 1; 1; 1; 1; 1; 1; 1; 1
  )
$

#bibliography("../../../resources/bibs/compendium/le3/real_compendium.bib", style: "apa", full: true)
