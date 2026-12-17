#import "../../../template.typ": project

#show: project.with(
  title: "3.1 Fourier Series: Half-Interval Sine, Cosine and Full Fourier Series",
  contributor: "Dean Robin A. Alcancia",
  date: "December 4, 2026",
)

= Fourier Sine Series on a "Half" Interval

When $f$ is only given on $[0, L]$, we represent it as a sine series @villar2021fourier[Slide 20]:
$ f(x) = sum_(n=1)^infinity B_n sin((n pi x)/L), quad x in [0, L] $

== Solving for the Coefficients

Multiply by $sin((m pi x)/L)$ and integrate over $[0, L]$ @villar2021fourier[Slide 20]:
$ integral_0^L f(x) sin((m pi x)/L) dif x = sum_(n=1)^infinity B_n integral_0^L sin((n pi x)/L) sin((m pi x)/L) dif x $

The product of two sines is even, so the integral over $[0, L]$ is half the integral over $[-L, L]$:
$ integral_0^L sin((j pi x)/L) sin((k pi x)/L) dif x = cases(L/2 & "if" j = k, 0 & "if" j != k) $

Only the $n = m$ term survives @villar2021fourier[Slide 21]:
$ integral_0^L f(x) sin((m pi x)/L) dif x = B_m L/2 quad ==> quad B_m = 2/L integral_0^L f(x) sin((m pi x)/L) dif x $

#block(inset: 12pt, fill: rgb("f9f9f9"), radius: 4pt, width: 100%, stroke: 0.5pt + luma(150), breakable: false)[
  *Fourier sine series on $[0, L]$* @villar2021fourier[Slides 21-22]
  $ f(x) = sum_(n=1)^infinity B_n sin((n pi x)/L), quad B_n = 2/L integral_0^L f(x) sin((n pi x)/L) dif x $
]

== Odd Extension

Extend $f$ from $[0, L]$ to $[-L, L]$ by making it odd:
$ g(x) = cases(f(x) & quad x in [0, L], -f(-x) & quad x in [-L, 0)) $
Since $g$ is odd, its full-interval sine series on $[-L, L]$ has
$ B_n = 1/L integral_(-L)^L g(x) sin((n pi x)/L) dif x = 2/L integral_0^L f(x) sin((n pi x)/L) dif x, $
which is identical to the half-interval formula above. Thus, the half-interval sine series of $f$ on $[0, L]$ is the Fourier sine series of its odd extension @villar2021fourierlab.

== Examples

*Example 1 (Step function):* Consider the odd extension of $f(t) = 1$ on $[0, L]$ @villar2021fourierlab :
$ f(t) = cases(1 & quad t in [0, L], -1 & quad t in [-L, 0]) $
Since $f$ is odd on $[-L, L]$ with period $2L$, only $B_n$ is nonzero:
$ B_n = 2/L integral_0^L sin((n pi t)/L) dif t = 2/(n pi) (1 - cos n pi) = cases(4/(n pi) & quad n "odd", 0 & quad n "even") $
$ f(t) = 4/pi sum_(n = 1, 3, 5, dots) 1/n sin((n pi t)/L) $

*Example 2:* Extend $f(x) = cos x$ oddly from $[0, pi]$ to $[-pi, pi]$ ($L = pi$) @villar2021fourierlab :
$ B_n = 2/pi integral_0^pi cos(x) sin(n x) dif x, quad B_1 = 0, quad B_n = (2n)/pi ((1 + (-1)^n)/(n^2 - 1)) " for " n > 1 $
$ cos(x) tilde 8/pi sum_(n=1)^infinity (n sin(2n x))/(4n^2 - 1) $

*Example 3:* $f(x) = 1 + x^2$, $x in [0, L]$ @villar2021fourier[Slide 22].

