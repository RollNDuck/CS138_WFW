#import "../../template.typ": indiv

#show: indiv.with(
  title: "Time Dependent PDE: Semidiscrete Method",
  contributor: "James Jacob G. Emnace",
  date: "December 2, 2026",
)

== Time Dependent PDEs

Recall Time dependent PDEs, which are Partial differential equations with independent variables of a space variable $x$ and a time variable $t$. @heath2019

#[
    #let key(body) = block(
    width: 100%, fill: rgb("f9f9f9"), inset: 12pt,
    radius: 4pt, stroke: 0.5pt + luma(150),
    breakable: false, body,
  )

  
  For Time-dependent PDES, the initial values and boundary values are usually given.

#key[#align(center)[#box(width: 240pt, height: 150pt)[
  // Coordinates
  #let y-axis-x = 45pt
  #let x-axis-y = 130pt
  #let right-line-x = 185pt
  #let top-y = 15pt

  // 1. Axes and Vertical Boundary Line
  // Horizontal x-axis
  #place(line(start: (10pt, x-axis-y), end: (220pt, x-axis-y), stroke: 0.7pt))
  // Vertical t-axis
  #place(line(start: (y-axis-x, x-axis-y), end: (y-axis-x, top-y), stroke: 0.7pt))
  // Right vertical line at x = L
  #place(line(start: (right-line-x, x-axis-y), end: (right-line-x, top-y), stroke: 0.7pt))

  // 2. Open Arrowheads (matching the style in the image)
  // Top arrow (t-axis)
  #place(polygon(
    fill: white,
    stroke: 0.7pt,
    (y-axis-x, top-y),
    (y-axis-x - 2.5pt, top-y + 10pt),
    (y-axis-x, top-y + 7pt),
    (y-axis-x + 2.5pt, top-y + 10pt),
  ))
  // Right arrow (x-axis)
  #place(polygon(
    fill: white,
    stroke: 0.7pt,
    (220pt, x-axis-y),
    (210pt, x-axis-y - 2.5pt),
    (213pt, x-axis-y),
    (210pt, x-axis-y + 2.5pt),
  ))

  // 3. Axis & Tick Labels
  #place(dx: y-axis-x - 2.5pt, dy: top-y - 13pt)[$t$]
  #place(dx: 224pt, dy: x-axis-y - 4.5pt)[$x$]
  #place(dx: y-axis-x - 3pt, dy: x-axis-y + 4pt)[$0$]
  #place(dx: right-line-x - 4pt, dy: x-axis-y + 4pt)[$L$]

  // 4. Region & Boundary Labels
  // Helper for stacked vertical text
  #let vertical-text(txt) = {
    set par(leading: 0.25em)
    align(center, txt.clusters().join("\n"))
  }

  // Left "boundary values"
  #place(dx: y-axis-x - 11pt, dy: top-y + 13pt)[
    #set text(size: 8.5pt)
    #vertical-text("boundary")
    #v(4pt)
    #vertical-text("values")
  ]

  // Right "boundary values"
  #place(dx: right-line-x + 5pt, dy: top-y + 13pt)[
    #set text(size: 8.5pt)
    #vertical-text("boundary")
    #v(4pt)
    #vertical-text("values")
  ]

  // Center "problem domain"
  #place(dx: (y-axis-x + right-line-x) / 2 - 42pt, dy: (top-y + x-axis-y) / 2 - 4pt)[
    #set text(size: 10pt)
    problem domain
  ]

  // Bottom "initial values"
  #place(dx: (y-axis-x + right-line-x) / 2 - 32pt, dy: x-axis-y + 4pt)[
    #set text(size: 10pt)
    initial values
  ]
]
]
@heath2019
]
]

=== Semidiscrete Methods

#[
  #let key(body) = block(
    width: 100%, fill: rgb("f9f9f9"), inset: 12pt,
    radius: 4pt, stroke: 0.5pt + luma(150),
    breakable: false, body,
  )

  Given a time-dependent PDE, it can be solved numerically using Semidiscrete methods. The method is to discretize in space but leave time variable continuous. After this, it will result into a system of ODEs,which can be solved using methods previously discussed. Consider the heat equation:

  #key[
    $
    (partial u)/(partial t) = c (partial ^2 u)/(partial x^2) 0 <= x <= 1, t >= 0,
    $
    $
    u(0,x) = f(x), u(t,0) = u(t,1) = 0
    $

    @ruayavillar2026fda
  ]
]

