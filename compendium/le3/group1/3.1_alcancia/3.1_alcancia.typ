#import "../../../../template.typ": project

#show: project.with(
  title: "3.1 Fourier Series: Solved Problems",
  contributor: "Dean Robin A. Alcancia",
  date: "December 7, 2026",
)

#show bibliography: set heading(numbering: none)
#set math.mat(delim: "[")
#set math.vec(delim: "[")

#show heading.where(level: 1): set text(size: 22pt)
#show heading.where(level: 2): set text(size: 18pt)
#show heading.where(level: 3): set text(size: 13pt)

#let alcancia-plot(
  curves,
  xmin: -1.0, xmax: 1.0, ymin: -1.0, ymax: 1.0,
  width: 14cm, height: 2.4cm, samples: 600,
  xticks: (), yticks: (), marks: (),
) = {
  let sx(x) = (x - xmin) / (xmax - xmin) * width
  let sy(y) = (ymax - y) / (ymax - ymin) * height
  let ax = 0.5pt + luma(120)
  box(width: width, height: height + 1.2em, {
    place(line(start: (0pt, sy(0)), end: (width, sy(0)), stroke: ax))
    place(line(start: (sx(0), 0pt), end: (sx(0), height), stroke: ax))
    for (v, lab) in xticks {
      place(line(start: (sx(v), sy(0) - 2pt), end: (sx(v), sy(0) + 2pt), stroke: ax))
      place(dx: sx(v) - 2em, dy: sy(0) + 3pt, box(width: 4em, align(center, text(size: 7pt, lab))))
    }
    for (v, lab) in yticks {
      place(line(start: (sx(0) - 2pt, sy(v)), end: (sx(0) + 2pt, sy(v)), stroke: ax))
      place(dx: sx(0) - 4.3em, dy: sy(v) - 0.45em, box(width: 4em, align(right, text(size: 7pt, lab))))
    }
    for c in curves {
      let jump = c.at("jump", default: none)
      let segs = ()
      let cur = ()
      let prev = none
      for i in range(samples + 1) {
        let x = xmin + i * (xmax - xmin) / samples
        let y = (c.f)(x)
        if jump != none and prev != none and calc.abs(y - prev) > jump {
          segs.push(cur)
          cur = ()
        }
        cur.push((sx(x), sy(y)))
        prev = y
      }
      segs.push(cur)
      for s in segs {
        if s.len() > 1 {
          place(curve(stroke: c.stroke, curve.move(s.first()), ..s.slice(1).map(p => curve.line(p))))
        }
      }
    }
    for (x, y, filled) in marks {
      place(dx: sx(x) - 2pt, dy: sy(y) - 2pt, circle(radius: 2pt, fill: if filled { black } else { white }, stroke: 0.6pt))
    }
  })
}

// Periodic extension: repeats the formula on [a, a + P).
#let alcancia-per(f, P, a) = x => f(calc.rem-euclid(x - a, P) + a)
#let alcancia-pi = calc.pi
#let alcancia-solid = 1pt + rgb("1f4e9c")
#let alcancia-pi-labels = ([$-3pi$], [$-2pi$], [$-pi$], none, [$pi$], [$2pi$], [$3pi$])
#let alcancia-pi-ticks = range(-3, 4).filter(j => j != 0).map(j => (j * alcancia-pi, alcancia-pi-labels.at(j + 3)))

== Alcancia

// ─────────────────────────────────────────────
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150), breakable: false)[
  *Compendium Problem 1: Cosine and Sine Series of a Constant (Book Exercise)*
  #line(length: 100%)
  *Reference:* _Differential Equations and Boundary Value Problems: Computing and Modeling_ (5th ed.), C. Henry Edwards, David E. Penney, and David Calvis, Section 9.3, Problem 1
  #cite(<edwards2015differential>, supplement: [p. 589])

  *Problem Statement:* \
  The function $f(t) = 1$ is defined on the interval $0 < t < pi$. Find the Fourier cosine and sine series of $f$ and sketch the graphs of the two extensions of $f$ to which these two series converge.
]

=== Solution
#block(sticky: true)[#line(length: 50%)]

