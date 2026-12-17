#import "../../../../template.typ": project

#show: project.with(
  title: "Fourier Transform: Solved Problems",
  contributor: "Janelle Mendoza",
  date: "December 2026",
)

#show bibliography: set heading(numbering: none)

== Mendoza

#block(
  fill: rgb("f9f9f9"),
  inset: 12pt,
  radius: 4pt,
  width: 100%,
  stroke: 0.5pt + luma(150),
  breakable: false,
)[
  *Compendium Problem 1: Fourier Transform of an Exponential Function (Book Exercise)*
  #line(length: 100%)

  *Reference:* _Signals and Systems_ (Edition 3.0),
Michael D. Adams, Section 6.21.1, Exercise 6.1(c)
#cite(<adams2020signals>, supplement: [p. 217]).

  *Problem Statement:* \
  Find the Fourier transform of the function

  $ f(x) = e^(-4x) u(x-1), $

  where $u(x)$ is the unit step function.

  Equivalently, the function can be written as

  $ f(x) = cases(
    e^(-4x) & quad x >= 1,
    0 & quad x < 1.
  ) $
]

=== Solution
#line(length: 50%)

#pad(left: 2em)[
  #set par(spacing: 0.5em)

  *Step 1: Establish the existence of the Fourier transform* \

  The function $f(x)$ is piecewise continuous on
  $(-infinity, infinity)$. To determine whether its
  Fourier transform exists, we check if it is
  absolutely integrable.

  $
    integral_(-infinity)^infinity |f(x)| dif x
    &= integral_(-infinity)^1 0 dif x
    + integral_1^infinity e^(-4x) dif x \
    &= integral_1^infinity e^(-4x) dif x \
    &= [-frac(e^(-4x), 4)]_1^infinity \
    &= 0 - (-frac(e^(-4), 4)) \
    &= frac(e^(-4), 4) < infinity.
  $

  Since the function is piecewise continuous and
  absolutely integrable, its Fourier transform exists.

  *Step 2: Apply the definition of the Fourier transform* \

  Using the Fourier transform convention from the
  class notes,

  $
    F(w) = frac(1, 2 pi)
    integral_(-infinity)^infinity
    f(x) e^(-i w x) dif x.
  $

  Substituting the given piecewise function,

  $
    F(w)
    &= frac(1, 2 pi) [
      integral_(-infinity)^1 0 dif x
      + integral_1^infinity e^(-4x) e^(-i w x) dif x
    ] \
    &= frac(1, 2 pi)
    integral_1^infinity e^(-4x) e^(-i w x) dif x.
  $

  Combining the exponential terms,

  $
    F(w)
    &= frac(1, 2 pi)
    integral_1^infinity e^(-4x-i w x) dif x \
    &= frac(1, 2 pi)
    integral_1^infinity e^(-(4+i w)x) dif x.
  $

  *Step 3: Evaluate the improper integral* \

  Integrating with respect to $x$,

  $
    F(w) = frac(1, 2 pi)
    [-frac(e^(-(4+i w)x), 4+i w)]_1^infinity.
  $

  Since

  $
    e^(-(4+i w)x) = e^(-4x) e^(-i w x),
  $

  and $|e^(-i w x)| = 1$, the exponential term
  approaches zero as $x$ approaches infinity.

  Therefore,

  $
    F(w)
    &= frac(1, 2 pi) [
      0 - (-frac(e^(-(4+i w)), 4+i w))
    ] \
    &= frac(1, 2 pi)
    dot frac(e^(-(4+i w)), 4+i w) \
    &= frac(e^(-(4+i w)), 2 pi (4+i w)).
  $

  *Final Answer:*

  #align(center)[
    #rect(
      inset: 10pt,
      radius: 4pt,
      stroke: 1pt + black,
    )[
      $ F(w) = frac(e^(-(4+i w)), 2 pi (4+i w)) $
    ]
  ]
]

#line(length: 100%)


// ─────────────────────────────────────────────