On $[-L, L]$, $1 + x^2$ is even, so its full-interval sine coefficients vanish ($B_n = 0$). Restricting $f$ to $[0, L]$ expands its odd extension instead:
$ B_n = 2/L integral_0^L (1 + x^2) sin((n pi x)/L) dif x = 2/(n^3 pi^3) ((2L^2 - n^2 pi^2 (1 + L^2)) (-1)^n - 2L^2 + n^2 pi^2) $
$ 1 + x^2 = sum_(n=1)^infinity 2/(n^3 pi^3) ((2L^2 - n^2 pi^2 (1 + L^2)) (-1)^n - 2L^2 + n^2 pi^2) sin((n pi x)/L) $

*Example 4:* @villar2021fourier[Slide 23]
$ f(x) = cases(L/2 & quad x in [0, L/2], x - L/2 & quad x in [L/2, L]) $

Split the integral at $L/2$:
$ B_n = 2/L integral_0^(L/2) L/2 sin((n pi x)/L) dif x + 2/L integral_(L/2)^L (x - L/2) sin((n pi x)/L) dif x $
$ B_n = L/(n pi) (1 + (-1)^(n+1) - cos((n pi)/2) - 2/(n pi) sin((n pi)/2)) $
$ f(x) = L/pi sum_(n=1)^infinity 1/n (1 + (-1)^(n+1) - cos((n pi)/2) - 2/(n pi) sin((n pi)/2)) sin((n pi x)/L) $

= Fourier Cosine Series

#block(inset: 12pt, fill: rgb("f9f9f9"), radius: 4pt, width: 100%, stroke: 0.5pt + luma(150), breakable: false)[
  *Fourier cosine series* of $f(x)$ on the interval $[-L, L]$ @villar2021fourier[Slide 24]
  $ f(x) = sum_(n=0)^infinity A_n cos((n pi x)/L), quad A_n = cases(1/(2L) integral_(-L)^L f(x) dif x & quad n = 0, 1/L integral_(-L)^L f(x) cos((n pi x)/L) dif x & quad n > 0) $

  *On the interval $[0, L]$:*
  $ A_n = cases(1/L integral_0^L f(x) dif x & quad n = 0, 2/L integral_0^L f(x) cos((n pi x)/L) dif x & quad n > 0) $
]

- The derivation follows the same orthogonality argument as the sine series: multiply by $cos((m pi x)/L)$ and integrate. The $n = 0$ case is separate because $integral_(-L)^L cos^2((n pi x)/L) dif x$ equals $2L$ when $n = 0$, and $L$ for $n > 0$.
- $A_0$ is the *average value* of $f$ over the interval.
- Every cosine is even, so a cosine series on $[-L, L]$ can only represent an *even* function.
- On $[0, L]$, the cosine series is the cosine series of the *even extension* of $f$.

== Even Extensions

The even extension of $f$ from $[0, L]$ to $[-L, L]$ is @villar2021fourierdisc :
$ g(x) = cases(f(x) & quad x in [0, L], f(-x) & quad x in [-L, 0]) $

For example:
- $f(x) = x^3$ on $[0, L]$ extends to $g(x) = -x^3$ on $[-L, 0]$, since $f(-x) = (-x)^3 = -x^3$, forming $|x|^3$.
- $f(x) = L - x$ on $[0, L]$ extends to $g(x) = L + x$ on $[-L, 0]$, forming the tent function $L - |x|$.
- The piecewise function from Example 4 extends evenly as:
  $ g(x) = cases(x - L/2 & quad x in [L/2, L], L/2 & quad x in [0, L/2], L/2 & quad x in [-L/2, 0], -x - L/2 & quad x in [-L, -L/2]) $

== Examples

*Example 1:* $f(x) = x$, $x in [-L, L]$ @villar2021fourier[Slide 25].
$ A_0 = 1/(2L) integral_(-L)^L x dif x = 0, quad A_n = 1/L integral_(-L)^L x cos((n pi x)/L) dif x = 0 $
Both integrands are odd on a symmetric interval, so an odd function has no cosine series on $[-L, L]$.

*Example 2:* $f(x) = x$, $x in [0, L]$ @villar2021fourier[Slide 26] @villar2021fourierlab.

