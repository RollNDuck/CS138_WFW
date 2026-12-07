#import "../../../template.typ": project

#show: project.with(
  title: "Crank-Nicolson Scheme and Time-Independent PDEs",
  contributor: "Karl Benedict C. Real",
  date: "Dec 2, 2026",
)

#set math.mat(delim: "[")

= Crank-Nicolson Scheme
FTCS and BTCS only has first-order accurate for time (i.e. has a truncation error of $O(Delta t)$). Can we do better? What if we apply the same concept for central difference method, combining both the forward and backward equations?

== Formula for the Heat Equation
Recall the FTCS and BTCS formulas for the heat equation @ruayavillar2026fda
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150))[
$
  "FTCS:" u_i^(k+1) &= u_i^k + c frac(Delta t, (Delta x)^2) (u_(i+1)^k - 2u_i^k + u_(i-1)^k) \
  "BTCS:" u_i^(k+1) &= u_i^k + c frac(Delta t, (Delta x)^2) (u_(i+1)^(k+1) - 2u_i^(k+1) + u_(i-1)^(k+1)) \
$
]
Getting their average, we get the Crank-Nicolson scheme for the heat equation:
$
  1/2 (2 u_i^(k+1)) = 1/2 (2 u_i^k) + (Delta t)/2
  [underbrace(frac(c, (Delta x)^2) (u_(i+1)^k - 2u_i^k + u_(i-1)^k), f(u^k)) 
  + underbrace(frac(c, (Delta x)^2) (u_(i+1)^(k+1) - 2u_i^(k+1) + u_(i-1)^(k+1)), f(u^(k+1)))] \
  => u_i^(k+1) = u_i^k + frac(Delta t, 2) [f(u^k) + f(u^(k+1))] \
$

== Truncation Error of C-N Scheme for the Heat Equation
Isolating the $f(u)$ functions gives
$
  frac(u_i^(k+1) - u_i^k, Delta t) = 1/2 [f(u^k) + f(u^(k+1))].
$
Notice that this looks the same as the trapezoid rule:
$
  integral_(t_n)^(t_(n+1)) f(t) d t approx (Delta t)/2 [f(t_n) + f(t_(n+1))]
$
which has a truncation error of order $O(Delta t^3)$ @libretexts_numerical_integration. Therefore, the Crank-Nicolson scheme has an error of order $1/(Delta t) O(Delta t^3) = O(Delta t^2)$ (i.e. second-order accurate), which is better than FTCS and BTCS in terms of the time!

== Application Example (Heat Equation)
Consider the heat equation with the following initial and boundary conditions:
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150))[
$
  (partial u)/(partial t) = c (partial^2 u)/(partial x^2), quad 0 <= x <= 1, quad t >= 0 \
  u(0,x)=f(x), quad u(t,0) = alpha, quad u(t,1) = beta.
$
]
We aim to approximate $u_i^(k) approx u(t_k, x_i)$ where $x_i = i Delta x$ and $t_k = k Delta t$. @ruayavillar2026fda

As derived earlier,
$
  u_i^(k+1) = u_i^k + frac(c Delta t, 2(Delta x)^2)
  [(u_(i+1)^k - 2u_i^k + u_(i-1)^k) + (u_(i+1)^(k+1) - 2u_i^(k+1) + u_(i-1)^(k+1))]
$
Let $A = frac(c Delta t, 2(Delta x)^2)$. We separate $u^(k+1)$ and $u^k$:
$
  u_i^(k+1) - A[u_(i+1)^(k+1) - 2u_i^(k+1) + u_(i-1)^(k+1)]
  = u_i^k + A[u_(i+1)^k - 2u_i^k + u_(i-1)^k] \
  -A u_(i-1)^(k+1) + (1 + 2A) u_i^(k+1) - A u_(i+1)^(k+1) = A u_(i-1)^(k) + (1 - 2A) u_i^(k) + A u_(i+1)^(k)
$
Since $x_i = i Delta x, u(t, 0) = alpha, u(t, 1) = beta$, the spatial grid starts at $x_0 = 0$ and ends at $x_N = 1$. Thus,
$
  u_0^k = u_0^(k+1) = alpha, quad
  u_N^k = u_N^(k+1) = beta.
$
We want to calculate other points $i = 1, dots, N-1$.

At $i=1$:
$
  -A u_(0)^(k+1) + (1 + 2A) u_1^(k+1) - A u_(2)^(k+1) = A u_(0)^(k) + (1 - 2A) u_1^(k) + A u_(2)^(k) \
  -A alpha + (1 + 2A) u_1^(k+1) - A u_(2)^(k+1) = A alpha + (1 - 2A) u_1^(k) + A u_(2)^(k) \
  (1 + 2A) u_1^(k+1) - A u_(2)^(k+1) = (1 - 2A) u_1^(k) + A u_(2)^(k) + 2 A alpha
$
At $i = N-1$:
$
  -A u_(N-2)^(k+1) + (1 + 2A) u_(N-1)^(k+1) - A u_(N)^(k+1) = A u_(N-2)^(k) + (1 - 2A) u_(N-1)^(k) + A u_(N)^(k) \
  -A u_(N-2)^(k+1) + (1 + 2A) u_(N-1)^(k+1) - A beta = A u_(N-2)^(k) + (1 - 2A) u_(N-1)^(k) + A beta \
  -A u_(N-2)^(k+1) + (1 + 2A) u_(N-1)^(k+1) = A u_(N-2)^(k) + (1 - 2A) u_(N-1)^(k) + 2 A beta \
