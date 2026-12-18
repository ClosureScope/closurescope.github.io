#import "../../typst/template.typ": *
#show: article.with(
  title: "Unifying Vanishing Gradient, Lagrange and KKT",
)

In optimization, we use the vanishing gradient condition for unconstrained problems, the Lagrange condition for equality constrained problems and the KKT conditions for inequality constrained conditions. We can unify the three conditions via normal cones using the optimality condition
$ - nabla f(x^*) in N(x^*) $
= Normal Cone Condition
#definition[Tangent Cone][

  $ T(x) = {d : d "is a feasible direction i.e. "exists t_k arrow.b 0, x_k in Omega, (x_k - x)/t_k -> d} $
]
The tangent cone is the set of all feasible directions. It denotes where we can go given constraints. The tangent cone of a smooth curve is a tangent line. The tangent cone of a smooth hypersurface is a hyperplane.

#figure(
  image(
    "../../assets/unifying-vanishing-gradient-lagrange-and-kkt/tangent-cone.svg",
    width: 100%,
    alt: "Tangent cones in 2D: a tangent line for a single circular arc equality constraint, and a shaded tangent cone for two intersecting circular arc inequality constraints",
  ),
)

The tangent cone is the generalization of the tangent space.
#proposition[][$T(x)$ is a cone]
#proof[][

  $forall d in T(x), exists t_k arrow.b 0, x_k in Omega,(x_k - x)/t_k -> d$

  $forall theta >= 0$

  - If $theta = 0$, $exists t'_k = t_k, x'_k = x, (x'_k - x)/t'_k -> theta d$
  - If $theta > 0$, $exists t'_k = t_k / theta, x'_k = x_k, (x'_k - x)/t'_k -> theta d$

  $theta d in T(x)$
]

#definition[Polar Cone][
  $ S^compose = {x : forall y in S, chevron.l x, y chevron.r <= 0} $
]
#figure(
  image(
    "../../assets/unifying-vanishing-gradient-lagrange-and-kkt/polar-cone.svg",
    width: 100%,
    alt: "Polar cones in 2D: two perpendicular lines S and S^o = S^perp, and two mutually polar cones S and S^o with right-angle markers",
  ),
)

#proposition[][$forall S, S^compose$ is a convex cone.]
#proof[][

  $forall x_1, x_2 in S^compose, forall theta_1, theta_2 >= 0, forall y in S$
  $
    chevron.l theta_1 x_1 + theta_2 x_2, y chevron.r =theta_1 chevron.l x_1, y chevron.r + theta_2 chevron.l x_2, y chevron.r <= 0
  $
  $theta_1 x_1 + theta_2 x_2 in S^compose$
]
#proposition[][

  $S$ is a linear subspace, $ S^compose = S^perp $]
