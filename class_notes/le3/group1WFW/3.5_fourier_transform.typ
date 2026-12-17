
#set page(paper: "a4", margin: 1in)
#set text(size: 11pt)
#set par(justify: true)
#set heading(numbering: none)

#align(center)[
  #text(size: 16pt, weight: "bold")[
    3.5 Fourier Transform
  ]
]

// START Mendoza ====================

#let key(body) = block(
  width: 100%,
  fill: rgb("f9f9f9"),
  inset: 12pt,
  radius: 4pt,
  stroke: 0.5pt + luma(150),
  breakable: false,
  body,
)

= Fourier Transform

Let $f: RR -> CC$ be defined on the real line.
Unlike Fourier series, which use discrete frequencies,
the Fourier transform represents a function using a
continuous frequency variable $w$
#cite(<chen2013>, supplement: [6.1]).
The Fourier transform is given by

#key[
  $ F(w) = F[f](w) = 1/(2 pi)
    integral_(-infinity)^infinity
    f(x)e^(-i w x) dif x $
]

The transform expresses a function in terms of its
frequency components. Its main advantage in differential
equations is that derivatives can become algebraic
factors in the frequency domain.

The variable $x$ represents position or time, while
$w$ represents angular spatial frequency or angular
temporal frequency. Euler's formula gives

$ e^(-i w x) = cos(w x) - i sin(w x), $

so substituting Euler's formula into the Fourier
integral and separating the cosine and sine terms gives

$ F(w) = 1/(2 pi) integral_(-infinity)^infinity
  f(x) cos(w x) dif x
  - i/(2 pi) integral_(-infinity)^infinity
  f(x) sin(w x) dif x $

For real-valued $f$, the cosine integral gives the
real part and the negative sine integral gives the
imaginary part.


== Conditions for Existence

#key[
  Suppose $f$ is piecewise continuous on every finite
  interval and absolutely integrable on $RR$.

  $ integral_(-infinity)^infinity abs(f(x)) dif x < infinity $
]

From Euler's formula, the modulus of the complex
exponential is

$
  abs(e^(-i w x))
  &= abs(cos(w x) - i sin(w x)) \
  &= sqrt(cos^2(w x) + sin^2(w x)) \
  &= 1.
$

Applying the triangle inequality to the Fourier
integral gives

$
  abs(F(w))
  &<= 1/(2 pi) integral_(-infinity)^infinity
    abs(f(x)e^(-i w x)) dif x \
  &= 1/(2 pi) integral_(-infinity)^infinity
    abs(f(x)) abs(e^(-i w x)) dif x \
  &= 1/(2 pi) integral_(-infinity)^infinity
    abs(f(x)) dif x < infinity.
$

#key[
  Under these sufficient conditions, $F$ exists and
  is continuous on $RR$. The Riemann–Lebesgue lemma
  also gives

  $ lim_(abs(w) -> infinity) F(w) = 0 $

  #cite(<chen2013>, supplement: [Theorems 6.1–6.2]).
]


== Even and Odd Functions

An even function is symmetric about the vertical axis
while an odd function is antisymmetric about the origin.
For an absolutely integrable function $g$, symmetry
gives the following identities:

#key[
  *Even:*

  $ integral_(-infinity)^infinity g(x) dif x
    = 2 integral_0^infinity g(x) dif x $

  *Odd:*

  $ integral_(-infinity)^infinity g(x) dif x = 0 $
]

#let symmetry-plot(odd: false) = box(
  width: 190pt,
  height: 105pt,
)[
  #let center = 95pt
  #let baseline = if odd { 58pt } else { 92pt }

  #let profile(x) = if odd {
    2 * x * calc.exp(-x * x)
  } else {
    calc.exp(-x * x)
  }

  #let points = range(121).map(i => {
    let x = -3 + 6 * i / 120
    (
      center + x * 28pt,
      baseline - profile(x) * 45pt,
    )
  })

  #set text(size: 9pt)

  #align(alignment.center)[
    #if odd [Odd: areas cancel] else [Even: areas add]
  ]

  #place(top + left, curve(
    curve.move((11pt, baseline)),
    ..points.map(p => curve.line(p)),
    curve.line((179pt, baseline)),
    curve.close(),
    fill: luma(195),
  ))

  #place(top + left, line(
    start: (5pt, baseline),
    end: (185pt, baseline),
    stroke: 0.6pt + luma(110),
  ))

  #place(top + left, line(
    start: (center, 20pt),
    end: (center, 98pt),
    stroke: 0.6pt + luma(110),
  ))

  #place(top + left, curve(
    curve.move(points.first()),
    ..points.slice(1).map(p => curve.line(p)),
    stroke: 1.2pt + black,
  ))
]