#pad(left: 2em)[
  #set par(spacing: 0.5em)
  #block(sticky: true)[*Setup*]
  Here $L = pi$, so $(n pi t) slash L = n t$. Using the half-interval formulas on $[0, L]$:
  $
    A_0 = 1/pi integral_0^pi f(t) dif t, quad
    A_n = 2/pi integral_0^pi f(t) cos(n t) dif t quad (n > 0), quad
    B_n = 2/pi integral_0^pi f(t) sin(n t) dif t quad (n >= 1).
  $

  #block(sticky: true)[*Cosine series*]
  $ A_0 = 1/pi integral_0^pi 1 dif t = 1/pi dot pi = 1, $
  $ A_n = 2/pi integral_0^pi cos(n t) dif t = 2/pi [(sin(n t))/n]_0^pi = 2/pi dot (sin(n pi) - 0)/n = 0. $
  So the Fourier cosine series is simply $f(t) = 1$, because the even extension of $1$ is $1$ everywhere.

  #block(sticky: true)[*Sine series*]
  $ B_n = 2/pi integral_0^pi sin(n t) dif t = 2/pi [-(cos(n t))/n]_0^pi = 2/pi dot (1 - cos(n pi))/n = (2 (1 - (-1)^n))/(n pi). $
  Thus $B_n = 0$ for even $n$ and $B_n = 4 slash (n pi)$ for odd $n$:
  $ f(t) = 4/pi sum_(n "odd") (sin(n t))/n = 4/pi (sin t + (sin 3t)/3 + (sin 5t)/5 + dots.c), quad 0 < t < pi. $

  #block(sticky: true)[*The two extensions*]
  - The *even extension* is $f(-t) = 1$ on $(-pi, 0)$, so it equals $1$ everywhere and the cosine series converges to $1$ for all $t$.
  - The *odd extension* is $-f(-t) = -1$ on $(-pi, 0)$, forming a $2 pi$-periodic square wave that jumps at $t = 0, plus.minus pi, plus.minus 2pi, dots$, where the sine series converges to the midpoint average $(1 + (-1)) slash 2 = 0$.

  #figure(
    stack(
      spacing: 0.5em,
      alcancia-plot(
        ((f: t => 1.0, stroke: alcancia-solid),),
        xmin: -3.2 * alcancia-pi, xmax: 3.2 * alcancia-pi, ymin: -0.3, ymax: 1.4, height: 1.5cm,
        xticks: alcancia-pi-ticks, yticks: ((1, [$1$]),),
      ),
      alcancia-plot(
        ((f: alcancia-per(t => if t < 0 { -1.0 } else { 1.0 }, 2 * alcancia-pi, -alcancia-pi), stroke: alcancia-solid, jump: 1),),
        xmin: -3.2 * alcancia-pi, xmax: 3.2 * alcancia-pi, ymin: -1.4, ymax: 1.4, height: 2.3cm,
        xticks: alcancia-pi-ticks, yticks: ((1, [$1$]), (-1, [$-1$])),
        marks: range(-3, 4).map(j => (j * alcancia-pi, 0, true)),
      ),
    ),
    caption: [Top: even extension (cosine series). Bottom: odd extension (sine series); dots mark $0$ at each jump.],
  )

  #block(sticky: true)[*Verification*]
  At $t = pi slash 2$, $sin(n pi slash 2) = 1, -1, 1, dots$ for $n = 1, 3, 5, dots$, so
  $ 4/pi (1 - 1/3 + 1/5 - 1/7 + dots.c) = 4/pi dot pi/4 = 1 = f(pi/2), $
  using Leibniz's series $1 - 1 slash 3 + 1 slash 5 - dots.c = pi slash 4$ #cite(<edwards2015differential>, supplement: [Sec. 9.2, Problem 17]). #sym.checkmark

  #align(center)[
    #rect(inset: 10pt, radius: 4pt, stroke: 1pt + black)[
      $ "Cosine:" quad f(t) = 1, quad quad "Sine:" quad f(t) = 4/pi sum_(n "odd") (sin(n t))/n, quad 0 < t < pi $
    ]
  ]
]

#line(length: 100%)

// ─────────────────────────────────────────────
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150), breakable: false)[
  *Compendium Problem 2: Fourier Series of a Step Function (Book Exercise)*
  #line(length: 100%)
  *Reference:* _Differential Equations and Boundary Value Problems: Computing and Modeling_ (5th ed.), C. Henry Edwards, David E. Penney, and David Calvis, Section 9.2, Problem 2
  #cite(<edwards2015differential>, supplement: [p. 578])

  *Problem Statement:* \
  The values of a periodic function $f(t)$ in one full period are given by
  $ f(t) = cases(0 & quad -5 < t < 0, 1 & quad 0 < t < 5.) $
  At each discontinuity the value of $f(t)$ is the average value. Sketch the graph of $f$ and find its Fourier series.
]

=== Solution
#block(sticky: true)[#line(length: 50%)]