Restricting $f(x) = x$ to $[0, L]$ expands its even extension $|x|$:
$ A_0 = 1/L integral_0^L x dif x = L/2, quad A_n = 2/L integral_0^L x cos((n pi x)/L) dif x = (2L)/(n^2 pi^2) ((-1)^n - 1) $
$ x = L/2 + (2L)/pi^2 sum_(n=1)^infinity ((-1)^n - 1)/n^2 cos((n pi x)/L) = L/2 - (4L)/pi^2 sum_(n "odd") 1/n^2 cos((n pi x)/L) $
Setting $L = pi$ gives $x = pi/2 - 4/pi sum_(n "odd") cos(n x)/n^2$.

*Example 3:* $f(x) = x^2$, $x in [-L, L]$ @villar2021fourier[Slide 27].
$ A_0 = 1/(2L) integral_(-L)^L x^2 dif x = 1/L integral_0^L x^2 dif x = L^2/3, quad A_n = 2/L integral_0^L x^2 cos((n pi x)/L) dif x = (4L^2 (-1)^n)/(n^2 pi^2) $
$ x^2 = L^2/3 + sum_(n=1)^infinity (4L^2 (-1)^n)/(n^2 pi^2) cos((n pi x)/L) $

*Example 4:* For the piecewise function $f(x) = L/2$ on $[0, L/2]$ and $x - L/2$ on $[L/2, L]$ @villar2021fourier[Slides 28-29]:
$ A_0 = 1/L integral_0^(L/2) L/2 dif x + 1/L integral_(L/2)^L (x - L/2) dif x = L/4 + L/8 = (3L)/8 $
$ A_n = (2L)/(n^2 pi^2) ((-1)^n - cos((n pi)/2) + (n pi)/2 sin((n pi)/2)) $
$ f(x) = (3L)/8 + (2L)/pi^2 sum_(n=1)^infinity 1/n^2 ((-1)^n - cos((n pi)/2) + (n pi)/2 sin((n pi)/2)) cos((n pi x)/L) $

= Full Fourier Series

#block(inset: 12pt, fill: rgb("f9f9f9"), radius: 4pt, width: 100%, stroke: 0.5pt + luma(150), breakable: false)[
  *Fourier series* of $f(x)$ on the interval $[-L, L]$ (or $[0, L]$) @villar2021fourier[Slide 30]
  $ f(x) = sum_(n=0)^infinity A_n cos((n pi x)/L) + sum_(n=1)^infinity B_n sin((n pi x)/L) $
  $ A_0 = 1/(2L) integral_(-L)^L f(x) dif x, quad A_n = 1/L integral_(-L)^L f(x) cos((n pi x)/L) dif x, quad B_n = 1/L integral_(-L)^L f(x) sin((n pi x)/L) dif x $
]

- By orthogonality of sines and cosines on $[-L, L]$, multiplying by a cosine isolates $A_n$ while eliminating every sine term, and multiplying by a sine isolates $B_n$ while eliminating every cosine term.
- If $f$ is *odd*, all $A_n = 0$ and the full series reduces to its Fourier sine series (e.g., $f(x) = x$ on $[-L, L]$ @villar2021fourier[Slide 31]).
- If $f$ is *even*, all $B_n = 0$ and the full series reduces to its Fourier cosine series (e.g., $f(x) = x^2$ on $[-L, L]$ @villar2021fourier[Slide 32]).
- When $f$ is *neither* even nor odd, both cosine and sine terms are required.

*Example (Neither even nor odd):* @villar2021fourier[Slides 33-34] @villar2021fourierlab
$ f(x) = cases(L & quad x in [-L, 0], 2x & quad x in [0, L]) $
$ A_0 = 1/(2L) (integral_(-L)^0 L dif x + integral_0^L 2x dif x) = 1/(2L) (L^2 + L^2) = L $
$ A_n = (2L)/(n^2 pi^2) (-1 + (-1)^n), quad B_n = -L/(n pi) (1 + (-1)^n) $
$ f(x) = L + (2L)/pi^2 sum_(n=1)^infinity 1/n^2 (-1 + (-1)^n) cos((n pi x)/L) - L/pi sum_(n=1)^infinity 1/n (1 + (-1)^n) sin((n pi x)/L) $