#align(center)[
  #grid(
    columns: (190pt, 190pt),
    gutter: 12pt,
    symmetry-plot(),
    symmetry-plot(odd: true),
  )
]

Since cosine is even and sine is odd, multiplying
either by $f$ determines the symmetry of the integrand.

- For even $f$, the product $f(x) cos(w x)$ is even
  and $f(x) sin(w x)$ is odd. The sine integral vanishes.
- For odd $f$, the cosine integral vanishes instead.

#key[
  $
    F(w) = cases(
      1/pi integral_0^infinity f(x) cos(w x) dif x
        & "if" f(-x) = f(x),
      -i/pi integral_0^infinity f(x) sin(w x) dif x
        & "if" f(-x) = -f(x),
    )
  $
]

For real-valued $f$, an even function has a real,
even transform while an odd function has a purely
imaginary, odd transform. More generally, for
real-valued $f$, $F(-w) = overline(F(w))$.


== Computing Fourier Transforms

=== Example 1. Exponential Function

#key[
  Consider the function $f: RR -> CC$, given for every
  $x in RR$ by $f(x) = e^(-abs(x))$.
  #cite(<chen2013>, supplement: [Example 6.1.1, p. 55])
]

Because the function is even, the sine contribution
cancels. The direct integration below gives the same
result by splitting the integral into two halves.

*1. Split the integral at zero.* The expression for
$abs(x)$ changes at $x = 0$.

$
  F(w) = 1/(2 pi) [
    integral_(-infinity)^0 e^((1-i w)x) dif x
    + integral_0^infinity e^(-(1+i w)x) dif x
  ]
$

*2. Evaluate both integrals.* The exponential terms
vanish at their infinite endpoints.

$
  F(w) &= 1/(2 pi) (1/(1-i w) + 1/(1+i w)) \
       &= 1/(2 pi) ((1+i w)+(1-i w))/(1+w^2)
$

$ F(w) = 1/(pi (1+w^2)) $

The result is real and even, consistent with the
symmetry of $f$
#cite(<chen2013>, supplement: [Example 6.1.1]).


=== Example 2. Rectangular Pulse

#key[
  Suppose that $a,b in RR$ and $a < b$. Consider
  the characteristic function $f: RR -> CC$ of the
  closed interval $[a,b]$, given for every $x in RR$ by

  $ f(x) = cases(
    1 & "if" a <= x <= b,
    0 & "otherwise".
  ) $

  #cite(<chen2013>, supplement: [Example 6.1.2, pp. 55–56])
]

*1. Restrict the integral.* The function vanishes
outside $[a,b]$.

$ F(w) = 1/(2 pi) integral_a^b e^(-i w x) dif x $

*2. Evaluate for nonzero frequency.*

$
  F(w) &= 1/(2 pi) lr([e^(-i w x)/(-i w)]_a^b) \
       &= (e^(-i w a)-e^(-i w b))/(2 pi i w)
$

*3. Evaluate at zero.* Substitute $w = 0$ into
the original integral.

$
  F(0) = 1/(2 pi) integral_a^b 1 dif x
  = (b-a)/(2 pi)
$

*4. Consider the symmetric interval.* If $a = -b$
with $b > 0$, Euler's formula gives

$
  F(w) = (e^(i w b)-e^(-i w b))/(2 pi i w)
  = sin(w b)/(pi w), quad w != 0.
$

At $w = 0$, $F(0) = b/pi$. The transform is
continuous at zero.


=== Example 3. Gaussian Function

#key[
  Consider the function $f: RR -> CC$, given for
  every $x in RR$ by $f(x) = e^(-x^2)$.
  #cite(<chen2013>, supplement: [Example 6.1.3, p. 56])
]

*1. Differentiate with respect to frequency.*

Since $f'(x) = -2x e^(-x^2)$,