$
Thus, we can construct a matrix equation (similar to FDA):
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150))[
$
  underbrace(mat(
    1+2A, -A, 0, dots, 0;
    -A, 1+2A, -A, dots, 0;
    0, -A, 1+2A, dots, 0;
    dots.v, dots.v, dots.down, dots.down, -A;
    0, dots, 0, -A, 1+2A
  ), bold(C)) 
  underbrace(mat(
    u_1^(k+1);
    u_2^(k+1);
    dots.v;
    u_(N-2)^(k+1);
    u_(N-1)^(k+1);
  ), bold(u)) = 
  underbrace(mat(
    1-2A, A, 0, dots, 0;
    A, 1-2A, A, dots, 0;
    0, A, 1-2A, dots.down, 0;
    dots.v, dots.v, dots.down, dots.down, A;
    0, dots, 0, A, 1-2A 
  ), bold(D)) + 
  underbrace(mat(
    2 A alpha; 0; dots.v; 0; 2 A beta
  ), bold(b))
$
]
Using the initial condition: $u(0,x)=f(x)$,
$
  u_i^(0) approx u(t_0, x_i) = u(0, x_i) = f(x_i).
$
Therefore, we get a starting vector for our matrix scheme:
$
  bold(u)^(0) = mat(f(x_1); f(x_2); dots.down; f(x_(N-2)); f(x_(N-1)))
$
and we can now solve for $bold(C) bold(u)^(1) = D bold(u)^0 + bold(b)$ (and the rest of the iterations).

= Time-Independent PDEs
Consider ellipic PDEs such as Helmholtz
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150))[
$
  u_(x x) + u_(y y) + lambda u = f(x, y)
$
]
with special cases: Poisson $(lambda = 0)$ and Laplace $(lambda = 0, f = 0)$.

These can be solved similarly using finite difference methods, replacing derivatives by central differences on a grid, and solving unknowns at the interior points using sparse SLEs. @ruayavillar2026fda

== Example: Laplace Equation
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150))[
Consider the Laplace equation
$
  u_(x x) + u_(y y) = 0, quad 0 <= x <= 1, quad 0 <= y <= 1
$
with boundary conditions $u(x,0)=0, u(x,1)=1, u(0,y)=0 "and" u(1,y)=0$ @ruayavillar2026fda. 
]

Spatial points are discretized with $x_i = i h$, $y_j = j h$, and $h = 1/3$. We aim to approximate $u_(i,j) approx u(x_i, y_j)$ using central differences.

Note that
$
  u_(x x) approx frac(u_(i+1,j)-2u_(i,j)+u_(i-1,j), h^2), quad
  u_(y y) approx frac(u_(i,j+1)-2u_(i,j)+u_(i,j-1), h^2).
$
Substituting,
$
  frac(u_(i+1,j)-2u_(i,j)+u_(i-1,j), h^2) + frac(u_(i,j+1)-2u_(i,j)+u_(i,j-1), h^2) = 0 \
  u_(i+1,j)-2u_(i,j)+u_(i-1,j) + u_(i,j+1)-2u_(i,j)+u_(i,j-1) = 0 \
  u_(i+1,j)+u_(i-1,j)+u_(i,j+1)+u_(i,j-1)-4u_(i,j) = 0 
  "(the 5-point stencil!)"
$
Since we already know the boundary conditions (i.e. at $i,j in {0,3}$), we only need to solve for the inner points: $(i,j) in {(1,1), (2,1), (1,2), (2,2)}$.

At $u_(1,1)$:
$
  u_(2,1)+u_(0,1)+u_(1,2)+u_(1,0)-4u_(1,1) = 0 \
  u_(2,1)+0+u_(1,2)+0-4u_(1,1) = 0 \
  -4u_(1,1)+u_(1,2)+u_(2,1) = 0 \
$
Note that since $h=1/3$, $u_(3,j) approx u(1,1/3j)=0$ and $u_(i,3) approx u(1/3i,1)=1$. 

So, at $u_(2,1)$:
$
  u_(3,1)+u_(1,1)+u_(2,2)+u_(2,0)-4u_(2,1) = 0 \
  0+u_(1,1)+u_(2,2)+0-4u_(2,1) = 0 \
  u_(1,1)-4u_(2,1)+u_(2,2) = 0 \
$
At $u_(1,2)$:
$
  u_(2,2)+u_(0,2)+u_(1,3)+u_(1,1)-4u_(1,2) = 0 \
  u_(2,2)+1+u_(1,1)-4u_(1,2) = 0 \
  u_(1,1)-4u_(1,2)+u_(2,2) = -1 \
$
At $u_(2,2)$:
$
  u_(3,2)+u_(1,2)+u_(2,3)+u_(2,1)-4u_(2,2) = 0 \
  0+u_(1,2)+1+u_(2,1)-4u_(2,2) = 0 \
  u_(1,2)+u_(2,1)-4u_(2,2) = -1 \
$
Therefore, we get a (sparse) SLE with 4 equations and 4 unknowns:
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150))[
$
  cases(
  -4u_(1,1)+u_(1,2)+u_(2,1)+0u_(2,2) &= 0,
  u_(1,1)+0u_(1,2)-4u_(2,1)+u_(2,2) &= 0,
  u_(1,1)-4u_(1,2)+0u_(2,1)+u_(2,2) &= -1,
  0u_(1,1)+u_(1,2)+u_(2,1)-4u_(2,2) &= -1,
  ) => mat(
    -4, 1, 1, 0;
    1, 0, -4, 1;
    1, -4, 0, 1;
    0, 1, 1, -4
  ) mat(
    u_(1,1); u_(1,2); u_(2,1); u_(2,2)
  ) = mat(
    0; 0; -1; -1
  )
$
]
which can be solved using known methods.

#bibliography("../../../resources/bibs/class_notes/le3/4_numerical_sols_to_pdes.bib", style: "apa", full: true) 