#proof[][

  - $S^compose subset S^perp$

    $forall x in S^compose, forall y in S ,chevron.l x, y chevron.r <= 0$

    Since $S$ is a linear space, $-y in S, chevron.l x, -y chevron.r <= 0$

    Thus $chevron.l x, y chevron.r = 0, x in S^perp$

  - $S^perp subset S^compose$

    $forall x in S^perp,forall y in S, chevron.l x, y chevron.r = 0 <= 0, x in S^compose$
]
This means the polar cone is the generalization of the orthogonal complement.
#proposition[][

  If $S$ is a nonempty closed convex cone,
  $ (S^compose)^compose = S $
]
#proof[][
  - $S subset (S^compose)^compose$

    $forall x in S, forall y in S^compose, chevron.l x, y chevron.r <= 0, x in (S^compose)^compose$

  - $(S^compose)^compose subset S$

    We prove $S^complement subset ((S^compose)^compose)^complement$

    $forall x in.not S$, the projection $p = cal(P)_S (x)$ satisfies
    $
      chevron.l x - p, y - p chevron.r <= 0,
      quad forall y in S
    $

    Since $S$ is a cone, $0, 2p in S$.
    Taking $y = 0$ and $y = 2p$ gives
    $
      -chevron.l x - p, p chevron.r <= 0
      quad
      chevron.l x - p, p chevron.r <= 0
    $
    Thus $chevron.l x - p, p chevron.r = 0$.
    Therefore,

    $
      chevron.l x - p, y chevron.r <=chevron.l x - p, p chevron.r= 0,
      quad forall y in S
    $

    Hence $x - p in S^compose$.

    $
      chevron.l x - p, x chevron.r
      = chevron.l x - p, p + x - p chevron.r
      = norm(x - p)^2 > 0
    $

    Thus $x in.not (S^compose)^compose$.

]
#proposition[][

  If $0 in S, 0 in T$
  $ (S + T)^compose = S^compose inter T^compose $
]
#proof[][
  - $(S + T)^compose subset S^compose inter T^compose$

    $forall x in (S + T)^compose, forall a in S, forall b in T, chevron.l x, a + b chevron.r <= 0$

    Since $0 in S$, let $a = 0$, $chevron.l x, b chevron.r <= 0$, $x in T^compose$

    Since $0 in T$, let $b = 0$, $chevron.l x, a chevron.r <= 0$, $x in S^compose$

    $x in S^compose inter T^compose$
  - $S^compose inter T^compose subset (S + T)^compose$

    $forall x in S^compose inter T^compose, forall a in S, forall b in T,chevron.l x, a chevron.r <= 0 ,chevron.l x, b chevron.r <= 0$, thus $chevron.l x, a + b chevron.r <= 0, x in (S + T)^compose$
]
#proposition[][

  If $S,T$ are closed convex cones,

  $ (S inter T)^compose = overline(S^compose + T^compose) $
]
#proof[][
  #lemma[][
    $ (overline(S))^compose = S^compose $
  ]
  The proof of lemma is omitted for brevity.

  Let $C = overline(S^compose + T^compose)$. Since $S, T$ are closed convex cones,

  $
    C^compose = (S^compose + T^compose)^compose
    = (S^compose)^compose inter (T^compose)^compose
    = S inter T
  $

  Since $C$ is also a closed convex cone,

  $
    (S inter T)^compose
    = (C^compose)^compose
    = C = overline(S^compose + T^compose)
  $

]
#definition[Normal Cone][
  $ N(x) = (T(x))^compose $
]
The normal cone is the set of all directions that make a right or obtuse angle with every feasible direction. It denotes outward normal directions. The normal cone of a smooth curve is a normal hyperplane. The normal cone of a smooth hyperplane is a normal line.
#figure(
  image(
    "../../assets/unifying-vanishing-gradient-lagrange-and-kkt/normal-cone.svg",
    width: 100%,
    alt: "Normal cones in 2D: a bidirectional normal line for a single circular arc equality constraint, and a shaded normal cone bounded by two outward normal rays for two circular arc inequality constraints",
  ),
)
The normal cone is the generalization of the normal space.
#theorem[Normal Cone Condition][

  If $x^*$ is optimal,$ - nabla f(x^*) in N(x^*) $]
#proof[][

  $forall d in T(x^*), exists t_k arrow.b 0, x_k in Omega, (x_k - x^*)/t_k -> d$,
  $ f(x_k) = f(x^*) + nabla f(x^*)^T (x_k - x^*) + o(norm(x_k - x^*)) $
  Subtract by $f(x^*)$ and divide by $t_k$,
  $ 0 <= (f(x_k) - f(x^*))/t_k = nabla f(x^*)^T (x_k - x^*)/t_k + o(norm((x_k - x^*)/t_k)) $
  $t_k arrow.b 0$
  $ nabla f(x^*)^T d + o(norm(d)) >= 0 $
  $ nabla f(x^*)^T d >= 0 $
  So $-nabla f(x^*) in T(x^*)^compose = N(x^*)$

]
$-nabla f(x)$ denotes the descent direction. At the optimal point, the descent direction should make a right or obtuse angle with any feasible direction so that moving along any feasible direction will not decrease the function value. $- nabla f(x)$ should be normal to the tangent cone i.e. belongs to the normal cone.
= Unconstrained Problems: Vanishing Gradient Condition
$ min_x f(x) $
For unconstrained problems, we can derive the vanishing gradient condition from the normal cone condition.