#block(
  fill: rgb("f9f9f9"),
  inset: 12pt,
  radius: 4pt,
  width: 100%,
  stroke: 0.5pt + luma(150),
  breakable: false,
)[
  *Compendium Problem 2: Fourier Transform and Convolution of a Triangular Pulse (Book Exercise)*
  #line(length: 100%)

  *Reference:* _An Introduction to Partial Differential
Equations_, Zhilin Li and Larry Norris,
Section 7.4, Exercise E7.2 (a--c)
#cite(<li2021partial>, supplement: [p. 147]).

  *Problem Statement:* \
  Consider the rectangular pulse

  $ P(x) = cases(
    1 & quad |x| <= 1/2,
    0 & quad |x| > 1/2,
  ) $

  and the triangular pulse

  $ T(x) = cases(
    1-|x| & quad |x| <= 1,
    0 & quad |x| > 1.
  ) $

  + *(a)* Find the Fourier transforms of
    $P(x)$ and $T(x)$.
  + *(b)* Show that $T(x) = (P * P)(x)$.
  + *(c)* Use the convolution theorem to
    obtain the Fourier transform of $T(x)$.
]

=== Solution
#line(length: 50%)

#pad(left: 2em)[
  #set par(spacing: 0.5em)

  Both $P(x)$ and $T(x)$ are piecewise continuous
  and absolutely integrable. Therefore, their
  Fourier transforms exist.

  Using the convention from the class notes,

  $
    cal(F)[f(x)] = frac(1, 2 pi)
    integral_(-infinity)^infinity
    f(x)e^(-i w x) dif x.
  $

  For an even function, this reduces to

  $
    cal(F)[f(x)] = frac(1, pi)
    integral_0^infinity f(x) cos(w x) dif x.
  $

  #block(sticky: true)[
     *(a) Fourier transform of $P(x)$*
  ]

  Let $P_hat(w)$ denote the Fourier transform
  of $P(x)$.

  Since $P(x)$ is even and is zero outside
  the interval $[-1/2, 1/2]$, we obtain

  $
    P_hat(w)
    &= frac(1, pi)
    integral_0^infinity P(x) cos(w x) dif x \
    &= frac(1, pi)
    integral_0^(1/2) cos(w x) dif x.
  $

  For $w != 0$, integrating gives

  $
    P_hat(w)
    &= frac(1, pi)
    [frac(sin(w x), w)]_0^(1/2) \
    &= frac(1, pi)
    [frac(sin(w/2), w)
    - frac(sin(0), w)] \
    &= frac(sin(w/2), pi w).
  $

  At $w = 0$, we evaluate the original integral
  directly:

  $
    P_hat(0)
    &= frac(1, pi)
    integral_0^(1/2) 1 dif x \
    &= frac(1, pi)[x]_0^(1/2) \
    &= frac(1, 2 pi).
  $

  Therefore, the Fourier transform of the
  rectangular pulse is

  #align(center)[
    #rect(inset: 10pt, radius: 4pt,
      stroke: 1pt + black)[
      $ P_hat(w) = cases(
        frac(sin(w/2), pi w) & quad w != 0,
        frac(1, 2 pi) & quad w = 0.
      ) $
    ]
  ]

  #block(sticky: true)[
      *(a) Fourier transform of $T(x)$*
  ]

  Let $T_hat(w)$ denote the Fourier transform
  of $T(x)$.

  Since $T(x)$ is also even and

  $ T(x) = 1-x, quad 0 <= x <= 1, $

  its Fourier transform is

  $
    T_hat(w)
    &= frac(1, pi)
    integral_0^infinity T(x) cos(w x) dif x \
    &= frac(1, pi)
    integral_0^1 (1-x) cos(w x) dif x.
  $

  For $w != 0$, we evaluate the integral
  using integration by parts.

  Let

  $
    u = 1-x, quad
    dif v = cos(w x) dif x.
  $

  Then

  $
    dif u = -dif x, quad
    v = frac(sin(w x), w).
  $

  Applying the integration by parts formula,

  $ integral u dif v = u v - integral v dif u, $

  we obtain

  $
    integral_0^1 (1-x) cos(w x) dif x
    &= [(1-x) frac(sin(w x), w)]_0^1 \
    &quad + frac(1, w)
    integral_0^1 sin(w x) dif x.
  $

  Evaluating the boundary term,

  $
    [(1-x) frac(sin(w x), w)]_0^1
    &= (1-1) frac(sin(w), w) \
    &quad - (1-0) frac(sin(0), w) \
    &= 0.
  $

  Thus,

  $
    integral_0^1 (1-x) cos(w x) dif x
    &= frac(1, w)
    integral_0^1 sin(w x) dif x \
    &= frac(1, w)
    [-frac(cos(w x), w)]_0^1 \
    &= frac(1, w)
    [-frac(cos(w), w) + frac(1, w)] \
    &= frac(1-cos(w), w^2).
  $

  Substituting into the Fourier transform,

  $
    T_hat(w)
    &= frac(1, pi)
    dot frac(1-cos(w), w^2) \
    &= frac(1-cos(w), pi w^2).
  $

  Using the trigonometric identity

  $ 1-cos(w) = 2 sin^2(w/2), $

  we can also write

  $
    T_hat(w) = frac(2 sin^2(w/2), pi w^2).
  $

  At $w = 0$, evaluating the original
  integral directly gives

  $
    T_hat(0)
    &= frac(1, pi)
    integral_0^1 (1-x) dif x \
    &= frac(1, pi)
    [x-frac(x^2, 2)]_0^1 \
    &= frac(1, pi)(1-frac(1, 2)) \
    &= frac(1, 2 pi).
  $

  Therefore, the Fourier transform of the
  triangular pulse is

  #align(center)[
    #rect(inset: 10pt, radius: 4pt,
      stroke: 1pt + black)[
      $ T_hat(w) = cases(
        frac(1-cos(w), pi w^2) & quad w != 0,
        frac(1, 2 pi) & quad w = 0.
      ) $
    ]
  ]

  #block(sticky: true)[
      *(b) Convolution of the rectangular pulse with itself*
  ]

  By the definition of convolution,

  $
    (P * P)(x) =
    integral_(-infinity)^infinity
    P(x-y) P(y) dif y.
  $

  From the definition of the rectangular pulse,

  $
    P(y) = 1, quad -1/2 <= y <= 1/2.
  $

  Similarly, $P(x-y) = 1$ whenever

  $
    -1/2 <= x-y <= 1/2.
  $

  Rearranging the inequality in terms of $y$,

  $
    x-1/2 <= y <= x+1/2.
  $

  Therefore, the product $P(x-y)P(y)$ is
  equal to $1$ only where the intervals

  $
    [-1/2, 1/2]
    quad "and" quad
    [x-1/2, x+1/2]
  $

  overlap. Outside their intersection, the
  product is zero.

  We evaluate the convolution according to
  the following cases.

  #block(sticky: true)[
    *Case 1: $x <= -1$*
  ]

  The two intervals have no overlap of positive
  length. Therefore,

  $ (P * P)(x) = 0. $

  #block(sticky: true)[
    *Case 2: $-1 < x < 0$*
  ]

  The overlapping interval is

  $ [-1/2, x+1/2]. $

  Hence,

  $
    (P * P)(x)
    &= integral_(-1/2)^(x+1/2) 1 dif y \
    &= [y]_(-1/2)^(x+1/2) \
    &= (x+1/2)-(-1/2) \
    &= 1+x.
  $

  Since $x < 0$, we have $|x| = -x$.
  Consequently,

  $ (P * P)(x) = 1-|x|. $

  #block(sticky: true)[
    *Case 3: $0 <= x < 1$*
  ]

  The overlapping interval is

  $ [x-1/2, 1/2]. $

  Therefore,

  $
    (P * P)(x)
    &= integral_(x-1/2)^(1/2) 1 dif y \
    &= [y]_(x-1/2)^(1/2) \
    &= 1/2-(x-1/2) \
    &= 1-x.
  $

  Since $x >= 0$, we have $|x| = x$.
  Thus,

  $ (P * P)(x) = 1-|x|. $

  #block(sticky: true)[
    *Case 4: $x >= 1$*
  ]

  The intervals again have no overlap of
  positive length. Hence,

  $ (P * P)(x) = 0. $

  Combining the results from all four cases,

  $
    (P * P)(x) = cases(
      0 & quad x <= -1,
      1+x & quad -1 < x < 0,
      1-x & quad 0 <= x < 1,
      0 & quad x >= 1.
    )
  $

  Using the absolute value notation, this
  simplifies to

  $
    (P * P)(x) = cases(
      1-|x| & quad |x| <= 1,
      0 & quad |x| > 1.
    )
  $

  This is exactly the given triangular pulse
  $T(x)$. Therefore,

  #align(center)[
    #rect(inset: 10pt, radius: 4pt,
      stroke: 1pt + black)[
      $ (P * P)(x) = T(x) $
    ]
  ]

  #block(sticky: true)[
      *(c) Application of the convolution theorem*
  ]

  Under the Fourier transform convention used
  in the class notes, the convolution theorem
  states that

  $
    cal(F)[(f * g)(x)] = 2 pi F(w) G(w),
  $

  where $F(w)$ and $G(w)$ are the Fourier
  transforms of $f(x)$ and $g(x)$,
  respectively.

  From part (b),

  $ T(x) = (P * P)(x). $

  Taking the Fourier transform of both sides,

  $
    cal(F)[T(x)]
    &= cal(F)[(P * P)(x)] \
    &= 2 pi P_hat(w) P_hat(w).
  $

  Therefore,

  $ T_hat(w) = 2 pi [P_hat(w)]^2. $

  From part (a), for $w != 0$,

  $
    P_hat(w) = frac(sin(w/2), pi w).
  $

  Substituting this expression gives

  $
    T_hat(w)
    &= 2 pi [frac(sin(w/2), pi w)]^2 \
    &= 2 pi dot
    frac(sin^2(w/2), pi^2 w^2) \
    &= frac(2 sin^2(w/2), pi w^2).
  $

  Applying the identity

  $ 2 sin^2(w/2) = 1-cos(w), $

  we obtain

  $
    T_hat(w) = frac(1-cos(w), pi w^2).
  $

  For $w = 0$, using the value of $P_hat(0)$
  obtained in part (a),

  $
    T_hat(0)
    &= 2 pi [P_hat(0)]^2 \
    &= 2 pi [frac(1, 2 pi)]^2 \
    &= 2 pi dot frac(1, 4 pi^2) \
    &= frac(1, 2 pi).
  $

  *Final Answer:*

  #align(center)[
    #rect(inset: 10pt, radius: 4pt,
      stroke: 1pt + black)[
      $ T_hat(w) = cases(
        frac(2 sin^2(w/2), pi w^2)
        & quad w != 0,
        frac(1, 2 pi) & quad w = 0.
      ) $
    ]
  ]

]