#pad(left: 2em)[
  #set par(spacing: 0.5em)
  #block(sticky: true)[*Setup*]
  One period is $(-5, 5)$, so $2L = 10$ and $L = 5$. On $[-L, L]$, the Fourier coefficients are
  $
    A_0 = 1/10 integral_(-5)^5 f(t) dif t, quad
    A_n = 1/5 integral_(-5)^5 f(t) cos((n pi t)/5) dif t, quad
    B_n = 1/5 integral_(-5)^5 f(t) sin((n pi t)/5) dif t.
  $
  Since $f = 0$ on $(-5, 0)$, only the integral over $(0, 5)$ remains, where $f(t) = 1$.

  #block(sticky: true)[*Constant term*]
  $ A_0 = 1/10 integral_0^5 1 dif t = 5/10 = 1/2. $

  #block(sticky: true)[*Cosine coefficients*]
  $ A_n = 1/5 integral_0^5 cos((n pi t)/5) dif t = 1/5 [5/(n pi) sin((n pi t)/5)]_0^5 = (sin(n pi))/(n pi) = 0. $

  #block(sticky: true)[*Sine coefficients*]
  $ B_n = 1/5 integral_0^5 sin((n pi t)/5) dif t = 1/5 [-5/(n pi) cos((n pi t)/5)]_0^5 = (1 - cos(n pi))/(n pi) = (1 - (-1)^n)/(n pi). $
  Thus $B_n = 0$ for even $n$ and $B_n = 2 slash (n pi)$ for odd $n$.

  #block(sticky: true)[*Values at the discontinuities*]
  $f$ jumps between $0$ and $1$ at $t = 0, plus.minus 5, plus.minus 10, dots$ By the convergence theorem #cite(<edwards2015differential>, supplement: [Sec. 9.2, Theorem 1, p. 576]), the series converges there to the average $(0 + 1) slash 2 = 1 slash 2$, which agrees with the series since every sine term vanishes at $t = 0, plus.minus 5, dots$ #sym.checkmark

  #figure(
    alcancia-plot(
      ((f: alcancia-per(t => if t < 0 { 0.0 } else { 1.0 }, 10, -5), stroke: alcancia-solid, jump: 0.5),),
      xmin: -16, xmax: 16, ymin: -0.3, ymax: 1.3, height: 2.1cm,
      xticks: (-15, -10, -5, 5, 10, 15).map(j => (j, [$#j$])),
      yticks: ((0.5, [$1/2$]), (1, [$1$])),
      marks: (-15, -10, -5, 0, 5, 10, 15).map(j => (j, 0.5, true)),
    ),
    caption: [The graph of $f$. Dots mark the average value $1 slash 2$ at each jump.],
  )

  #block(sticky: true)[*Verification*]
  At $t = 5 slash 2$, $sin(n pi slash 2) = 1, -1, 1, dots$ for odd $n$, so
  $ 1/2 + 2/pi (1 - 1/3 + 1/5 - dots.c) = 1/2 + 2/pi dot pi/4 = 1 = f(5/2). #sym.checkmark $

  #align(center)[
    #rect(inset: 10pt, radius: 4pt, stroke: 1pt + black)[
      $ f(t) = 1/2 + 2/pi sum_(n "odd") 1/n sin((n pi t)/5), quad "with value " 1/2 " at " t = 0, plus.minus 5, plus.minus 10, dots $
    ]
  ]
]

#line(length: 100%)

// ─────────────────────────────────────────────
#block(fill: rgb("f9f9f9"), inset: 12pt, radius: 4pt, width: 100%, stroke: 0.5pt + luma(150), breakable: false)[
  *Compendium Problem 3: Shifted Step Function and Harmonic Cancellation (Original Remix)*
  #line(length: 100%)
  *Reference:* Original remix combining _Differential Equations and Boundary Value Problems: Computing and Modeling_ (5th ed.), Section 9.3, Problem 1 and Section 9.2, Problem 2
  #cite(<edwards2015differential>, supplement: [pp. 578, 589])

  *Problem Statement:* \
  Take the step function from Problem 2 on the period $2 pi$ of Problem 1, and shift the interior jump from $0$ to a point $c in (0, pi)$:
  $ h(x) = cases(0 & quad -pi < x < c, 1 & quad c < x < pi,) quad h(x + 2 pi) = h(x). $
  + *(a)* Find the full Fourier series of $h(x)$ in terms of $c$, and verify that setting $c = 0$ recovers the series of Problem 2 (scaled to $L = pi$).
  + *(b)* Find $c in (0, pi)$ such that the second cosine coefficient vanishes ($A_2 = 0$). Write the resulting series, sketch its graph showing the values at every jump discontinuity, and evaluate the series at $x = 0$ to deduce Leibniz's series $1 - 1/3 + 1/5 - 1/7 + dots.c = pi/4$.
]

=== Solution
#block(sticky: true)[#line(length: 50%)]