$
  F'(w) &= 1/(2 pi) integral_(-infinity)^infinity
    (-i x)e^(-x^2)e^(-i w x) dif x \
  &= i/(4 pi) integral_(-infinity)^infinity
    f'(x)e^(-i w x) dif x
$

*2. Integrate by parts.* The boundary term vanishes
because $f(x) -> 0$ at both ends.

$
  F'(w) &= i/(4 pi)(i w)
    integral_(-infinity)^infinity f(x)e^(-i w x) dif x \
  &= -w/2 F(w)
$

*3. Solve the differential equation.*

Multiply the differential equation by the integrating
factor $exp(w^2/4)$.

$ dif/(dif w) [exp(w^2/4) F(w)] = 0. $

Integrating with respect to $w$ gives
$exp(w^2/4) F(w) = A$. The constant is determined
by evaluating the transform at zero.

$
  F(w) = A e^(-w^2/4)
$

$
  A = F(0) = 1/(2 pi)
  integral_(-infinity)^infinity e^(-x^2) dif x
  = 1/(2 sqrt(pi))
$

Hence

$ F(w) = e^(-w^2/4)/(2 sqrt(pi)) $

#cite(<chen2013>, supplement: [Example 6.1.3]).


== Properties of the Fourier Transform

Write $F[f] = F$ and $F[g] = G$.
The transform identities hold under the corresponding
integrability and differentiability conditions
#cite(<chen2013>, supplement: [Theorems 6.3–6.8]);
#cite(<herman>, supplement: [Section 9.5]).

#table(
  columns: (1fr, 1fr, 1.5fr),
  inset: 8pt,
  align: (left, center, center),
  stroke: 0.5pt + luma(175),
  fill: (_, row) => if row == 0 { luma(239) } else { none },

  table.header(
    [*Property*],
    [*Function*],
    [*Transform*],
  ),

  [Linearity],
  [$alpha f + beta g$],
  [$alpha F + beta G$],

  [Scaling],
  [$f(a x), a != 0$],
  [$F(w/a)/abs(a)$],

  [Translation],
  [$f(x-a)$],
  [$e^(-i w a) F(w)$],

  [Modulation],
  [$e^(i a x) f(x)$],
  [$F(w-a)$],

  [Differentiation],
  [$f^((n))(x)$],
  [$(i w)^n F(w)$],

  [Multiplication],
  [$x^n f(x)$],
  [$i^n F^((n))(w)$],

  [Cosine],
  [$f(x) cos(a x)$],
  [$(F(w-a)+F(w+a))/2$],

  [Sine],
  [$f(x) sin(a x)$],
  [$(F(w-a)-F(w+a))/(2i)$],
)


== Common Fourier Transform Pairs

#table(
  columns: (1fr, 1.8fr),
  inset: 8pt,
  align: (left, center),
  stroke: 0.5pt + luma(175),
  fill: (_, row) => if row == 0 { luma(239) } else { none },

  table.header(
    [*Original function*],
    [*Fourier transform*],
  ),

  [$exp(-abs(x))$],
  [$F(w) = 1/(pi (1+w^2))$],

  [$exp(-x^2)$],
  [$F(w) = e^(-w^2/4)/(2 sqrt(pi))$],

  [Rectangular pulse on $[-b,b]$, $b > 0$],
  [
    $ F(w) = (e^(i w b)-e^(-i w b))/(2 pi i w) $
    $ = sin(w b)/(pi w), quad w != 0. $

    At $w = 0$: $F(0) = b/pi$.
  ],

  [$x exp(-x^2)$],
  [
    $ F[x e^(-x^2)](w) = i F'(w) $
    $ = -i w/(4 sqrt(pi)) e^(-w^2/4) $
  ],
)


== Inverse Fourier Transform

The inverse Fourier transform recovers the original
function from its frequency components.

If $f$ is piecewise continuous and absolutely
integrable, and its one-sided derivatives exist
at $x$, then
#cite(<chen2013>, supplement: [Theorem 6.9])

$
  lim_(M -> infinity) integral_(-M)^M
  F(w)e^(i w x) dif w
  = (f(x+0)+f(x-0))/2
$

where $f(x+0)$ and $f(x-0)$ denote the right-hand
and left-hand limits, respectively.

At points of continuity,

$
  f(x+0) = f(x-0) = f(x).
$

At jump discontinuities, the formula gives the
average of the two one-sided limits.