= Convergence of Fourier Series

#block(inset: 12pt, fill: rgb("f9f9f9"), radius: 4pt, width: 100%, stroke: 0.5pt + luma(150), breakable: false)[
  *Jump Discontinuity and Piecewise Smoothness* @villar2021fourierdisc
  + A function $f(x)$ has a *jump discontinuity* at $x = a$ if $lim_(x -> a^-) f(x)$ and $lim_(x -> a^+) f(x)$ both exist and
    $ lim_(x -> a^-) f(x) != lim_(x -> a^+) f(x) $
  + A function is *piecewise smooth* on an interval $[-L, L]$ if it is piecewise and, on each piece, both $f(x)$ and $f'(x)$ are continuous.
]

#block(inset: 12pt, fill: rgb("f9f9f9"), radius: 4pt, width: 100%, stroke: 0.5pt + luma(150), breakable: false)[
  *Convergence of Fourier Series* @villar2021fourierdisc

  Suppose $f(x)$ is piecewise smooth on $[-L, L]$. Then the Fourier series converges to
  + the *periodic extension* of $f(x)$, wherever the periodic extension is continuous;
  + the *average of the two one-sided limits*, if the periodic extension has a jump discontinuity at $x = a$:
    $ 1/2 [lim_(x -> a^-) f(x) + lim_(x -> a^+) f(x)] $
]

The *periodic extension* repeats $f$ from $[-L, L]$ every $2L$, copying its graph onto $[L, 3L]$, $[3L, 5L]$, and so on @villar2021fourierdisc.

As the number of terms $N$ in a partial sum increases, the approximation gets closer to $f(x)$ wherever the periodic extension is continuous and converges to the midpoint average at each jump @villar2021fourierlab. Near a jump discontinuity, partial sums overshoot just beside the jump; as $N$ grows, the overshoot spike moves closer to the jump without getting shorter, a behavior known as the *Gibbs phenomenon* @villar2021fourierlab.

== Convergence at Discontinuities

- *Piecewise function $f(x) = L$ on $[-L, 0]$ and $2x$ on $[0, L]$:* On $[-L, 0]$ and $[0, L]$, both $f$ and $f'$ are continuous, so $f$ is piecewise smooth @villar2021fourierdisc.
  - At $x = 0$, $f$ jumps from $f(0^-) = L$ to $f(0^+) = 0$, so the series converges to $1/2 (L + 0) = L/2$.
  - At $x = plus.minus L$, the periodic extension jumps from $f(L^-) = 2L$ to $f(-L^+) = L$, so the series converges to $(3L)/2$.
- *Step function ($-1$ on $[-L, 0]$, $1$ on $[0, L]$):* At $x = 0$ and $x = plus.minus L$, the periodic extension jumps between $-1$ and $1$, so the series converges to $0$ @villar2021fourierlab.
- *$f(x) = 1 + x^2$ on $[0, L]$:* Its odd extension jumps from $-1$ to $1$ at $x = 0$, so its half-interval sine series converges to $0$ there rather than $f(0) = 1$.
- *$f(x) = x$ on $[-L, L]$:* Its periodic extension jumps from $L$ to $-L$ at $x = plus.minus L$, so its Fourier sine series converges to $0$ at the endpoints.

= AI Contribution

_Used Gemini Neon to draft an outline for notes in Typst from the slides, Colab notebook and Jamboard, and checked worked examples numerically. I reviewed and edited the final content._ \

_Prompts and outputs:_ https://share.gemini.google/5qZuef8Z2hqy

#bibliography("../../../resources/bibs/class_notes/le3/3.1_fourier_half_interval_cosine_and_full_series.bib", style: "apa", full: true)