#pad(left: 2em)[
  #set par(spacing: 0.45em)
  #block(sticky: true)[*(a) Fourier coefficients in terms of $c$*]
  Here $L = pi$, and $h = 0$ on $(-pi, c)$, so only $(c, pi)$ contributes to each integral:
  $
    A_0 &= 1/(2 pi) integral_c^pi 1 dif x = (pi - c)/(2 pi) = 1/2 - c/(2 pi), \
    A_n &= 1/pi integral_c^pi cos(n x) dif x = 1/pi [(sin(n x))/n]_c^pi = -(sin(n c))/(n pi), \
    B_n &= 1/pi integral_c^pi sin(n x) dif x = 1/pi [-(cos(n x))/n]_c^pi = (cos(n c) - (-1)^n)/(n pi).
  $
  Unlike Problems 1 and 2, shifting the jump away from the origin breaks odd-plus-constant symmetry, so *both* $A_n$ and $B_n$ are nonzero. Thus,
  $ h(x) = 1/2 - c/(2 pi) - sum_(n=1)^infinity (sin(n c))/(n pi) cos(n x) + sum_(n=1)^infinity (cos(n c) - (-1)^n)/(n pi) sin(n x). $
  Setting $c = 0$ gives $A_0 = 1/2$, $A_n = 0$, and $B_n = (1 - (-1)^n)/(n pi)$, matching Problem 2 with $L = pi$ in place of $L = 5$: $h(x) = 1/2 + 2/pi sum_(n "odd") sin(n x)/n$. #sym.checkmark

  #block(sticky: true)[*(b) Killing $A_2$, sketching, and deducing Leibniz's series*]
  Requiring $A_2 = -(sin(2 c))/(2 pi) = 0$ for $c in (0, pi)$ gives $2 c = pi ==> c = pi/2$. Substituting $c = pi/2$:
  - $A_0 = 1/2 - pi/(4 pi) = 1/4$.
  - $A_n = -(sin(n pi slash 2))/(n pi)$, which is $0$ for even $n$ and $(-1)^((n+1)/2) / (n pi)$ for odd $n$.
  - $B_n = (cos(n pi slash 2) - (-1)^n)/(n pi)$, which gives $1/(n pi)$ for odd $n$, $-2/(n pi)$ for $n = 2 m$ ($m$ odd), and $0$ when $4 divides n$.

  #align(center)[
    #rect(inset: 8pt, radius: 4pt, stroke: 1pt + black)[
      $ h(x) = 1/4 + 1/pi sum_(n "odd") (-1)^((n+1)/2)/n cos(n x) + 1/pi sum_(n "odd") (sin(n x))/n - 1/pi sum_(m "odd") (sin(2 m x))/m $
    ]
  ]

  On $[-pi, pi]$, $h$ is piecewise smooth with jumps between $0$ and $1$ at $x = pi/2$ and $x = plus.minus pi$. By the convergence theorem, the series equals $(0 + 1)/2 = 1/2$ at every jump $x = pi/2 + 2 k pi$ and $x = (2 k + 1) pi$.

  #figure(
    alcancia-plot(
      ((f: alcancia-per(x => if x < alcancia-pi / 2 { 0.0 } else { 1.0 }, 2 * alcancia-pi, -alcancia-pi), stroke: alcancia-solid, jump: 0.5),),
      xmin: -3.2 * alcancia-pi, xmax: 3.2 * alcancia-pi, ymin: -0.25, ymax: 1.25, height: 1.9cm,
      xticks: alcancia-pi-ticks + ((alcancia-pi / 2, [$pi slash 2$]), (-3 * alcancia-pi / 2, [$-3pi slash 2$]), (5 * alcancia-pi / 2, [$5pi slash 2$])),
      yticks: ((0.5, [$1/2$]), (1, [$1$])),
      marks: (-3, -1.5, -1, 0.5, 1, 2.5, 3).map(k => (k * alcancia-pi, 0.5, true)),
    ),
    caption: [The shifted step $h(x)$ for $c = pi slash 2$. Dots mark the average value $1 slash 2$ at each jump.],
  )

  Since $h$ is continuous at $x = 0$ with $h(0) = 0$, evaluating the series at $x = 0$ (where every $sin(0) = 0$ and every $cos(0) = 1$) gives
  $ 0 = 1/4 + 1/pi (-1 + 1/3 - 1/5 + 1/7 - dots.c) quad ==> quad 1 - 1/3 + 1/5 - 1/7 + dots.c = pi/4. #sym.checkmark $
  *Check at jump $x = pi$:* $sin(n pi) = 0$ and $cos(n pi) = -1$ for odd $n$, flipping the sign to $1/4 + 1/pi (pi/4) = 1/2$. #sym.checkmark
]

#line(length: 100%)

#heading(level: 3, numbering: none)[AI Contribution]

_Used Gemini Neon to assist with typesetting solutions in Typst, generating the extension plots, checking Fourier coefficients numerically, and formatting. I reviewed and edited the final content._ \

#bibliography("../../../../resources/bibs/compendium/le3/3.1_alcancia.bib", style: "apa")