In this case, all directions are feasible so
#proposition[][

  For an unconstrained problem,
  $ T(x) = RR^n, N(x) = {0} $
]
$-nabla f(x^*) in N(x^*)$ derives
#theorem[Vanishing Gradient Condition][

  If $x^*$ is optimal for an unconstrained problem,$ nabla f(x^*) = 0 $
]
#figure(
  image(
    "../../assets/unifying-vanishing-gradient-lagrange-and-kkt/unconstrained.svg",
    width: 100%,
    alt: "Unconstrained optimization in 2D: the tangent cone is the entire space R^2, the normal cone is the origin {0}, and -nabla f(x^*) = 0",
  ),
)
= Equality Constrained Problems: Lagrange Condition
$ min_x f(x) $
$ h(x) = mat(h_1 (x); h_2(x); dots.v; h_k (x)) = 0 $
For equality constrained problems, we can derive the Lagrange condition from the normal cone condition. We first find out $T(x^*)$ and $N(x^*)$.
#proposition[][

  For an equality constrained problem, if $x$ is regular i.e. $h'(x)$ has full row rank,
  $ T(x) = "Null"(h'(x)), N(x) = "Range"(nabla h(x)) $
]
#proof[][
  - $T(x) subset "Null"(h'(x))$

    $forall d in T(x), exists t_k arrow.b 0, x_k in Omega, (x_k - x)/t_k -> d$,
    $ h(x_k) = h(x) + nabla h(x)^T (x_k - x) + o(norm(x_k - x)) $
    $ 0 = (h(x_k) - h(x))/t_k = nabla h(x)^T (x_k - x)/t_k + o(norm((x_k - x)/t_k)) $
    $t_k arrow.b 0$
    $ nabla h(x)^T d + o(norm(d)) = 0 $
    $ h'(x) d = 0 $
    So $d in "Null"(h'(x))$
  - $"Null"(h'(x)) subset T(x)$. We claim that this is true under appropriate constraint qualification. The proof is omitted for brevity.
  So
  $ T(x) = "Null"(h'(x)) $
  Since T(x) is a linear subspace,
  $ N(x) = (T(x))^compose = ("Null"(h'(x)))^perp = "Range"(nabla h(x)) $
]

$- nabla f(x^*) in N(x^*)$ derives
$exists lambda_i^*, -nabla f(x^*) = sum_(i=1)^k lambda^*_i nabla h_i (x^*)$. Thus we have
#theorem[Lagrange Condition][

  If $x^*$ is regular and is optimal for an equality constrained problem, $exists lambda_i^*$$ nabla f(x^*) + sum_(i=1)^k lambda^*_i nabla h_i (x^*) = 0 $
  $ h(x^*) = 0 $
]
#figure(
  image(
    "../../assets/unifying-vanishing-gradient-lagrange-and-kkt/lagrange.svg",
    width: 100%,
    alt: "Lagrange condition in 2D: one circular arc equality constraint with -nabla f(x^*) along the normal line N(x^*), and two intersecting circular arcs with T(x^*) = {0} and N(x^*) = R^2",
  ),
)
= Inequality Constrained Problems: KKT Conditions
$ min_x f(x) $
$ h(x) = mat(h_1 (x); h_2(x); dots.v; h_k (x)) = 0 $
$ g(x) = mat(g_1 (x); g_2(x); dots.v; g_m (x)) <= 0 $
For inequality constrained problems, we can derive the KKT conditions from the normal cone condition. We first find out $T(x^*)$ and $N(x^*)$.
#definition[][

  $ "cone"(A) = {A x: x >= 0} $
]
#definition[][

  $ "Neg"(A) = {x in RR^n : A x <= 0} $
]

#lemma[][

  $ ("cone"(A))^compose = "Neg"(A^T) $
  $ ("Neg"(A))^compose = "cone"(A^T) $
]
#proof[][
  $
    ("cone"(A))^compose
    = {x : forall y >= 0,(A y)^T x <= 0} = {x : A^T x <= 0}
    = "Neg"(A^T)
  $
  We also have
  $ ("cone"(A^T))^compose = "Neg"(A) $
  Since $"cone"(A^T)$ is closed,
  $$
  $ "cone"(A^T) = ("Neg"(A))^compose $
]
#proposition[][

  For an inequality constrained problem, let $tilde(g)(x) = g_(j in J(x))(x)$,if $x$ is regular i.e. $mat(h'(x); tilde(g)'(x))$ has full row rank,
  $ T(x) = "Null"(h'(x)) inter "Neg"(tilde(g)'(x)), N(x) = "Range"(nabla h(x)) + "cone"(nabla tilde(g)(x)) $

]
#proof[][
  - $T(x) subset "Null"(h'(x)) inter "Neg"(tilde(g)'(x))$

  $forall d in T(x), exists t_k arrow.b 0, x_k in Omega, (x_k - x)/t_k -> d$,
  $
    cases(h(x_k) = h(x) + nabla h(x)^T (x_k - x) + o(norm(x_k - x)), tilde(g)(x_k) = tilde(g)(x) + nabla tilde(g)(x)^T (x_k - x) + o(norm(x_k - x)))
  $

  $
    cases(0 = (h(x_k) - h(x))/t_k = nabla h(x)^T (x_k - x)/t_k + o(norm((x_k - x)/t_k)), 0 >= (tilde(g)(x_k) - tilde(g)(x))/t_k = nabla tilde(g)(x)^T (x_k - x)/t_k + o(norm((x_k - x)/t_k)),)
  $
  $t_k arrow.b 0$
  $ cases(nabla h(x)^T d + o(norm(d)) = 0, nabla tilde(g)(x)^T d + o(norm(d)) <= 0) $
  $ cases(h'(x) d = 0, tilde(g)'(x) d <= 0) $
  So $d in "Null"(h'(x)) inter "Neg"(tilde(g)'(x))$
  - $"Null"(h'(x)) inter "Neg"(tilde(g)'(x)) subset T(x)$. We claim that this is true under appropriate constraint qualification. The proofis omitted for brevity.
  So
  $ T(x) = "Null"(h'(x))inter "Neg"(tilde(g)'(x)) $
  Since $"Null"(h'(x)), "Neg"(tilde(g)'(x))$ are closed convex cones,
  $
    N(x) = (T(x))^compose &= ("Null"(h'(x))inter "Neg"(tilde(g)'(x)))^compose = overline(("Null"(h'(x)))^compose + ("Neg"(tilde(g)'(x)))^compose)\ &= overline("Range"(nabla h(x)) + "cone"(nabla tilde(g)(x))) ="Range"(nabla h(x)) + "cone"(nabla tilde(g)(x))
  $
]
$- nabla f(x^*) in N(x^*)$ derives $exists lambda_i^*, exists mu_j^* >= 0, j in J(x^*)$, $ -nabla f(x^*) = sum_(i=1)^k lambda_i^* nabla h_i (x^*) + sum_(j in J(x^*)) mu_j^* nabla g_j (x^*) $
Set $mu_j^* = 0, j in.not J(x^*)$. Adding $sum_(j in.not J(x^*)) mu_j^* nabla g_j (x^*)=0$ derives
#theorem[KKT Conditions][

  If $x^*$ is regular and is optimal for an inequality constrained problem, $exists lambda_i^*, exists mu_j^*$$ nabla f(x^*) + sum_(i=1)^k lambda^*_i nabla h_i (x^*) + sum_(j=1)^m mu_j^* nabla g_j (x^*) = 0 $
  $ mu_j^* >= 0 $
  $ mu_j^* g_j (x^*) = 0 $
  $ h(x^*) = 0 $
  $ g(x^*) <= 0 $
]
#figure(
  image(
    "../../assets/unifying-vanishing-gradient-lagrange-and-kkt/kkt.svg",
    width: 100%,
    alt: "KKT conditions in 2D across four cases: one equality constraint, one inequality constraint, one equality plus one inequality constraint, and two inequality constraints",
  ),
)