// ─────────────────────────────────────────────

#block(
  fill: rgb("f9f9f9"),
  inset: 12pt,
  radius: 4pt,
  width: 100%,
  stroke: 0.5pt + luma(150),
  breakable: false,
)[
  *Compendium Problem 3: Fourier Transform of a Two-Sided Exponential Function (Original Remix)*
  #line(length: 100%)


  *Problem Statement:* \
  Find the Fourier transform of the
  piecewise-defined function

  $ f(x) = cases(
    e^(2x) & quad x < 0,
    e^(-x) & quad x >= 0.
  ) $

  Express the resulting Fourier transform
  in simplified form.
]

=== Solution
#line(length: 50%)

#pad(left: 2em)[
  #set par(spacing: 0.5em)

  #block(sticky: true)[
      *Step 1: Establish the existence of the Fourier transform*
  ]

  The given function is piecewise continuous
  on $(-infinity, infinity)$. To establish
  the existence of its Fourier transform,
  we determine whether it is absolutely
  integrable.

  Since both exponential expressions are
  positive, we have

  $
    integral_(-infinity)^infinity |f(x)| dif x
    &= integral_(-infinity)^0 e^(2x) dif x
    + integral_0^infinity e^(-x) dif x.
  $

  Evaluating the integrals separately,

  $
    integral_(-infinity)^0 e^(2x) dif x
    &= [frac(e^(2x), 2)]_(-infinity)^0 \
    &= frac(1, 2)-0 \
    &= frac(1, 2).
  $

  Similarly,

  $
    integral_0^infinity e^(-x) dif x
    &= [-e^(-x)]_0^infinity \
    &= 0-(-1) \
    &= 1.
  $

  Adding the two results,

  $
    integral_(-infinity)^infinity |f(x)| dif x
    &= frac(1, 2)+1 \
    &= frac(3, 2) < infinity.
  $

  Therefore, since $f(x)$ is piecewise
  continuous and absolutely integrable,
  its Fourier transform exists.

  #block(sticky: true)[
      *Step 2: Apply the definition of the Fourier transform*
  ]

  Using the Fourier transform convention
  from the class notes,

  $
    F(w) = frac(1, 2 pi)
    integral_(-infinity)^infinity
    f(x)e^(-i w x) dif x.
  $

  Since the function is defined by two
  different expressions, we split the
  integral at $x = 0$.

  $
    F(w)
    &= frac(1, 2 pi) [
      integral_(-infinity)^0
      e^(2x)e^(-i w x) dif x
    \
    &quad + integral_0^infinity
      e^(-x)e^(-i w x) dif x
    ].
  $

  Combining the exponential terms,

  $
    e^(2x)e^(-i w x)
    &= e^(2x-i w x) \
    &= e^((2-i w)x),
  $

  and

  $
    e^(-x)e^(-i w x)
    &= e^(-x-i w x) \
    &= e^(-(1+i w)x).
  $

  Substituting these expressions gives

  $
    F(w) = frac(1, 2 pi) [
      integral_(-infinity)^0
      e^((2-i w)x) dif x
      + integral_0^infinity
      e^(-(1+i w)x) dif x
    ].
  $

  #block(sticky: true)[
      *Step 3: Evaluate the improper integrals*
  ]

  For the first integral, we obtain

  $
    integral_(-infinity)^0
    e^((2-i w)x) dif x
    = [frac(e^((2-i w)x), 2-i w)]_(-infinity)^0.
  $

  Since

  $
    e^((2-i w)x) = e^(2x)e^(-i w x),
  $

  and $|e^(-i w x)| = 1$, the exponential
  expression approaches zero as $x$
  approaches negative infinity.

  Therefore,

  $
    integral_(-infinity)^0
    e^((2-i w)x) dif x
    &= frac(e^0, 2-i w)-0 \
    &= frac(1, 2-i w).
  $

  For the second integral,

  $
    integral_0^infinity
    e^(-(1+i w)x) dif x
    = [-frac(e^(-(1+i w)x), 1+i w)]_0^infinity.
  $

  Since

  $
    e^(-(1+i w)x) = e^(-x)e^(-i w x),
  $

  the exponential expression approaches
  zero as $x$ approaches positive infinity.

  Thus,

  $
    integral_0^infinity
    e^(-(1+i w)x) dif x
    &= 0-(-frac(e^0, 1+i w)) \
    &= frac(1, 1+i w).
  $

  Substituting the evaluated integrals into
  the Fourier transform formula gives

  $
    F(w) = frac(1, 2 pi) [
      frac(1, 2-i w)
      + frac(1, 1+i w)
    ].
  $

  #block(sticky: true)[
    *Step 4: Simplify the resulting expression*
  ]

  Combining the two fractions using a
  common denominator,

  $
    F(w)
    &= frac(1, 2 pi) [
      frac((1+i w)+(2-i w),
      (2-i w)(1+i w))
    ] \
    &= frac(1, 2 pi) [
      frac(3, (2-i w)(1+i w))
    ].
  $

  Expanding the denominator,

  $
    (2-i w)(1+i w)
    &= 2+2i w-i w-i^2 w^2.
  $

  Since $i^2 = -1$,

  $
    (2-i w)(1+i w)
    &= 2+2i w-i w+w^2 \
    &= w^2+i w+2.
  $

  Substituting the simplified denominator,

  $
    F(w)
    &= frac(1, 2 pi)
    dot frac(3, w^2+i w+2) \
    &= frac(3, 2 pi (w^2+i w+2)).
  $

  *Final Answer:*

  #align(center)[
    #rect(
      inset: 10pt,
      radius: 4pt,
      stroke: 1pt + black,
    )[
      $ F(w) = frac(3, 2 pi (w^2+i w+2)) $
    ]
  ]

]




// END MENDOZA ====================

#bibliography(
  "../../../../resources/bibs/compendium/le3/3.5_mendoza.bib",
  style: "apa",
)