The symmetric limit is called the principal value
(PV). If $F$ is absolutely integrable, the inverse
Fourier transform at continuous points satisfying
the inversion conditions is given by

#key[
  $
    f(x) = integral_(-infinity)^infinity
    F(w)e^(i w x) dif w
  $
]

#cite(<chen2013>, supplement: [Theorems 6.9–6.10]).


== Plancherel Identity

If $f$ is piecewise continuous, absolutely integrable
and square integrable, then its transform is square
integrable and

#key[
  $
    1/(2 pi) integral_(-infinity)^infinity
    abs(f(x))^2 dif x
    = integral_(-infinity)^infinity
    abs(F(w))^2 dif w
  $
]

The identity lets us calculate an integral of a squared
magnitude in whichever domain is easier to work with
#cite(<chen2013>, supplement: [Theorem 6.11]).


=== Generalized Plancherel Identity

If $f$ and $g$ are piecewise continuous, absolutely
integrable and square integrable, with Fourier
transforms $F$ and $G$, respectively, then

$
  1/(2 pi) integral_(-infinity)^infinity
  f(x) overline(g(x)) dif x
  = integral_(-infinity)^infinity
  F(w) overline(G(w)) dif w
$

The overline denotes the complex conjugate.
When $g = f$, the generalized identity reduces to
the Plancherel identity
#cite(<chen2013>, supplement: [Theorem 6.12]).


== Convolution

Convolution combines two functions by integrating
their product as one function is shifted relative
to the other. The Fourier transform simplifies
this operation into ordinary multiplication.

The convolution of $f$ and $g$ is defined by

$
  (f * g)(x) = integral_(-infinity)^infinity
  f(x-y)g(y) dif y
$

Substitution shows that $f * g = g * f$.
For piecewise continuous and absolutely integrable
functions, convolution becomes multiplication in
the frequency domain
#cite(<chen2013>, supplement: [Theorem 6.14]).

#key[
  $
    cal(F)[f * g](w) = 2 pi F(w)G(w)
  $
]

To obtain the factor $2 pi$, substitute the
convolution integral into the transform and
interchange the integrals where justified.
Set $z = x-y$.

$
  cal(F)[f * g](w)
  = 1/(2 pi) integral_(-infinity)^infinity
  integral_(-infinity)^infinity
  f(z)g(y)e^(-i w(z+y)) dif z dif y
$

$
  = 1/(2 pi)(2 pi F(w))(2 pi G(w))
  = 2 pi F(w)G(w)
$


== Application to the Heat Equation

The differentiation property converts a spatial
PDE on the real line into an ODE in time.
The following example applies the transform
identities above.

#key[
  For $kappa > 0$, solve

  $
    u_t = kappa u_(x x) quad "on" RR,
  $

  with

  $
    u(x,0) = e^(-x^2).
  $
]

The transform is applied only in the spatial
variable. Time remains unchanged, so the
transformed equation is an ordinary differential
equation for each fixed frequency.

*1. Transform with respect to $x$.*

Let $U(w,t) = cal(F)_x [u](w,t)$.
Assuming sufficient regularity and decay,

$
  U_t = -kappa w^2 U,
  quad
  U(w,0) = 1/(2 sqrt(pi)) e^(-w^2/4)
$

*2. Solve the transformed ODE.*

For each fixed $w$,

$
  U(w,t) = U(w,0)e^(-kappa w^2 t)
$

$
  = 1/(2 sqrt(pi)) e^(-(1+4 kappa t)w^2/4)
$

*3. Invert using Gaussian scaling.*

Set $a = 1+4 kappa t$. The Gaussian transform
pair and scaling property give

$
  u(x,t) = 1/sqrt(1+4 kappa t)
  e^(-x^2/(1+4 kappa t))
$

At $t=0$, the solution reduces to $e^(-x^2)$.
As time increases, the profile widens and its
peak decreases, consistent with diffusion.


// END Mendoza ====================


= References

#bibliography(
  "../../../resources/bibs/class_notes/le3/3.5_fourier_transform.bib",
  style: "apa",
  title: none,
)


= AI Declaration

*(Janelle M. Mendoza)*

I used ChatGPT to doublecheck my notes and clarify
some concepts. I also asked for help with typesetting
and formatting the bibliography.

#link("https://chatgpt.com/share/6b0e7215-7574-83ec-a0da-003bd48de9eb")