=== Semidiscrete Finite Difference Method

$triangle.r$ Define spatial mesh points $x_i = i Delta x, i = 0, dots, n+1, Delta x = 1/(n+1)$

$triangle.r$ Then replace derivative $u_(x x)$ using finite difference approximation

$
u_(x x) (t,x_i) approx (u(t, x_(i+1))-2u(t,x_i) + u(t,x_(i-1)))/(Delta x)^2
$

$triangle.r$ This will result to a system of ODEs

$
y'_i = c/(Delta x)^2 (y_(i+1) - 2y_i + y_(i-1)), #h(0.5cm) i = 1, dots, n.
$



where $y_i (t) approx u(t, x_i)$

$triangle.r$ From boundary conditions, $y_0 (t)$ and $y_(n+1) (t)$ are identically zero, from initial conditions, $y_i (0) = f(x_i), i = 1, dots, n$

After acquiring this system of ODEs, it is time to solve for the IVP with ODE method

This is called the Method of Lines

=== Method of Lines

This method uses ODE solver to compute cross-sections of solution surface over space-time plane along series of lines. The cross-sections are parallel to time axis and are along spatial mesh points. @heath2019

=== Semidiscrete Collocation Method

$triangle.r$ This method uses spatial discretization to convert the PDE into a system of ODEs,it can also be done by spectral or finite element approach

$triangle.r$ The approxmate solution is expressed as a linear combination of basis functions, but with time-dependent coefficients

$triangle.r$ The solutions that are acquired are of form

#[
  #let key(body) = block(
    width: 100%, fill: rgb("f9f9f9"), inset: 12pt,
    radius: 4pt, stroke: 0.5pt + luma(150),
    breakable: false, body,
  )

  #key[
    $
    u(t,x) approx v(t, x, alpha(t)) = sum^n_(j=1) alpha_j (t)phi.alt_j (x)
    $

    where $phi.alt_j (x)$ are suitably chosen basis functions. @heath2019
  ]
]

$triangle.r$ Substitute this approximation into the PDE and require that equation be satisfied exactly at discrete set of points $x_i$

#[
  #let key(body) = block(
    width: 100%, fill: rgb("f9f9f9"), inset: 12pt,
    radius: 4pt, stroke: 0.5pt + luma(150),
    breakable: false, body,
  )

  Looking back at the heat equation, if this was applied it will result to the system of ODEs

  #key[$
  sum^n_(j=1) alpha'_j (t) phi.alt_j (x_i) = c sum^n_(j=1) alpha_j (t) phi.alt''_j (x_i)
  $
  @heath2019
  ]

  The solution to this is set of coefficient functions $alpha_i (t)$ that determine the approximate solution to the PDE
]

$triangle.r$ Implicit form of this system is not the explicit form that is usually required by standard ODE methods, to account for this define n x n matrices M and N by

  $
  m_(i j) = phi.alt(x_i) #h(0.5cm) n_(i j) = phi.alt''_j (x_i)
  $

$triangle.r$ Assuming M is nonsingular, this will yield the system of ODEs:

#[
  #let key(body) = block(
    width: 100%, fill: rgb("f9f9f9"), inset: 12pt,
    radius: 4pt, stroke: 0.5pt + luma(150),
    breakable: false, body,
  )

  #key[
    $
    alpha'(t) = c M^(-1) N alpha (t)
    $
@heath2019
    
  ]
  This is now in a form that is suitable for standard ODE methods
]

$triangle.r$ The intial condition for the resulting ODE is obtained by requiring the solution to satisfy the initial condition for the PDE at mesh points $x_i$

$triangle.r$ If the basis functions are "local", the matrices will be sparse

$triangle.r$ Spectral or finite element method generates representation of approximate solution as linear combination of basis functions rather than producing approximate values of solution $u$ directly like finite difference method.

$triangle.r$ Basis functions depend only on spatial variable, but coefficients of linear combination given by the solution to the system of ODEs are time dependent. Thus, for any given time $t$, corresponding linear combination of basis functions generates cross-section of solution surface parallel to spatial axis. @ruayavillar2026fda

=== AI Declaration

I used Gemini to typeset the problem domain graph.

#link("https://share.gemini.google/bbSmRGncxWWV")

#bibliography("../../resources/bibs/class_notes/le3/4.1_semidiscretemethods.bib")
