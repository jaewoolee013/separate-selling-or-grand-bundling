// Editable revision 42. Compiled directly with the typst 0.15.2 Python package and its embedded fonts.
#let navy = rgb("#132f43")
#let teal = rgb("#126054")
#let mid = rgb("#465a67")
#let rule = rgb("#acbfc0")
#let title = "Separate Selling or Grand Bundling for One Additive Buyer"
#set document(title: title, keywords: ("mechanism design", "independent values", "revenue approximation"))
#set text(font: "Libertinus Serif", size: 11pt, fill: rgb("#172530"),lang: "en")
#set page(paper:"a4", margin:(x:24mm,top:24mm,bottom:24mm),
 header: context if counter(page).get().first()>1 {set text(8.7pt,fill:mid)
  [Separate selling or grand bundling #h(1fr) Revenue approximation with independent values]
  v(-1pt);line(length:100%,stroke:0.45pt+rule)
 },
 footer: context {set text(8.7pt,fill:mid)
  line(length:100%,stroke:0.45pt+rule);v(-1pt)
  [Working paper · Revision 42 #h(1fr) 27 December 2026 #h(1fr) #counter(page).display()]} )
#set par(justify:true,leading:0.55em,spacing:0.68em)
#set heading(numbering:"1.1")
#show heading.where(level:1): set text(16pt,fill:navy)
#show heading.where(level:2): set text(12.4pt,fill:teal)
#show heading.where(level:1): set block(above:1.5em,below:0.85em)
#show heading.where(level:2): set block(above:1.2em,below:0.62em)
#show math.equation.where(block:true): it => {
  if it.has("label") { math.equation(block:true,numbering:"(1)",it.body) } else {it}
}
#show math.equation.where(block:true):set block(above:0.68em,below:0.68em)
#show link: set text(fill:teal)
#let pr = math.op("Pr")
#let iid = math.upright("iid")
#let ind = math.upright("ind")
#let dd = math.dif
#let nn = math.op("log")
#let pos = math.op("pos")
#let ii = math.bb("1")
#let tag(x) = text(fill:teal,weight:"bold")[#x#h(.3em)]
#let cap(x) = block(above:7pt,below:8pt)[#set text(size:9.6pt,fill:mid);#x]
#let tabled(cols,..cells) = block(width:100%,breakable:false)[
 #set text(size:10.3pt)
 #table(columns:cols,stroke:none,align:(left,left,left,left),inset:(x:5pt,y:5.8pt),
 table.hline(stroke:0.9pt+navy),..cells,table.hline(stroke:0.6pt+navy))]
#align(center)[
 #v(4pt)
 #text(24pt,weight:600,fill:navy)[Separate Selling or Grand Bundling \ for One Additive Buyer]
 #v(5pt)
 #text(14pt,fill:teal)[Computer-assisted bounds for independent values]
 #v(6pt)
 #text(size:11.4pt,fill:navy)[*Jaewoo Lee* #h(4pt) · #h(4pt) Research design and project coordination]
 #v(2pt)
 #text(9.8pt,fill:mid)[Proofs, computation and writing with ChatGPT and Claude]
 #v(5pt)
 #text(10pt,fill:mid)[Working paper, revision 42 #h(9pt) · #h(9pt) 27 December 2026]
]
#v(8pt)
#block(inset:(x:13pt,y:4pt))[
 #set text(size:10.7pt)
 #tag[Abstract.]
 A seller can price each good separately or quote a single price for the entire collection. How much revenue can the better choice lose relative to an optimal randomized mechanism? For one additive buyer with independent nonnegative values, our computer-assisted arguments give $2.207<C_ind<=2.3395$ for the worst-case ratio. For identical marginals they give $1.383<C_iid<=1.57997$. Both lower bounds come from finite menus. For the upper bounds we represent values by marked Poisson points and charge part of the buyer's utility to changes in allocation along individual coordinates. Identical marginals permit a common state ordering. With unequal marginals, a deletion procedure leads to an optimization over measures supported on at most three grid points. We also exhibit twenty identically distributed goods for which optimizing the caps in a previous revenue inequality still gives a ratio above $1.58269$. This separates a limitation of that inequality from the performance of the two selling formats.
]
#v(2pt)
= Introduction
A seller who knows the distribution of a buyer's values can offer discounts for particular combinations of goods, charge an entry fee, or sell lotteries. Even for independent values, finding the best such menu is difficult. Two simple alternatives each require only a one-dimensional pricing calculation per offer. Separate prices collect revenue from unusually valuable goods. A bundle price can collect much of the total value when the sum concentrates.

The question here is how much a seller can guarantee by comparing those two policies *before* seeing the buyer's type. Write $R$ for optimal revenue, $S$ for separate revenue and $B$ for bundle revenue. We study the supremum of $R slash max(S,B)$ over product laws. Allowing all finite numbers of items makes uniformity essential. A bound that deteriorates with the number of goods need not control this supremum.
#v(1fr)
#block(inset:(x:0pt,y:2pt),width:100%)[
 #set text(10.4pt,fill:mid)
 #set par(justify:false)
 #text(fill:teal,weight:"bold")[Reading guide]
 #v(1pt)
 #grid(columns:(1.05fr,1fr),row-gutter:5pt,
  [#link(<results>)[Main bounds and comparisons] #h(1fr) §1.1 #h(17pt)], [#link(<iidproof>)[Identical values] #h(1fr) §5],
  [#link(<caps>)[Limits of cap optimization] #h(1fr) §3 #h(17pt)],[#link(<generalproof>)[Heterogeneous values] #h(1fr) §6],
  [#link(<menus>)[The two menus] #h(1fr) §4 #h(17pt)],[#link(<checks>)[Computational checks] #h(1fr) §7])
]
#v(1fr)
#cap[*Verification status.* This paper gives computer-assisted proof arguments and specifies the finite checks on which the numerical conclusions depend. The supplement includes inputs, code and a record of the tests in Sections 7.3 and 7.4. Independent review of the complete arguments is pending.]
#pagebreak()

== Main results <results>
Let $C_ind$ denote the worst-case ratio for independent item values and $C_iid$ its restriction to identical marginal laws. Precise definitions appear in Section 2.

#tag[Theorem 1 (identical marginals).]
Subject to checks I-L and I-U in Sections 4, 5 and 7,
$ 1.383 < C_iid <= 1.57997 < 1.58. $
The lower bound uses a deterministic menu. The upper bound covers randomized menus.

#tag[Theorem 2 (arbitrary marginals).]
Subject to checks G-L and G-U in Sections 4, 6 and 7,
$ 2.207 < C_ind <= 2.3395. $
The construction for the lower bound offers a lottery. Its guarantee concerns the unrestricted optimum.

#tabled((1.13fr,1.4fr,1.2fr),
 [*Value laws*],[*Earlier guarantees*],[*Bounds here*],table.hline(stroke:0.45pt+rule),
 [Independent, identical],[$(3+2 ln 2)/(3+ln 2) <= C_iid <= 2.15$],[$1.383<C_iid<1.58$],
 [Independent],[$2.19<C_ind<=2.5$],[$2.207<C_ind<=2.3395$])
#cap[*Table 1.* Earlier guarantees use Ma and Simchi-Levi (MS), Example 3.3 and Theorem 3.4, and Giannakopoulos and Hahn (GH), version 3, Theorems 1.1, 1.2 and D.1. The last column rounds the first upper endpoint outwards.]

In economic terms, the two upper bounds would guarantee the seller at least $1/1.57997$ and $1/2.3395$ of optimal revenue, respectively. The separation already follows from I-U and G-L alone. The heterogeneous menu earns more than $2.207 M$, whereas I-U limits every iid mechanism to $1.57997 M$.

== Relation to earlier work
Hart and Nisan (HN) developed the comparison between simple prices and optimal multi-item revenue. Babaioff, Immorlica, Lucier and Weinberg (BILW, Theorem 2) established a factor of six for the better of separate selling and bundling. The dual approach of Cai, Devanur and Weinberg (CDW, Section 6) isolates one distinguished good. GH obtain sharper bounds by charging capped values and subtracting a largest excess. Their weighted bound $7S/6+4B/3$ can be stronger for particular pairs $(S,B)$ than a uniform estimate in terms of $max(S,B)$ alone.

Cai et al. (CGJ+) give a factor of 3.52. Huang (H) gives $R<=S+(pi^2/6)B$ and constructs a three-bundle example above $2.11 M$. Table 1 compares explicit guarantees for the same unrestricted benchmark. GH mention further numerical work in Appendices C.4 and D. The table makes no claim about unpublished constants. For the identical case, MS use two zero-cost goods with positivity probability $rho=3/(3+ln 2)$. Their menu obtains $2rho(2-rho)$ against $2rho$ from either simple policy, giving the displayed fraction.

== Why two arguments are needed
On the lower side we use an entry fee to collect some of the excess above a posted price, while retaining high prices for types that decline membership. The construction with unequal marginals also adds a highly concentrated group of goods. This follows the logic of GH, Appendix D, and is related to the seed completion in Huang (H, Lemma 5.1). Section 4 supplies the details needed for a finite instance, including the error in treating that group as constant.

On the upper side, Section 3 shows where adjusting a familiar inequality stops helping. Both proofs instead track how much utility incentive compatibility forces the buyer to retain. In Section 5 a single tail curve describes the identical goods. A signed correction depends on the other goods and can change the best threshold. The correction is bounded by a finite family of functions, then paired with information from two Laplace transforms. In Section 6 goods have distinct tails. We order all their excesses together and account for the utility lost when points are removed. Two statistics select a rule for a finite-dimensional bound. Section 7 describes the finite verification and its limitations.

= Model and common reductions
A single risk-neutral buyer values a set by the sum of its item values. Costs are zero. The $m>=1$ values $X_j$ are independent, nonnegative and finite almost surely. At a report $x$ an allocation $a(x) in [0,1]^m$ gives marginal probabilities, and $p(x)$ is expected payment. We impose weak incentive compatibility and individual rationality in expected utility, with an outside option worth zero. Thus, for all types and reports,
$ u(x)=x dot a(x)-p(x) >= max(0,x dot a(y)-p(y)). $
Write $R$ for the supremum of expected payments over measurable mechanisms satisfying these conditions. With $D=sum_j X_j$, define
$ b(Y)=sup_(q>=0) q pr(Y>=q), quad r_j=b(X_j), quad S=sum_j r_j, quad B=b(D), quad M=max(S,B). $
We require $0<M<infinity$. The constants in Theorems 1 and 2 are suprema of $R/M$ over all such laws and all finite $m$, with the indicated restrictions. We assume neither densities nor regularity. Zero-revenue coordinates vanish almost surely and may be discarded.

#tag[Utility and atoms.]
Extend utility off the support by taking the supremum of the menu's affine payoffs, including zero. Evaluating at any one type of finite utility bounds subsidies uniformly. The extension is finite, convex, nondecreasing, and 1-Lipschitz along each coordinate. Subtract $u(0)$ from utility by adding it to payments. Individual rationality survives and every payment is nonnegative, since the chosen affine payoff at zero is at most $u(0)$ before the shift.

Along a coordinate line, each original allocation lies between the left and right slopes. Complete the allocation elsewhere by a one-sided slope. This gives a monotone section whose integral between two values is the change in utility. The choice at a kink matters for an atom in a payment expectation. It makes no difference to the line integral. A monotone section taking values in $[0,1]$ is an average of indicators of upper intervals, by integrating its level sets. At the threshold itself we can upper-bound the value term by including the atom.

#tag[Reduction to bounded values.]
Condition on $A_N={X_j<=N " for all "j}$. This rectangle preserves the product structure and identical marginals when present. Every price's conditional revenue, multiplied by $pr(A_N)$, is bounded by its unconditional revenue. Thus $pr(A_N)M_N<=M$. A uniform bound $K$ for bounded laws implies
$ E[p(X) ii_(A_N)] <= pr(A_N) K M_N <= K M. $
If $M_N=0$ the conditional payment is zero. Monotone convergence and the supremum over mechanisms finish the reduction. For both upper proofs normalize $M=1$ by rescaling values and prices. For $m=1$ the level-set representation above and the utility integral give $R<=r_1$.

#tag[Ties in a finite menu.]
Any measurable maximizing selection implements a truthful mechanism. A fixed order on a finite menu suffices. For robustness, multiply every price by $1-epsilon$ for $0<epsilon<1$. If the old selection cost $p$ and a new one has original price $p'$, adding the two optimality inequalities gives $epsilon(p'-p)>=0$. The new receipt is at least $(1-epsilon)p$. Taking the supremum justifies the specified tie choices in Section 4 even with adverse tie breaking, as in HN.

#tag[Two common tools.]
First, a Poisson process $Pi$ on a finite measure space of intensity $mu$ satisfies
$ E sum_(z in Pi) f(z,Pi without {z}) = integral E f(z,Pi) dd mu(z) $
for nonnegative measurable $f$, counting multiplicities. This is the Mecke identity (Last and Penrose, Theorem 4.1). Conditioning on the count gives it directly from $n pr(N=n)=mu(Omega) pr(N=n-1)$ and exchangeability. We use it for insertion and for reading deletion densities against the original process.

Second, the entire family of bundle prices constrains the Laplace transform. Under $M=1$, $pr(D>x)<=min(1,1/x)$, the tail of a variable with density $x^(-2)$ on $[1,infinity)$. For $s>0$ this gives
$ L(s):=E e^(-s D) >= E_2(s):=integral_1^infinity e^(-s x) x^(-2) dd x. $
For independent values the left side factors. It therefore couples all the marginal laws in both upper bounds.


= What can be gained by optimizing caps? <caps>
For bounded nonnegative independent values, consider the cap inequality of GH, Proposition 3.1, equation (8). We give a direct proof for real-valued laws below. Write $z_(j)(c)=E min(X_j,c)$ and $Y_j=(X_j-c_j)_+$, with $x_+=max(x,0)$. The inequality gives
$ R<=U(c):=sum_j max(r_j,z_(j)(c_j)) + E[sum_j Y_j-max_j Y_j]. $
Let $U_* = inf_(c>=0) U(c)$. GH already use caps $d_j$ satisfying $z_(j)(d_j)=r_j$. These exist by continuity and $r_j<=E X_j$. We ask how small this particular right-hand side can become on the original distribution.

#tag[Derivation of the cap bound.]
For completeness, choose one index $i$ maximizing $Y_i$ at each report, breaking ties by index. For $j!=i$, charge $Y_j$ and bound the rest of $X_j a_j$ by $min(X_j,c_j)a_j$. Charge the entire utility to coordinate $i$. The remaining payment on that coordinate is at most
$ X_i a_(i)(X)-integral_0^(X_i) a_(i)(z,X_(-i)) dd z. $
Fix the other coordinates of item $j$ and decompose its allocation by levels. On a level with threshold $t$, the distinguished-coordinate expression contributes at most $t$ on the upper interval and zero otherwise. The other-coordinate expression contributes $min(X_j,c_j)$ on that interval. If $t<=c_j$, both are bounded by $min(X_j,c_j)$. If $t>c_j$, both are bounded by $t ii_(X_j>=t)$. The choice of distinguished item may depend on $X_j$, but each of these bounds holds on both events. Independence thus gives at most $max(z_(j)(c_j),r_j)$ after integrating over levels. The excess charges sum to $sum_j Y_j-max_j Y_j$, proving the inequality.

#tag[Proposition 3 (optimal caps).]
$U_* = U(d)$ even if all caps may differ.

_Proof._ Below $d_j$, raising $c_j$ to $d_j$ leaves the first sum fixed. The residual is nondecreasing in each excess and therefore cannot increase. Above $d_j$, the contribution $z_(j)(c_j)+E Y_j$ is constant. Lowering the cap to $d_j$ can only increase the subtracted maximum. Apply these changes one coordinate at a time. $square$

#tag[Corollary 4.]
For each fixed $m>=1$, the supremum of $U_* / S$ over bounded nonnegative product laws with $S>0$ is the harmonic number $H_m=sum_(k=1)^m 1/k$. Identical marginals on finite grids suffice.

_Proof._ For $m=1$ the assertion is immediate. For $m>=2$ we recall the estimate behind GH, Proposition 4.3. Put $c_j=r_j$ and $p_(j)(t)=pr(X_j>r_j+t)$. The residual integrand is
$ sum_j p_(j)(t)-1+product_j (1-p_(j)(t)) <= eta_(m)( overline(r) / (overline(r) +t)), quad eta_(m)(v)=m v-1+(1-v)^m, $
where $overline(r)=S/m$. Indeed the left side is coordinatewise nondecreasing. Use $p_(j)(t)<=r_j/(r_j+t)$, the arithmetic-geometric mean inequality on the product, concavity of $r/(r+t)$ in $r$, and monotonicity of $eta_m$. Integration by parts gives
$ overline(r) integral_0^1 (eta_(m)(v))/v^2 dd v = overline(r) [-(m-1)+m H_(m-1)] = S(H_m-1). $

For the reverse direction fix an integer $d>=2$ and take iid values supported on $d,d+1,...,d^2$ with $pr(X>=i)=d/i$ there. Each balanced cap is $d$. Proposition 3 gives
$ U_* / S = 1+1/(m d) sum_(i=d+1)^(d^2) eta_(m)(d/i). $
This is a right sum for the same integral after a change of variables. The integrand $eta_(m)(1/u)$ decreases for $u>=1$ and is bounded by $binom(m,2)/u^2$ by counting pairs of successes. The mesh and tail errors after division by $m$ are at most $1/d$ and $(m-1)/(2d)$. $square$

For a concrete gap between this bound and revenue, let $m=2$ and take the tail $2/i$ for integers $2<=i<=10$. Then $U_* / S=1+sum_(i=3)^10 i^(-2)>1.2997$, whereas GH, Theorem 1.3, implies $R/S<=1+W(1/e)<1.28$, with $W$ the principal Lambert function. We now return to the denominator $M$.

#tag[Proposition 5 (twenty goods).]
There is an iid instance with $U_* / M>1.58269$.

_Proof._ Let $r=27/10$. A good is worth zero with probability $31/40$ and otherwise takes integer values from 12 to 30, with unconditional tails $pr(X>=i)=r/i$ on this range. Thus $S=54$, each balanced cap equals 12, and
$ U_* = 54 + sum_(i=13)^30 [20r/i-1+(1-r/i)^20]. $
To bound $B$, use the common denominator $d=862625764000$. Write $A(z)=sum_(i=0)^30 a_i z^i$ with $a_i=d pr(X=i)$ and $b_j=[z^j]A(z)^20$. From $A (A^20)'=20A' A^20$,
$ b_0=a_0^20, quad j a_0 b_j=sum_(i=1)^min(j,30) (21i-j)a_i b_(j-i). $
An integer sweep of $k sum_(j=k)^600 b_j$ for $k=1,...,600$ gives a maximum at 84. Dividing by $d^20$ gives $53.91267<B<53.91268$. Between integers a price can be raised to the next integer with no loss of demand. Hence $M=54$ and $1.58269191<U_* / M<1.58269192$. The short checker also verifies the polynomial identity by evaluation in a base greater than $d^20$, so that no coefficient generates a carry. $square$

The example gives a partial answer to the question in GH, Section 6, about slack in the inequality. Pointwise cap optimization alone cannot yield a factor of 1.58. The conclusion concerns $U_*$, and puts no lower bound of that size on $R$. Conditioning, or using more of the incentive constraints, can evade the obstruction.



= Finite menus for the lower bounds <menus>
Both constructions start with goods that are rarely valuable. A high posted price recovers revenue from a buyer who values only a few goods. A buyer who values many goods finds it worthwhile to pay for access to lower prices. For a lower bound we only need revenue from this offered menu and upper bounds for *all* simple prices. The finite distributions are specified by the integer input files in the supplement.

== The identical case
Set
$ u=65536, quad H=159476, quad f=257768, quad m=10^14, quad A=10^16, quad
 lambda=61455479683163/10^13. $
For $i=u,...,H$, let $c_i$ be the integer cap at $i$ in #raw("iid65536.json"), or $A$ if omitted. Define $D_(u-1)=A$, $D_(H+1)=0$ and
$ D_i=min(D_(i-1),floor(A u/i),c_i), quad a_w=D_(u+w)-D_(u+w+1). $
Each value is independently positive with probability $lambda/m$. Conditional on positivity it equals $(u+w)/u$ with probability $a_w/A$, for $0<=w<=H-u$. Since $D_u=A$ and $i D_i<=A u$, the unit price is optimal and $S=lambda$.

Members pay $f/u$ and buy any subset at unit price 1. Nonmembers pay $H/u$ per item. Conditional on $k$ positive goods let $W_k$ be the sum of their excess indices $w$ and set $F_(k)(z)=pr(W_k<z)$, with $W_0=0$. The nonmember's maximum utility is zero. Join if $W_k>=f$ and buy every positive good, including goods worth exactly one. Otherwise buy every top-valued good. Marking any one of the $k$ goods at the top atom gives conditional payment, for $k>=1$,
$ (k+f/u)(1-F_(k)(f)) + H/u k a_(H-u)/A F_(k-1)(f-H+u). $
At $k=0$ payment is zero. The last term counts purchases with multiplicity. Limiting the nonmember to one good changes the calculation.

#tag[Finite check I-L.]
Lower-bound the binomial masses for $k=0,...,42$. Compute $(1-lambda/m)^m$ by repeated squaring with downward rounding on the grid $10^(-80)$. Use the consecutive ratio $(m-k)lambda/((k+1)(m-lambda))$, again rounding down, and retain lower masses $b_k$ at scale $A$. Discard the remaining nonnegative payments.

Starting at unit mass at zero, convolve with $a_w/A$ and round each output coefficient down at scale $Q=10^20$. At step $k$ retain indices below $max(f,18u-k u)$. The retained length decreases, and nonnegative increments preclude a return from the omitted tail. For a prefix of length $z$ still needed at step $k$, the accumulated deficit is at most $k z/Q$. Indeed convolution contracts the absolute error on any such prefix and a rounding loses at most $z/Q$. Add this deficit when upper-bounding $F_(k)(f)$ in the first payment term, clipping the resulting membership probability below at zero. Use the lower prefix in the second term.

For the bundle let $L=u D$ be the integer total value. For $j<18u$, combine the lower coefficients at $W_k=j-k u$ with $b_k$ and round down at scale $Q$ to get $l_j<=pr(L=j)$. The price and tail checks are
$ max_(1<=i<18u) i/u (1-sum_(j<i) l_j) <= 6.145547968379, quad
 (E L)/u - sum_(j<18u) j/u l_j < 2.138. $
Here $E L/u=lambda sum_w (u+w)a_w/(u A)$. The second expression bounds all prices at least 18 by the expected value on the upper tail. For prices below 18 round up to the next grid point, with a rounded price of 18 covered by the second estimate. The first sweep includes all other grid points and their atoms. Its largest upper estimate occurs at index 543964.

The polynomial products use four prime moduli and a transform padded to the full product length. The product of the primes exceeds $A Q$, an upper bound on any raw coefficient from the input masses. The Chinese remainder theorem therefore recovers integer coefficients before division. The code checks primality, orders of the roots, inverses and the product mass. The resulting outward bounds are
$ R>=8.501389841975, quad M<=6.145547968379, quad R/M>1.383. $
The calculation is for exactly $10^14$ goods. It involves no limiting rare-event approximation.

== The heterogeneous case
Block A has 33 groups of $n=2^20$ goods, with all draws independent. Use the array #raw("T1280.json") with $h=1280$ and $d=2^44$. Each row has a class 0 or 1, base index $a$ and tail vector $(T_0,...,T_l)$. Each good in this row has support contained in zero and the grid from $a/h$ to $b/h$, where $b=a+l$. For $0<=i<=l$ its marginal satisfies $pr(X>=(a+i)/h)=T_i/(d n)$ with the remaining mass at zero. The two classes need different discounts. Prices in the following table are in units of $1/h$.

#tabled((0.94fr,0.5fr,0.86fr,2fr),
[*Tier*],[*Fee*],[*Class 0*],[*Class 1*],table.hline(stroke:0.45pt+rule),
[Nonmember],[0],[$b$],[$b$],
[Basic],[1260],[$a$],[$2a/5$ for chance $2/5$, or $(2a+3b)/5$ for certainty],
[Full],[6729],[$a$],[$a$])
#cap[*Table 2.* Before any lottery draws the buyer makes one choice per item, including the option to skip it. A basic buyer can choose a lottery or certainty for a class 1 item. No second purchase is allowed.]

Let $U,V$ respectively sum $(h X-a)_+$ in classes 0 and 1. Maximized utilities in grid units are $0$, $U+2V/5-1260$ and $U+V-6729$. Certainty in the basic tier ties the lottery at the top atom and cannot improve on it below that atom. Choose the full tier if $V>=9115$, the basic tier if $V<9115$ and $5U+2V>=6300$, and nonmembership otherwise. Indeed $9115=5(6729-1260)/3$, and full utility is positive at this switch. Buy on equality and upgrade to certainty at the top.

In currency units let $A_i$ sum $a/h$ over positive goods of class $i$, and let $B_i$ sum $b/h$ over its top atoms. Start with full-tier receipts, adjust down to basic when $V<9115$, and finally adjust to nonmembership. The resulting payment is
$ &6729/h+A_0+A_1 + ii_(V<9115) ((1260-6729)/h + 3/5 (B_1-A_1)) \
 &+ii_(5U+2V<6300) (-1260/h+B_0-A_0+2/5(B_1-A_1)). $
Only prefixes of lengths 1260 and 9115 and their payment-weighted versions are needed. Independence of the classes reduces each sum on the last region to products of coefficients and prefixes.

#tag[Block B.]
Let $N=10^(10^6)$, $W=1110389566/2^30$ and $kappa=W/(N^2 H_N)$. Add $N^2$ independent goods whose values have tails $pr(X>=j kappa)=1/j$ at $j=1,...,N$ and are supported on these points. Offer this block independently of A as one bundle for $W(1-1/H_N)$. Its total $T$ has mean $W$, variance at most $2W^2/(N H_N^2)$ and separate revenue $W/H_N$. Indeed the unscaled second moment is $sum_(j<=N)(2j-1)/j<=2N$. Chebyshev's inequality gives sale probability at least $1-2/N$. Use $H_N>=ln N>2302580$, for instance by truncating the positive series for $2 op("artanh")(9/11)$ after degree 119 to bound $ln 10$.

#tag[Finite check G-L.]
Write $Z$ for the total in A. The coefficient bounds derived below give $E Z<2.636$, $sum_(j in A) E X_j^2<14.438$ and $E(Z+T)^2<100$. For an upper bound on the revenue of the grand bundle, first use $Z+W$. Sweep the grid $W+i/h$ through $i=23h$, including both endpoints. For $s>=23$ the revenue at $W+s$ is bounded by
$ (W+s) pr(Z>=s) <= (W+23) sum_(j in A) E X_j^2 / (23-E Z)^2 < 0.837. $
This follows from the variance bound and monotonicity of $(W+s)/(s-E Z)^2$. On $T<=W+10^(-13)$, lowering any nontrivial price by $10^(-13)$ captures its sales in the comparison model. The complement has probability at most $8 dot 10^(-34)$ by the variance estimate. Cauchy–Schwarz bounds its revenue contribution by less than $10^(-13)$. The total adjustment is at most $2 dot 10^(-13)$.

The marked sums give block A revenue above $1.248284562743$. Combining the blocks and retaining the unrounded endpoints gives
$ R>=2.28241498305890736, quad S<=1.03413131843662507, quad B<=1.034131065962. $
In particular $R/M>2.207$. The denominator uses only the upper bound. In fact $b(Z+W)>W$. At price $p=W+4542/h$ the sale event is $h Z>=4542$. Here is a separate lower certificate for that single price.

Set $K=4542$ and $Q=2^80$. Multiply the 33 one-item probability polynomials for $h Z$ once each, then square twenty times. Keep degrees below $K$ and round each coefficient down to a multiple of $1/Q$ after each product. The input coefficients are exact since $2^64$ divides $Q$. Truncation cannot affect lower degrees. The sum of absolute coefficient errors on these degrees grows by at most the sum of the input errors plus $K/Q$, since all factors have mass at most one. Thus if $A$ is the retained mass, the sale probability is at least
$ 1-A-(33 dot 2^20-1) K/Q >= 272813768191980534116645 / 2^80. $
Multiplication by $p$ gives more than $1.03413106>W$. This auxiliary comparison concerns the shifted sum, before replacing the constant by block B.


== Error control for the heterogeneous witness
Here are details of G-L that allow the polynomial calculation to be replaced by another implementation. Work modulo $z^K$ with the coefficient $ell^1$ norm. For one good write $J=(h X-a)_+$ for a membership computation, or $J=h X$ for total value. Write $L$ for one marked receipt in currency units, $p=pr(J=0)$,
$ X(z)=n(E[z^J]/p-1), quad Y(z)=n E[L z^J]/p. $
Here $X(z)$ denotes a polynomial. The constant coefficient in $Y$ includes a purchase at the base value even when the excess is zero. Across groups, the probability and marked polynomials are $P$ and $P B_*$, with
$ P=(product p^n) exp A_*, quad A_*=sum n ln(1+X(z)/n), quad B_*=sum Y(z)/(1+X(z)/n). $
These identities follow from independence and marking one factor of the product.

Let $Q=2^57$. Round $X,Y$ down coefficientwise at scale $Q$ to $x,y$. Approximate $A_*$ by $sum x-floor(sum x^2/(2n))_Q$ and $B_*$ by $sum y-floor(sum x y/n)_Q$, where $floor(.)_Q$ denotes the same rounding. For group norms $s=norm(X)$, $t=norm(Y)$ and retained lengths $l$, the error bounds are
$ delta_A &= K/Q + sum [s^3/(3n^2(1-s/n)) + l/Q (1+s/n)], \
 delta_B &= K/Q + sum [t(s/n)^2/(1-s/n) + l/Q (1+(s+t)/n)]. $
The geometric remainders give the first terms using $s<n$. Submultiplicativity and $norm(X-x),norm(Y-y)<=l/Q$ give the others. Downward powering on a $2^(-170)$ grid and conversion to the final grid cost at most $2/Q$ for the product of constant terms, since each squaring at most doubles the error.

Write $hat(A),hat(B)$ for the approximations. Generate coefficients by truncating $q_i=i^(-1) sum_(j=1)^i j hat(A)_j q_(i-j)$ towards zero. The computed norms satisfy $norm(hat(A))<5$, $norm(hat(B))<10$. The exact probability polynomial has norm at most one after truncation. Multiplying it by the exponential of the log error therefore costs at most $exp(delta_A)-1<=2 delta_A$. A local recurrence error, propagated through increments $j_1,...,j_k$ starting at index $i_0$, has weights $j_s/(i_0+j_1+...+j_s)$. Decreasing $i_0$ to zero and summing the products of these weights over all labeled permutations gives one by induction on the last increment. Symmetrizing bounds the total amplification by $sum_k norm(hat(A))^k/k! <243$.

Thus the probability and marked errors are bounded by $2delta_A+243(K+2)/Q$ and $delta_B+10(2delta_A+243(K+2)/Q)+K/Q$. Combine the two independent classes using the product error $L_1 e_2+L_2 e_1+e_1 e_2$ for norms $L_i$ and errors $e_i$. The aggregate payment error in A is below $6.142 dot 10^(-10)$. The total-value sweep uses $K=29440$, with probability error below $5.626 dot 10^(-11)$ multiplied by at most $W+23$. The two membership prefixes and the total-value sweep are the three coefficient tasks in G-L.

#tag[Integer range.]
In the scaled recurrence the code checks $sum_j j abs(hat(A)_j)<4000$ in probability units and bounds each previous coefficient in magnitude by 2. Thus every partial accumulator is bounded by $8000 Q^2<2^127$. Products before normalization are bounded by $100 Q^2$ for the input convolutions and $20 Q^2$ for the marked output, using the respective norm and coefficient bounds. These comparisons apply to the specified inputs with assertions enabled.

= Identical values and a common state threshold <iidproof>
For $m=2$, Section 2 and Corollary 4 give $R<=U_* <=H_2 S<=1.5M$ on each bounded conditional law, hence $R<=1.5M$ in the limit. For $m>=3$ let $X$ have the common law and set
$ g(z)=m pr(X>z), quad v(t)=|{ z>=0 : g(z)>t }|. $
Here the bars denote length. Then $g(z)<=min(m,1/z)$ and $v(t)<=1/t$. If $m E X<=1$, individual rationality suffices. Otherwise fix $c$ by $integral_0^c g(z) dd z=1$, so $m c>=1$. We first derive a revenue bound for a general cut $C>=0$.

== Charging utility by insertion
Take a unit-rate Poisson process on the positive half-line, marking each point uniformly by an item. The first depth $tau$ of a given mark is exponential of rate $1/m$. Map it to the upper quantile $T(1-e^(-tau/m))$, where $T(q)=inf{z>=0:pr(X>z)<=q}$. By independent thinning the item values have the desired law. Right continuity of the strict tail gives $T(q)>z$ exactly when $q<pr(X>z)$, including at atoms. A point at depth $mu$ offers value above $z$ precisely when $mu<L_(m)(g(z))$, up to null boundaries, where
$ L_(m)(t)=-m ln(1-t/m), quad L_(m)(m)=infinity, quad L_(infinity)(t)=t. $
Inserting a point can only increase one coordinate.

Choose an initial interval of length $E_0$, followed by finitely many intervals of lengths $N_i$ with positive integer weights $phi_i$. Let $Phi$ be the weighted number of points in the later intervals. For $F>0$, put
$ J(F)=integral_0^1 y^(F-1) exp(sum_i N_i (1-y^(phi_i))) dd y. $
Integrating a derivative gives $F J(F)=1+sum_i N_i phi_i J(F+phi_i)$. For insertion at depth $mu$ into configuration $pi$, define $w(mu,pi)$ as follows.

- Up to $E_0$, use $e^mu$ when there is no earlier point, and zero otherwise.
- In later interval $i$, use $e^(E_0) phi_i J(Phi+phi_i)$ if the initial interval is empty, and zero otherwise. Set $w=0$ beyond the last interval.

Adding points can only decrease the weight. For almost every configuration, all point depths in the finite working interval are distinct. On this event,
$ sum_(z in pi) w(z,pi without {z}) <= 1+integral_0^infinity w(mu,pi) dd mu. $
Here a point in the first argument stands for its depth. If the first point arrives at $s<=E_0$, both sides equal $e^s$. If the initial interval is empty and $Phi>0$, the left side is $e^(E_0) Phi J(Phi)$ and the right side is $e^(E_0)(1+sum_i N_i phi_i J(Phi+phi_i))$. They agree by the identity above. When $Phi=0$ and the initial interval is empty, the left side vanishes and no value of $J(0)$ is needed. Condition on the process outside the finite weighted range. Multiply by the nonnegative utility, apply the insertion identity of Section 2 inside that range and subtract the unchanged-utility term. We get
$ E u(X) >= 1/m sum_j integral E[w(mu,Pi) (u(X^(j,mu))-u(X))] dd mu, $
where $X^(j,mu)$ is the vector after inserting a point of mark $j$. All changes are nonnegative and bounded. Expand each change as an allocation integral, discarding heights below $C$.

Fix the other marks' configuration $y$. Let $Pi_1$ be the independent process of the distinguished mark, and $I(l,pi)=integral_0^l w(mu,pi) dd mu$. For the first original depth $tau_j$ of that mark, crossing $z$ is exactly the event $mu<L_(m)(g(z))<=tau_j$. The probability of the second inequality is $1-g(z)/m$. At $g(z)=m$ the crossing probability is zero. For $t<m$ define
$ n(t,y)=t-(1-t/m) E_(Pi_1) I(L_(m)(t), y union (Pi_1|_(L_(m)(t),infinity))), quad n(m,y)=m. $
Independent increments restrict only the distinguished process after conditioning on the absence of earlier points. Thus the charged density is $(g(z)-n(g(z),y))/m$. An allocation threshold $p>=C$ contributes at most $p pr(X>=p)+integral_p^infinity g/m$ before charging, and a threshold below $C$ at most $E min(X,C)+integral_C^infinity g/m$. The level-set decomposition and summation over marks give
$ R <= max(S,integral_0^C g(z) dd z) + E_y sup_(p>=C) [integral_p^infinity n(g(z),y) dd z]_+. $ <insert>
The supremum may be taken over a countable dense set with the endpoint, by continuity of the integral. It stays inside the expectation.

#tag[Why the sign matters.]
For $m=3$ take values $1/3$, $1/3+0.01$, $1/3+0.02$ with probabilities $1/2,1/3,1/6$. Here $M=1$ and $c=1/3$. Choose tail knots $(1/4,1/2,3/2)$, depths $E_i=L_3(e_i)$ and weights $(1,8)$. In the positive-probability state with no initial point of the other marks and $Phi=3$, the consecutive plateaus of $g$ beyond $c$ are $3/2$ and $1/2$. Direct substitution gives $n$ in $(-0.378,-0.336)$ and $(0.079,0.082)$ respectively. Integrating both plateaus and then taking the positive part would give zero. Starting at the second plateau gives a strictly positive amount.


== A family of upper envelopes
For a block of possible item counts $a<=m<=b$ put $l=L_(b)(t)$, $d=(1-t/a)_+$ and take depths $E_i=L_(b)(e_i)$ for knots $0<e_0<...<e_K<a$, with $e_0<=a-2$. Use consecutive differences as $N_i$. We describe three ways to upper-bound the signed function in (1). We use a single coupling across all heights. In particular, the auxiliary points used to dominate the integrand at different heights come from the same processes.

#tag[One integer.]
For $a=b=m$ keep the other marks at rate $r=1-1/m$. Up to $e_0$, the own points after $l$ do not affect the initial arrival calculation. On a later cell with left endpoint $p$, use own points after $L_(b)(p)$ in place of those after $L_(m)(t)$. There are weakly more points. The conditional average of $I$ therefore decreases, as required for an upper bound on $n$.

#tag[Finite blocks.]
For the accelerated finite blocks, $101<=a<=b<2000$ and the table ends below $a$. Increase the other intensity to $r=1-1/b$ and the own intensity to $1/a$ by two independent superpositions. On later cells use the same left-endpoint restriction. The retained own points include all original own points after $L_(m)(t)$, since $L_(b)(p)<=L_(m)(t)$. Also $l<=L_(m)(t)$ and $d<=1-t/m$. Keep the average over own points. These are couplings for the integration in (1). The original Poisson process in the insertion identity has rate one throughout.

#tag[General blocks, including an infinite upper endpoint.]
Include all own points with all other marks as one rate-one process, without further averaging, so $r=1$. Shorten the depth to $l$ and lower the multiplier to $d$. Conditional expectation of the resulting upper function dominates $n$. The positive part of a supremum of integrals is convex and order preserving. Conditional Jensen therefore allows the extra randomness to be kept throughout. The same argument applies to auxiliary points in finite blocks.

Write $H(t)$ for the upper function so obtained, of the form $t-d I$ with the specified conditional averaging. For $t>=a$ we can use $t$. States consist of a first other arrival $nu<E_0$, or, in its absence, a weighted later count $Phi$ of the other process of rate $r$. For a general block this other process is the combined one. In earlier-arrival states,
$ H(t)=t-d (e^(min(l,nu))-1). $
Until the first arrival this is nonpositive because $t/d=t+t^2/(a-t)<=t+t^2/2<=e^l-1$ for $t<=e_0$. The restriction $e_0<=a-2$ is used for this sign estimate. After the arrival the expression increases up to $a$. With no early arrival the same nonpositivity holds through $e_0$. Thereafter $H$ increases with $Phi$ because $J$ decreases. In every case the states have a common order of decreasing $H$ for *all* $t$, first smaller $nu$, then larger $Phi$.

For each state, set $tilde(H)(t)=[H(t)]_+$ if $H(s)>0$ for some $0<=s<t$, and set $tilde(H)(t)=H(t)$ otherwise. This definition requires no least argument with positive value. By piecewise continuity one may test rational arguments and the finitely many knots. This raises the integrand and preserves the order of states. Since $g$ decreases, all positive contributions of $tilde(H)(g(z))$ precede its negative ones in $z$. The best suffix starting at $p>=C$, with zero allowed, is therefore the positive part of the integral from $C$. Ordered states with a positive integral form an initial segment.

#tag[Lemma 6 (one group for the entire integral).]
For every initial segment $theta$ of the states there exists a group $k$ such that, for every $t$ in the table domain, the signed contribution $psi_(theta)(t)=E[ii_theta tilde(H)(t)]$ is at most $T_(k)(t)$ as defined below. Consequently
$ R <= max(S,integral_0^C g) + max_k integral_C^infinity T_(k)(g(z)) dd z. $ <groups>

_Proof._ If only early states occur, dominate their contribution by the integral of their positive parts over all early arrivals. This is group zero. Otherwise keep the signed expectation over all early arrivals. Partition the later counts by descending cutoffs $infinity=F_0>=F_1>=...>=F_q=0$. For the strip containing the end of the segment, include the signed modified contributions for $Phi>=F_i$ and the positive parts for $F_(i+1)<=Phi<F_i$. Smaller counts contribute zero. This dominates the required contribution simultaneously at every $t$. Enlarging these bounds by interpolation as described next defines $T_k$. A cut $C>0$ requires a table only through $min(m,1/C)$, since $g(z)$ is no larger for $z>=C$. For the third cut formula below the table reaches through the corresponding limit at the lower cut. Integrate for the specific segment selected by the positive integral, then maximize over groups. $square$

For a fixed law, item count and cut, the selected segment consists of states whose modified integral is positive. The group may depend on that segment. It may not vary with height. Each row therefore fixes a *single* cut formula before selecting the group. The price multipliers, which bound the resulting integrals individually, may vary across groups. When a row covers several count blocks, take the pointwise maximum of their knot bounds separately for each group index. The index witnessing the bound for the actual block remains an admissible choice.

== Constructing the tables
On a cell above $e_0$, the no-early-arrival integral $I$ is affine nondecreasing in $l$ after freezing the own restriction. The function $-d l$ has second derivative $l'(2/a-d l'/b)>=0$ for $t<a$. This proves cellwise convexity of $H$. Moving the restriction to the next left endpoint can only lower $H$ at a boundary. Keep the larger limiting value. If a state has already crossed zero, use the positive part, which is again convex. If it starts nonpositive, convexity precludes a return to negative values in that cell after becoming positive. Hence a running crossing flag at the knots suffices. Flagging a state early is safe. Treat $a$ as a separate boundary.

For clarity, the early contribution integrated from depth zero up to $X<=min(l,E_0)$ is
$ (t+d)(1-e^(-r X))-d cases((b-1)(e^(X/b)-1) & quad r=1-1/b, X & quad r=1). $
For the positive part, truncate also at $ln(1+t/d)$. On $t<=e_0$ the pre-arrival amount is nonpositive, so the positive part can equivalently be obtained by integrating the positive part of the affine post-arrival formula over all early states. This proves convexity for the early-only group.

For a group using the signed early contribution let $Q=e^(-r E_0) pr(Phi<F_i)$, with $Phi$ here measured in the later intervals. On $t<=e_0$ all omitted states have the same nonpositive value and partial-strip positive parts vanish. The group expression reduces to
$ cases(
 t^2(1/a-1/b)/(1-t/b) + Q[d(e^l-1)-t] & quad r=1-1/b,
 t-d l +Q[d(e^l-1)-t] & quad r=1.
) $
Indeed $E(e^(min(l,nu))-1)$ equals $t/(1-t/b)$ or $l$, respectively, for an uncensored exponential arrival $nu$. In the first line the bracket has second derivative $e^l l'[(1+1/b)d l'-2/a]>=0$. For the second, put $A=1-Q e^l in [0,1]$. Its second derivative is $d (l')^2[1-A(1+1/b)]+2 A l'/a>=0$, using $d l'<=1$ and $a<=b$. The first line includes the single-integer case. The formulas use $1/b=0$ at infinity where applicable.

Thus chords of valid knot bounds dominate within each cell. Split at block boundaries and take maxima for applicable blocks. For the initial interval $0<t<=t_0$ with $t_0$ the binary input near $10^(-4)$, only an early point can yield a positive contribution. Its density is at most one and $H_+<=(t-d nu)_+$ there. Thus $E H_+<=t^2/(2d)<=0.51 t^2$. Raise the first positive knot to at least $0.511 t_0^2$ and interpolate quadratically from the origin.

For independent Poisson counts of means $lambda_i$ and integer weights $phi_i$, the generating function gives $F q_F=sum_i lambda_i phi_i q_(F-phi_i)$, with $q_0=exp(-sum_i lambda_i)$ and negative indices zero. The implementation bounds the probability above the retained range by subtracting the sum of lower probabilities from one, rounding the result upwards. The backward recurrence for $J$ starts with the lower bounds $1/F$ beyond its cutoff. Omitted own-count summands lower the subtracted integral. Omitted other-count mass needs an upper bound on its positive contribution, supplied by the tail probability times $[t-d(e^(E_0)-1)]_+$ above $e_0$. Negative terms must be multiplied by lower probability bounds.


== Using two bundle-price constraints together
Define $W(s)=integral_0^infinity s e^(-s z)g(z) dd z$. Independence and identical marginals imply $L(s)=(1-W(s)/m)^m$. For a row covering $m_1<=m<=m_2$, write $B_(b)(y)=b(1-y^(1/b))$ for $0<y<=1$, and $B_(infinity)(y)=-ln y$. This inverse is increasing in $b$ and decreasing in $y$. Thus $W(s)<=B_(m_2)(E_2(s))$.

For $0<s_1<s_2$ and $beta>=0$, set $phi(x)=-e^(-s_1 x)+beta e^(-s_2 x)$. If $beta>=1$, $phi(x)<=beta-1$. Otherwise take any $h>=0$ with $phi'(h)>=0$. The derivative changes sign at most once, from negative to positive. Thus
$ E phi(D) <= max(phi(0),phi(h)) + integral_h^infinity phi'(x) min(1,1/x) dd x =: -rho_beta. $
For $beta>=1$ use $rho_beta=1-beta$. It follows that for $w=W(s_2)$,
$ L(s_1) >= max(E_2(s_1), max_beta {rho_beta+beta(1-w/m_1)_+^(m_1)}). $
Use any finite collection of those lines. Applying $B_(m_2)$ gives bounds on $W(s_1)-sigma W(s_2)$ for $sigma>=0$. On a subinterval of possible $w$, evaluate the transform lower bound at the right end, and the term $-sigma w$ at the left. Above $m_1$ the power is zero, so subdivision can stop there. A verified derivative sign suffices for the choice of $h$. No concavity assumption about the combined inverse is needed.

== From price constraints to a finite maximization
Each price inequality now reads $integral kappa_i g<=b_i$, with kernel $s_1 e^(-s_1 z)$ alone or minus $sigma s_2 e^(-s_2 z)$. Fix a row with $l<c<=h$. For each group write $T=T_k$. The table permits three choices.

+ Use $C=l$ and bound the base term by one.
+ Use $C=h$ and base $integral_0^h g$. This is at least one.
+ Start with the exact $C=c$ and base one. Use $delta(integral_0^c g-1)=0$ with $delta=gamma-gamma_1$. Move the cut back to $l$. The cost is at most
  $ Delta = (h-l) max_(0<=t<=min(m_2,1/l)) [delta t-T(t)]_+. $
  Indeed the difference is the integral of $delta g-T(g)$ from $l$ to $c$. On the first small cell use $T>=0$ and on linear pieces use endpoints.

The choice among these three formulas is a row parameter. For the first two choices add $gamma(integral_0^h g-1)+gamma_1(1-integral_0^l g)$ and set $Delta=0$. In every case add $sum_i alpha_(i)(b_i-integral kappa_i g)$, with all $alpha_i,gamma,gamma_1>=0$. Use $C=l$ for the reduced third case. Put $j=1$ for the second choice and $j=0$ otherwise, and $d_0=l$ for the third, $h$ otherwise. The cost function is
$ B_*(y)=-sum_i alpha_i integral_0^y kappa_(i)(z) dd z +(gamma+j) min(y,d_0)-gamma_1 min(y,l). $
By integrating first in height, the bound for this group becomes
$ 1-j+sum_i alpha_i b_i-gamma+gamma_1+Delta
 + integral_0^(m_2) [T'(t)(v(t)-C)_+ + B_*(v(t))] dd t. $ <dual>
Here $v(t)=0$ above $m$ and $T'$ need only be defined through $min(m_2,1/C)$, since its factor then vanishes. Integrability follows first on the bounded original law. Raising additional knots replaces the whole upper function before differentiating. There is no requirement that its derivative be an upper bound.

#tag[Lemma 7 (monotone paths).]
Partition positive $t$ into cells and partition possible values $y=v(t)$ into ordered intervals. If $U_(i j)$ bounds the integrand times the width of cell $i$ when $y$ lies in interval $j$, the maximum path sum with nonincreasing interval indices bounds the integral on those cells.

_Proof._ Choose one point uniformly inside each cell. For every realization the indices form an allowed path, since $v$ is nonincreasing. Its sum dominates the sampled sum. Take expectations. The observation handles jumps and passages through several intervals in one cell. $square$

State zero groups $0<=y<=C$ and the higher states are left-open and right-closed. A condition $v(tau)<=u$ gives an upper bound to the right of $tau$, whereas $v(tau)>u$ gives a strict lower bound to its left. Split at query points, relax $1/t$ at the left edge and retain every compatible interval. Starting with zero, the recurrence is $D_(i j)=U_(i j)+max_(k>=j)D_(i-1,k)$, omitting infeasible states.

To bound a cell, split at positive-coefficient minimum kinks and use $-B''_*<=D_0$ on smooth pieces. Negative-coefficient minimum kinks have upward slope jumps. Thus $B_*(y)+D_0 y^2/2$ is convex there. The error above the chord on width $h_0$ is at most $D_0 h_0^2/8$. Only negative exponential coefficients require curvature penalties. Combine the affine $T'$ term with each endpoint before taking the larger value.

For $0<t<t_0$ the quadratic bound and $v<=1/t$ contribute at most $2T(t_0)/t_0$ after integration, plus $t_0 sup B_*$ including the unbounded range. Above $min(m_2,1/C)$ use prefix maxima of $B_*$ through $1/t$. On the first $y$ cell of width $h_0$, the same chord estimate with $B_*(0)=0$ gives
$ B_*(y)<= y ((B_*(h_0))/h_0 + D_0 h_0/2). $
When $m_2=infinity$ the test requires a nonpositive right-hand slope bound at the origin. Otherwise integrate the possible positive remainder through the finite endpoint.

#tag[Finite check I-U.]
The required statement is that the rows cover all eligible $(m,c,v)$, and that each covering row bounds every group by at most $1.57997$. Section 7 gives the row counts and the largest recorded upper endpoint. Lemmas 6 and 7, the two small item counts and the uniform reduction of Section 2 then give the upper bound of Theorem 1. A strict pointwise comparison to $1.58$ with no common margin would not suffice for the supremum.


= Independent values and deletion by rank <generalproof>
Assume again $M=1$. Choose $c_j$ so that $E min(X_j,c_j)=r_j$, and choose $C_j>=c_j>=r_j$ as specified below. Put $S_C=sum_j E min(X_j,C_j)$ and, for $t>0$,
$ p_(j)(t)=pr(X_j>C_j+t), quad m_(j)(t)=-ln(1-p_(j)(t)), quad x(t)=sum_j m_(j)(t). $
These depths are finite since $p_(j)(t)<=r_j/(C_j+t)$. The argument will produce a convex function $f_*$ of total depth and a separate correction for large individual tails.

== Representing atoms and charging a path
Fix $epsilon>0$. For each item put a unit-rate Poisson process on $(0,m_(j)(epsilon))$. Assign a decreasing generalized inverse height $y$ so that $y>t$ exactly when local depth $u<m_(j)(t)$ for $t>=epsilon$, apart from null boundaries. Use the highest point plus $C_j$ for the value. When no point remains, use a pre-sampled independent draw conditional on $X_j<=C_j+epsilon$. Initially the tail above $C_j+t$ is $1-e^(-m_(j)(t))$, giving precisely the original law. The same fallback draw is used throughout deletion.

Merge the intervals in descending height, breaking ties by item index and then increasing local depth. Write $a$ for the total length preceding an inserted point in this order. At a height atom $y$, the block is $[x(y),x(y-)]$. Within it add the lengths of earlier tied items and the local offset $u-m_(j)(y)$ to $x(y)$. This preserves length on every initial segment, by the quantile transform on the atomless part and by filling each jump in order. The merged process has rate one on $[0,L]$, $L=x(epsilon)$, and
$ u<=a<=x(y-). $
Marks may depend on depth. All rank operations below use the merged order. Integrals over inserted points retain the original conditional marks.

#tag[Lemma 8 (deletion budget).]
Suppose the expected counting measure of deletion visits, recorded as the point deleted and the configuration just after deletion, has density at most $e^u$ against local length times the original Poisson law, also conditional on the fallback draws. Then
$ R <= S_C + E sum_j (X_j^"end"-C_j)_+, $
where the endpoint values use the same draws after the path terminates.

_Proof._ For a downward crossing at $t>=epsilon$, the remaining configuration must have no point of this item before $m_(j)(t)$. With respect to the original law of the other coordinates, the crossing density $g_(j)(t, dot)$ is at most
$ exp(-m_(j)(t)) integral_0^(m_(j)(t)) e^u dd u = p_(j)(t). $
For $0<t<epsilon$, every deleted point corresponds to a height above $epsilon$. A crossing of $t$ therefore also crosses $epsilon$, with exactly the same other coordinates. Its density is bounded by $p_(j)(epsilon)<=p_(j)(t)$. Total utility loss telescopes and is at most the initial utility. Each loss equals the allocation integral for the coordinate that decreased. A deletion that leaves the coordinate fixed costs zero.

For a threshold $P>=C_j$ the price term is at most $r_j$. After subtracting the crossing charge the rest is bounded by the integral of $p_j-g_j$ over all positive heights, since this difference is nonnegative. For $P<C_j$ use $E min(X_j,C_j)$ for the first term. Average over the other coordinates and all thresholds. The total crossings at any height are the initial indicators minus the final indicators. Integrating proves the claim. $square$

== Deleting the first three ranks and reserving one more move
First delete the highest point if one exists. Next scan the second and third ranks, where a rank is one plus the number already retained ahead of a candidate. A deletion leaves the rank unchanged. On a retention advance to the next rank. Probabilities are specified by visit densities with respect to the original configuration law. For a fixed retained prefix ending at $v$, starting density $w_0$ and candidate depth $b$, solve
$ W(b)=w_0+integral_v^b min(W(s),1) dd s. $
Delete with probability $min(W,1)/W$ when $W>0$. The deletion density is then at most one and the retention density is $(W-1)_+$. To verify the prescription, precompute this probability as a function of the prefix and candidate. Inserting a previous deleted candidate at any $s in (v,b)$ by the Mecke formula gives the actual visit density the linear integral equation with this fixed probability multiplying the unknown density. Iteration bounds the remainder by a constant times $L^k/k!$, so the solution is unique. For positive initial value the solution grows exponentially up to one and linearly thereafter.

If the first point after the initial deletion is at $a$, the possible insertion length of the deleted point is $a$. Thus the rank-two function $U(a,b)$ starts at $U(a,a)=a$. Set
$ h(a)=cases(a-ln a & quad 0<a<1, 1 & quad a>=1). $
The retention density at $b$ is $(b-h(a))_+$. Start the rank-three function $V(a,b,c)$ at $V(a,b,b)=(b-h(a))_+$. For a nonempty configuration after these stages, its density $D_L$ depends on the number of points left,
$ D_L=cases(
 U(a,L) & quad "one point",
 V(a,b,L) & quad "two points",
 (V(a,b,c)-1)_+ & quad "three or more points").
$
Here $a,b,c$ are now the first retained depths when present. If the finite configuration is continued by independent Poisson points past $L$, denote the third line on the continued process by $D_infinity$. Then $D_L=E[D_infinity | "finite configuration"]$ under the reference law. Integrating $e^(-z)(W-W')(L+z)$ from zero to infinity gives $W(L)$ directly. Apply this once or twice to get the two shorter cases. In the one-point case the first integration converts the rank-three terminal weight to its starting mass at the second point. This is precisely the rank-two retention density, so the second integration gives $U(a,L)$. The empty configuration needs no continuation since it contributes no residual point.

With $D_L>0$, split the available density between two mutually exclusive actions and termination. For the local depth $u$ of the highest remaining point, the first action deletes it once and stops, using mass $min(D_L,1,e^u-1)$. With at least three points, the second action continues at rank four with starting mass
$ R_4=ii_(c>=b+1) (V(a,b,c-1)-1)_+. $
Take $R_4=0$ when $c<b+1$, without evaluating $V$ before its initial depth. Divide each mass by $D_L$ to obtain its probability. If $R_4>0$, the last unit of linear growth gives $R_4<=(D_L-1)_+$. The actions therefore fit in $D_L$. Subsequent ranks obey the same visit equation, with the retained density feeding the next rank.

For fixed deleted point and remaining configuration, the number of preceding remaining points determines the ordinary rank uniquely. Ordinary deletion densities hence total at most one. The extra top deletion adds at most $e^u-1$. This proves the hypothesis of Lemma 8. The one-unit delay allows this extra deletion without overspending the density at rank four.

== Residual count and convexity
Consider first a reference process that simply continues through all ranks without the delay or extra deletion. Its initial threshold is zero. If the preceding threshold is $h$ and a retained depth $u>h$ is used, the next threshold is
$ h' = cases(h+1 & quad u-h>=1, u-ln(u-h) & quad 0<u-h<1). $
This follows from the exponential and linear portions of $W$. Each step raises the threshold by at least one. Let $E_(r)(x,y)$ be the Lebesgue volume of ordered tuples $0<u_1<dots.c<u_r<=x$ for which every update is admissible ($u_i>h$ just before the update) and the final threshold is at most $y$. Use $E_0(x,y)=ii_(y>=0)$, and zero for negative $y$. For $0<=y<=x$ integration over the last retained depth gives
$ E_(r)(x,y)=integral_0^y E_(r-1)(u,u-exp(u-y)) dd u
   +integral_y^x E_(r-1)(u,y-1) dd u. $
Indeed for $u<=y$ the preceding threshold cannot exceed $u-e^(u-y)$. For $u>y$ the linear branch requires it to be at most $y-1$.

Let $d_(n)(b)$ denote the unconditional deletion density at rank $n$ in this reference process. The first density is $d_1(b)=e^(-b)$. For $n>=2$,
$ d_(n)(b)=integral_0^b e^(-u) integral_0^(e^(u-b)) E_(n-2)(u,u-z) dd z dd u. $
To see this, fix the last retained point $u$ and preceding threshold $h$. The reference prefix and gap density times the capped deletion rate is $e^(-u) min((u-h)_+,e^(u-b))$. Express the minimum as an integral of indicators. The sums are locally finite by the unit increase in thresholds.

Translating the third and later retained depths forward by one realizes $R_4$ with the original subsequent spacings. The extra empty length contributes $e^(-1)$. Thus the expected number of points remaining through depth $x$, before subtracting the extra top action, is
$ f_*(x)=x-integral_0^x sum_(n=1)^3 d_(n)(b) dd b
 -e^(-1) integral_0^((x-1)_+) sum_(n>=4) d_(n)(b) dd b. $
Ordinary decisions through depth $x$ depend only on the preceding prefix. The split reserves the stated mass for later ranks regardless of the other action. This legitimizes the calculation at every prefix of the finite process.


#tag[Lemma 9.]
The function $f_*$ is convex, $0<=f'_*(x)<=1$, $0<=f_*(x)<=x^2/2$, and $f'_*+f''_*>=1/e$ almost everywhere.

_Proof._ Put $D_(r)(b)=E_(r)(b,b)$ and $A_(r)(b)=integral_0^1 E_(r)(b,b-z) dd z$. Differentiation of the density integral gives $e^b d'_(n)(b)=A_(n-2)(b)-D_(n-1)(b)$ for $n>=2$. Since $A_r<=D_r$, the second derivative of $x-integral_0^x (d_1+d_2+d_3)$ times $e^x$ is at least $D_2(x)$. The derivative of $sum_(n>=4) d_n$ times $e^x$ is at most $D_2(x)$ by telescoping. In particular, for $x>1$ the two bounds give
$ e^x f''_*(x) >= D_2(x)-D_2(x-1)>=0. $
The factor $e^(-1)$ cancels the change of exponential weight under translation. Monotonicity of $D_2$ follows by inclusion of the defining prefix sets. The densities are continuous and locally absolutely continuous, with no downward jump in $f'_*$ at a join. For $x<=1$, $f'_*=x e^(-x)$ directly. Beyond one $f'_*$ lies between $1/e$ and one by convexity and nonnegative deletion densities. Integrate $f'_*<=x$ and use the exact expression near zero to conclude. $square$

== A correction from the extra highest point
Fix an inserted point at merged depth $a$ and local depth $u$. The probability of no preceding point under the reference law is $e^(-a)$. Put $d=min(1,e^u-1)$. Concavity of $min(D,d)$ and the continuation identity for $D_L$ allow a lower estimate with $D_infinity$. Conditional on the point being first, the next point $b$ exceeds $h(a)$ with probability $min(a,1)$. Given this, $b-h(a)$ stochastically dominates a unit exponential. The following spacing is an independent unit exponential.

For a unit exponential starting value $w$ and an independent exponential spacing, the chance of reaching $V>1+z$ is obtained by integrating over $w$ in three ranges. For $0<w<1$ it is $w e^(-z)$ conditionally, for $1<=w<=1+z$ it is $e^(w-1-z)$, and above $1+z$ it is one. Averaging and integrating in $z$ through $d$ bounds the extra deletion mass below by
$ e^(-a) min(a,1) H_0(d), quad H_0(d)=integral_0^d e^(-z)(1-1/e+z/e) dd z=1-(1+d/e)e^(-d). $

Let $p=1-e^(-u)$, and let $B_0(y)$ be any continuous upper bound on $x(y-)$ at the point's height. Put $k(y)=min(1,4e^(-B_0(y)))$. For $a<=1$, $a e^(-a)>=u e^(-u)>=p(1-p)$. Otherwise use $4p(1-p)<=1$ and $a<=B_0(y)$. Hence $e^(-a)min(a,1)>=p(1-p) k(y)$.

We use $H_0(d)>=min(0.63p+0.55p^2,0.48234375)$. For $d<1$ substitute $p=d/(1+d)$ and lower-bound
$ (1+1.37d-0.18d^2)e^d-(1+d/e)(1+d)^2 $
by using the fourth Taylor polynomial and $1/e<=0.368$. The terms through degree three, divided by $d$, give $0.002-0.046d+(911/3000)d^2$, with negative discriminant. The remaining terms sum to a nonnegative multiple of $d^4$ on $[0,1]$. At $d=1$ use $H_0(1)>0.48234375$. Define a new function $J$ for the rest of this section by
$ J(p)=cases(0.21p^3+0.1375p^4 & quad p<=0.525,
 0.241171875p^2-0.0256395849609375 & quad p>=0.525). $
Its derivative equals $p$ times the displayed minimum.

Suppose $G>=0$ satisfies $integral_0^y G(t) dd t<=y k(y)$ for all $y>0$. A point of height $y$ contributes its height to the residual point integral. The substitution $(1-p)dd u=dd p$ therefore gives at least $integral_epsilon^infinity G(t)J(p_(j)(t)) dd t$ in extra savings per item, up to $epsilon J(1)$ from truncating the height. This uses the whole depth interval of an atom. A single endpoint of the jump would fail to give the integral of $J'$. For $t>=epsilon$, the number of final goods above threshold is at most the residual point count. The omitted heights cost at most $m epsilon$, and $x(t)<=sum_j ln(1+r_j/t)$ is integrable near zero. Taking $epsilon$ down to zero in Lemma 8 gives the central inequality
$ R <= S_C + integral_0^infinity [f_*(x(t))-G(t)sum_j J(p_(j)(t))] dd t. $ <general>

== Selecting a rule without circular dependence
For a good put $c=c_j$, $q=r_j/c$, and use the common table to fix $C=lambda c$. The two analytic boundary regions are specified below. Form a measure $mu$ by summing length on all intervals $[C_j-r_j,C_j]$, keeping separate copies for overlaps. Its mass is $S<=1$. Include *every* item before any later optimization. Since $p_(j)(t)<=r_j/(C_j+t)$,
$ x(t)<=integral (dd mu(z))/(z+t). $
This holds also if an arbitrary subset of the tails is set to zero.

Move mass outside the 194 nodes to the nearer endpoint. Between nodes split linearly to preserve its mean. Add missing mass $1-S$ at the last node, obtaining a probability $mu'$. Select a rectangular rule by the two integrals of $s/(s+z)$ and $b/(b+z)$ against $mu'$, with $s=0.12$ and $b=4$. The rule specifies the mixture of exponentials, penalties and correction parameters. Only now may we choose the tangent parameters $K_i$ for each item rectangle. The same vector must apply to the intercepts, slopes, curvature bounds and four corners. Changing $lambda$ at this stage would change the statistics.

#tag[Depth estimate.]
Write $m_0,n_0$ for the two averages against the original $mu$. Use the rule's upper endpoint of the first coordinate plus $0.00008$, capped at one and rounded up to the prescribed level, as an upper bound $M_0$ on $m_0$. Use the lower endpoint of the second minus $0.002$, floored at zero, as a lower bound $N_0$ on $n_0$. The permitted levels for $M_0$ are
$ 0.1251, 0.1408, 0.1486, 0.1564, 0.1642, 0.1720, 0.1876, 0.2501, 0.5001, 1. $
Use the smallest admissible level. For example, a first-coordinate upper endpoint $1/4$ gives $0.2501$, since the value to round up is $0.25008$. Increasing the level weakens the correction and can change a numerical decision. The first loss is bounded by the first node divided by $s$. The second increase inside $[l,h]$ is at most $(h-l)^2/(4+l)^3$ by the chord error. The last node's value bounds the increase beyond it and for missing mass. The node comparisons are part of G-U below.

Take $dd nu=z/(s+z) dd mu$ completed at infinity to mass $1-m_0$. Then $integral (z+b)^(-1) dd nu=(n_0-m_0)/(b-s)$. Jensen's inequality for $X/(1-(b-s)X)$ at $X=1/(z+b)$ gives, for $t<=s$ and $N_0>M_0$,
$ integral (dd nu(z))/(z+t) >= ((N_0-M_0)(1-M_0))/((b-s)(1-N_0)). $
Use any nonnegative $alpha$ below this bound, or zero if $N_0<=M_0$. Since $t x(t)<=m_0-(s-t)integral (z+t)^(-1) dd nu$, put $v=M_0-s alpha$. A continuous upper bound is $B_0(t)=v/t+alpha$ through $s$ and $M_0/s$ thereafter, by monotonicity of $x$.

#tag[Choosing the correction.]
Set $eta=min(1,4e^(-M_0/s))$, $A<=4 e^(-alpha)$ positive, and $R_0(t)=min(1.43,A(1+v/t)e^(-v/t))$. Use $G=R_0$ to a switch $T$ and $eta$ thereafter. For $M_0<=0.1876$ the finite checks give, with $u=0.56$,
$ T>=u v, quad A u v e^(-1/u)+1.43(T-u v)<=eta T, quad A e^(-v/T)>=eta. $
As $R_0$ is increasing and $integral_0^y R_0<=A y e^(-v/y)$, its average up to any $y<=T$ is at most $eta$ and at most $A e^(-v/y)$. Together these give the required bound by $k(y)$ on both sides of $s$. For $y>T$ the last inequality ensures $k(y)>=eta$. For the other rules $T=s$, $alpha=0$, $A=4$ and $4e^(-M_0/y)<=eta$ through $s$ in that regime. Since $alpha>=0$, every rule has $0<A<=4$. The value 4 occurs for exactly 18 of the 57 active rules, those with $M_0>0.1876$. The other 39 have $A<=3.547681$. The finite data use rational choices of $alpha,A,T$, computed from the rectangle of the rule. The routine #raw("chosen") in #raw("products/general_inputs.py") specifies those choices. The inequalities above, checked by #raw("cumulative"), suffice regardless of how the rational choices were found.


== Endpoint reduction and the cost of one item
Fix the other depths at a sum $a$ and let $F(p)=f_*(a-ln(1-p))$. Lemma 9 implies
$ F''(p)>=1/(e(1-p)^2), quad
 p F'(p)-F(p)+F(0) >= 1/e (p/(1-p)+ln(1-p)). $
For $0<=G<=1.43$ the last expression dominates $G(p J'(p)-J(p))$. To verify this, take $k=21/40$, $D_0=2.719 dot 1.43$ and $P(p)=sum_(i=2)^10 ((i-1)/i)p^(i-2)$. The power series for the bracket divided by $p^2$ has nonnegative terms. With $e<2.719$ it suffices to check the following polynomials.

#block(breakable:false)[
#tabled((0.65fr,2.15fr,1.08fr),
[*Range*],[*Polynomial*],[*Least coefficient*],table.hline(stroke:0.45pt+rule),
[$[0,k]$],[$P-D_0(0.42p+0.4125p^2)$],[$7183550571/3276800000000$],
[$[k,1]$],[$p^2 P-D_0(0.241171875p^2+0.0256395849609375)$],[$111389439469329/104857600000000000$])
#cap[*Table 3.* For $p=l+(h-l)x$, convert power coefficients $a_i$ to Bernstein coefficients $sum_(i<=j) a_i binom(j,i)/binom(d,i)$ of degree $d$. The basis is nonnegative and sums to one. These are 9 and 11 rational comparisons.]]

Consequently the slope from zero of $F-G J$ is nondecreasing. This is enough for a maximum at an endpoint on $[0,r_j/(C_j+t)]$, even after addition of a linear function of $p$. Global convexity of $F-G J$ would be a stronger and in general false assertion. For example, $a=0.45$ and $p=0.4$ give $a-ln(1-p)<1$, where $f'_*+f''_*=e^(-a)(1-p)$. At $G=1.43$ we have $e^(-a)/(1-p)<G J''(p)$.

#tag[Laplace prices.]
The rule gives 22 positive scales $tau_i$ and weights $rho_i>=0$ summing to one. Write $I_i=-tau_i ln E_2(1/tau_i)$. For one item, drop the subscript $j$, let $p(u)=pr(X>u)$ in original price coordinates and choose $K_i>=1$. Put
$ w(u)&=sum_i rho_i K_i e^(-u/tau_i), \
 B_K&=sum_i rho_i tau_i [ln K_i-K_i+1+K_i q (1-e^(-c/tau_i))]. $
For $x_i=1-E e^(-X/tau_i)$ use $-ln(1-x_i)>=ln K_i-K_i+1+K_i x_i$. On $[0,c]$ the tail and exponential are both decreasing, so the integral of their product is at least the interval length times their two averages. As the tail average is $q$, independence and Section 2 give
$ sum_j [B_(K_j) + integral_(c_j)^infinity w_(j)(u)pr(X_j>u) dd u] <= sum_i rho_i I_i. $

#tag[Replacing items by intervals.]
Let $omega$ be $w$ with all $K_i=1$, $h(u)=omega(u)/u$ and
$ A_0(z)=sum_i rho_i tau_i (1-e^(-z/tau_i))/z, quad
 ell(z)=A_0(z)+integral_z^infinity h(u) dd u. $
For any function $A$ set $overline(A)(x,r)=r^(-1) integral_(x-r)^x A(z) dd z$. Use the rule's piecewise linear functions $Q=P+E$ and $H_k>=0$, extended by their endpoint values outside the nodes. Here $P,E$ are the supplied penalty and uplift arrays. For $T_k=2^(k-5)$, $0<=k<=5$, put $H(z,t)=H_(k)(z)$ on $[T_k,2T_k)$ and zero elsewhere. Since $T_(k+1)=2T_k$, the six bands are adjacent and cover $[1/32,2)$ without gaps or overlaps. The bar on $H$ averages only in $z$. Define
$ W_*(mu,t)=sup_D [f_*(integral_D (dd mu(z))/(z+t)) +integral_(D^c) h(z+t) dd mu(z)-integral_D H(z,t) dd mu(z)]. $
The supremum is over measurable active parts, allowing a distinct copy of each interval. The one-item cost is
$ d_Q &=  overline(A_0)(C,r)- B_K/r - overline(Q)(C,r) + integral_c^C [1-w(u)]_+ (dd u)/u \
 &+integral_C^infinity [u overline(h)(u,r)-w(u)-G(u-C) J(r/u)/(r/u) + u overline(H)(C,r,u-C)]_+ (dd u)/u. $

#tag[Lemma 10 (accounting).]
If $d_Q<=delta$ for every eligible item and $delta>=0$, then
$ R<= S+sum_i rho_i I_i + integral (Q-ell) dd mu + integral_0^infinity W_*(mu,t) dd t + delta. $ <account>

_Proof._ Add the Laplace slack to the central inequality. Between $c$ and $C$ apply $p(u)<=r/u$. Beyond $C$, apply the endpoint reduction successively at fixed $t$. At the upper endpoint the depth is
$ -ln(1-r/(C+t))=integral_(C-r)^C (dd z)/(z+t). $
Include the entire corresponding interval in $D$. Subtracting the active $H$ cost and accounting for $-ell$ leaves precisely the terms bounded by the last positive part in $d_Q$. In fact the contribution of one active interval to $W_*$, apart from $f_*$, is $-r overline(H)(C,r,t)$. Subtracting its passive baseline gives $-r(overline(h)(C+t,r)+overline(H)(C,r,t))$. The positive part in the cost covers the difference to the desired active charge $-w(C+t)r/(C+t)-G(t)J(r/(C+t))$. At the zero endpoint, the passive $h$ integral cancels the tail part of $ell$. The $A_0,Q,B_K$ terms cancel separately after multiplying each cost by $r$. Finally $sum_j r_j d_(Q,j)<=delta S<=delta$. $square$

== Passing to a finite set of measures
For a supporting line of $f_*$ with slope $theta in [0,1]$, the linear integrand in the supremum for $W_*$ is
$ max(theta/(z+t)-H(z,t), h(z+t)). $
Taking the supremum over supporting lines gives the original value, because active points can be selected separately for each line. This representation also permits splitting a point mass into copies. On a node interval, the first branch can be active only when $theta>=omega(z+t)$. There its curvature is at least $2 omega(z+t)/(z+t)^3$. The second branch has at least that curvature everywhere. More precisely, before $theta>=omega$ only the second branch is needed. Beyond it, subtract a common function of the stated curvature and take the maximum of convex functions. At an interior tie at the boundary $H$ must vanish and, being nonnegative and affine, vanish throughout the interval. There is no downward slope jump.

To charge the cost of moving $mu$ to $mu'$, integrate this common curvature in $t$ and subtract it from $ell''$. Per exponential component, writing $x=z/tau$, $U(x)=(1-e^(-x))/x$ and $E_1(x)=integral_x^infinity e^(-u)/u dd u$, the remaining curvature loss $D$ satisfies
$ z^2 D &= 2U(x)-e^(-x)-[(1-x)e^(-x)+x^2 E_1(x)], \
 z^3 D' &= (6+x)e^(-x)-6U(x)<=0. $
These follow by differentiation and integration by parts. Hence a chord over width $h$ costs at most $h^2 D("left")/8$ with an upper enclosure of $D$. One may also use $z^2 D<=2x$, from $2U(x)-e^(-x)<=1$ and $e^(-u/tau)>=1-u/tau$. Charge each node the larger adjacent cost. The affine part $Q$ is preserved between nodes.

Below the first node $z_1$, the decrease of the supporting-line integrand has rate at most $1/(z+t)^2$ before integration. Offset the derivative of $-ell$ using $-ell'=A_0/z$. The remaining rate is at most $(1-A_0(z))/z$, costing at most $z_1/tau$ per component. Above the last node $z_N$, $H=0$ and $ell(z)<=sum_i rho_i tau_i/z$. Thus $tau_i/z_N$ per component covers rightward outliers moved back and the added mass. This last step uses $Q>=0$ at the endpoint and the nonnegative passive alternative. These bounds apply to each supporting line even if its maximizing slope later changes.

Replace $S$ by one. With the movement charges included as linear costs, the objective is convex in $mu'$ as a supremum of affine functions integrated in $t$. Restrict it to probability vectors on the nodes whose two statistics lie in the chosen rectangle. Every feasible vector is a convex combination of vertices. Thus its value is at most the largest vertex value, even if the maximizing supporting line varies with $t$. A vertex has support at most three, since on four positive coordinates there is a nonzero perturbation preserving total mass and both statistics in each direction. With two coordinates one active statistic boundary is necessary, with three both are necessary. Enumerate singletons, intersections of segments with edges, and triangles containing a corner. Zero weights reduce to smaller supports.

At most eight subsets are compared for an individual vertex. On fixed bands $W_*$ is convex in $t$ because the depth is convex and $f_*$ is convex nondecreasing. Trapezoids therefore bound the integral above, with the two one-sided values taken separately at a band boundary. Before $epsilon$ use $f_*(x)<=x$ and $h(u)<=1/u$ to charge $ln(1+epsilon/z)$ per node. After $T$ use $1/(2T)$ from Lemma 9 plus the average of $sum_i rho_i E_1((z+T)/tau_i)$ for the passive branch.


== Finite check G-U
Let $V_i$ be the vertex upper bound with all movement costs and the constant $1+sum rho_j I_j$ in rule $i$. Let $D_i$ bound $d_Q$ for table rectangles, with $d_Q<=0$ separately on the analytic boundary regions. A sufficient pair of inequalities for each active rule is
$ V_i<=2.3394999, quad D_i<=10^(-7). $
Use the *same* rule in both checks. Equation (5) then yields $R<=V_i+max(0,D_i)<=2.3395$. Section 7 records the finite tests. The appendix gives the analytic bounds needed to certify the table between its sample points. Together with the heterogeneous example and the common reduction this proves the stated implication in Theorem 2.

= Computational evidence and scope <checks>
The mathematical reductions isolate four calculations. The supplement includes the distribution arrays, the inputs of the upper bounds, saved summaries, and source for arithmetic replay. The table states what each calculation must establish. The letters I and G distinguish identical and general marginals.

#tabled((0.6fr,1.85fr,1.8fr),
[*Check*],[*Required coverage*],[*Outward comparison*],table.hline(stroke:0.45pt+rule),
[I-L],[43 cases for the number of positive items, 1,179,647 low prices, one tail bound],[$R>=8.501389841975$ \ $M<=6.145547968379$],
[G-L],[Two marked prefixes, the total prefix and a concentration bound],[$R>=2.28241498305890736$ \ $M<=1.03413131843662507$],
[I-U],[101,536 rows and 2,741,448 group entries],[$max V<=1.57997$ \ 96,334 rows used for coverage],
[G-U],[57 active rules, 46,120,266 vertex terms, 2,973,861 item checks],[$max_i (V_i+max(0,D_i))$ \ $<=2.3395$])
#cap[*Table 4.* Bounds for the menus and their denominators are in the original currency units. The upper comparisons use $M=1$. Counts of records refer to coverage or arithmetic work, never to independent trials.]

== Identical-marginal verification
An input row specifies a range of integers, a range for the balanced cut, queries on the inverse tail, one of the three cut formulas, a Poisson kernel, price inequalities and group multipliers. Its real parameters are interpreted as the specified binary64 inputs, with explicit sentinel conventions for unbounded endpoints. The small-cut form uses the upper endpoint and zero lower-cut multiplier. If the cut range has no finite upper endpoint, the evaluator accepts only the first cut formula, which uses the lower endpoint. It then requires every multiplier to be zero, including the price multipliers. Neither sentinel is used as a finite integration limit in the argument.

The separate coverage proof splits into integer slabs, cut intervals and binary decisions on $v(tau)$. At each terminal the path inequalities, monotonicity and $v(t)<=1/t$ imply every required query in its assigned row. An entire cut interval ending at $h$ in an integer slab with finite upper count $b$ may instead be excluded when $b h<1$, because $m c>=1$. Products and reciprocal comparisons for the geometry use exact ratios of binary inputs. Both infinite rays and intervals approaching zero are checked. The stored cover has 395 integer slabs and 6,109 trees, and uses 96,334 distinct rows. Overlap between applicable rows causes no problem.

Arithmetic evaluation forms an upper table for each group, constructs the price supports, and maximizes (3) by the recurrence in Section 5. It takes the maximum across groups. In the first pass the grouped program left eight rows at or above the preliminary threshold $1.58$. A vectorized program evaluated them again on finer height and value grids. Both programs form the finite tables of these rows one integer at a time, by the same formulas. The second pass therefore changes the grids and the implementation, and each pass gives a valid upper bound by itself. No row left open is treated as a numerical success by default. The largest recorded final upper endpoint, at row 43079 and group index 14, is the binary fraction
$ 3557775296839025/2251799813685248 = 1.5799696203973145... < 1.57997. $
This supplies the common margin needed after taking the supremum. The programs differ in sharpness and give no lower endpoints, so the comparison does not identify the row with the largest underlying value. The driver flag at $1.58$ is a preliminary filter. Both the summary audit and the replay program impose $1.57997$ on the exact binary fractions. A trial value of $1.57998$ fails the final test.

#tabled((1.4fr,1.1fr,0.85fr,0.83fr,1.35fr),
[*Row range*],[*Evaluator*],[*All*],[*In cover*],[*Peak below*],table.hline(stroke:0.45pt+rule),
[$3<=a<=b<=100$],[G, F],[6,269],[5,981],[$1.57980352$],
[$101<=a<=b<2000$],[G, V, F],[83,274],[79,032],[$1.57996963$],
[$a<2000<=b$],[G],[10,599],[10,228],[$1.57986169$],
[$2000<=a$],[G],[1,394],[1,093],[$1.57976468$])
#cap[*Evaluation by row range.* Classify a row by both endpoints. G denotes the grouped program, V the vectorized finite block and F the finer calculation with one-integer finite tables, used for the eight reevaluated rows. The replay assigns G to 329 carried rows. Unbounded rows fall in the last two classes. Peak ceilings are rounded up.]

Local labels recur. We match the cover by row position and digest, checking all groups and ties. The final margin is about $3.796 dot 10^(-7)$. The fields ne and nb describe planned blocks. The actual block counts differ on 81,269 rows in batches B and C.

== General verification
The two statistics use 194 nodes and 22 scales. The 64 rule rectangles cover the unit square, and seven are excluded by the order of the two statistics. For the 57 active rules the vertex totals split into 194 singletons, 171,580 two-point terms and 45,948,492 three-point terms. The moments of a node satisfy $B=b A/(s+(b-s)A)$, a strictly concave function of $A=s/(s+z)$. For a triple, signed areas relative to the chosen corner give barycentric coordinates. Compare signs as integers after clearing denominators, and treat zero masses on the smaller supports. Count triples by intersections of the permitted sets of third nodes and compare those counts to direct enumeration.

The older vertex file agrees with the later logs on all 57 support counts, but its upper values differ in every rule. We use it only for counts. Only the later vertex bounds enter the joint comparisons. Read each printed floating-point endpoint back as binary64 and then take its exact rational value.

The 52,173 rectangles give 2,973,861 pairs with the active rules. The first pass covered 2,954,649 pairs and refinement covered another 19,211. For the last pair, rectangle 18706 and rule 21, Appendix A.5 gives a direct bound below $-0.01776$ over the whole rectangle. We use this bound in place of the historical subdivision. The largest recorded item bound for rule 21 is still at rectangle 32891. Over all rules the largest recorded item bound is below $9.740 dot 10^(-8)$. The joint test has its smallest margin, about $8.66 dot 10^(-9)$, at rule 50. This margin measures slack in the proof. These locations rank recorded upper endpoints. They do not identify the maximizer of the exact cost.

== Arithmetic assumptions and verification status
The lower computations use integer arithmetic with explicit remainder bounds. Both lower calculations and the twenty-good check were rerun during preparation of the manuscript. The upper calculations rely on previously generated directed enclosures. Their replay uses Linux x86-64 with the AVX-512 features of the x86-64-v4 level (F, BW, CD, DQ and VL), GNU C++, GMP and MPFR. The code brackets arithmetic at the operation level, checks the direction of signed contributions, and uses bounds on elementary function remainders. The code comment giving a bound of $1/4$ on the transformed log argument is too strong at the binary64 representation of $-0.4$. In the expansion of $ln(1+z)$ by $2 op("artanh")(z/(2+z))$, even a binary endpoint just beyond $abs(z)=0.4$ has $abs(z/(2+z))<0.251$ for $abs(z)<0.401$. Relative to the term of degree 29 the remaining sum including that term is at most $1+(29/31)0.251^2/(1-0.251^2)<16/15$.

After revision 40 the upper arithmetic was replayed once in full from the archived sources and inputs, with GNU C++ 13.3 and MPFR 4.2.1 in place of versions 14.2 and 4.2.2. All 101,536 rows reproduced the recorded upper endpoint and group index, and the cover check passed again. The 57 vertex bounds and their support counts were also reproduced. A new evaluation of the 2,973,861 item pairs left none above $10^(-7)$. The original run-time test compared 7,467 first-pass pairs with stored values. We subsequently compared all 2,741,448 group scores for identical marginals and found bitwise agreement. For general marginals, the two sets of 2,973,861 final item records gave the same SHA-256 digest after ordering by batch and pair and retaining both identifiers, the binary64 bound, the method and the refinement stage. This comparison covers the historical split in rule 21. Appendix A.5 gives the direct estimate used here. Section 15 of the reproducibility guide specifies the encoding.

The run departed from the archived scripts in two ways. A one-line type declaration stood in for the GMP header. The item calculation ran with its one diagnostic line removed, because the mpmath library was missing. The SciPy diagnostic #raw("check_table.py") ran in its original form. The other two diagnostics, #raw("controls.py") and #raw("check_peaks.py"), were executed later and separately, unmodified and with mpmath 1.3.0. Both passed. The first examined 404 sampled records and made 230 kernel comparisons. The second recomputed the recorded peak vertex of each of the 57 rules. These diagnostics are samples and no bound rests on them. The upper integrals were not evaluated again on that occasion.

Replaying the computations from the input data can expose discrepancies that a check of recorded maxima would miss. The two runs use the same programs and can share errors in formulas, code or arithmetic libraries. Neither procedure establishes by itself that the implemented integrands coincide with the analytic ones. That question belongs to the review of the proof, which is separate from the arithmetic and remains incomplete.

== Additional checks across revisions
The supplement records checks from several revisions. We retain all four target inequalities. The tests below address different parts of the proposed proofs.

#tag[Finite witnesses.]
An alternative program used 126-bit ball arithmetic. For I-L it evaluated the binomial terms directly and multiplied the truncated probability series, retaining the full low-price range. At index 543964 the bundle revenue exceeds the next largest grid revenue by more than $6.13 dot 10^(-11)$. The tail estimate excludes all prices at or above 18. For G-L the program multiplied one factor per group and squared the combined product twenty times. To carry a payment mark, use the product rule
$ (P,L) dot (Q,K)=(P Q,L Q+P K). $
Here the second component is the generating function weighted by the sum of the marks. This calculation uses the three disjoint tiers directly, bypassing the logarithmic expansion of Section 4.3. It confirms both lower comparisons in Table 4. A further integer check for G-L recovers the group powers $C=P^r$ from $P C' = r P' C$ with $r=n$ or $n-1$. Its directed estimate gives $R/M>2.20708428$.

#tag[Identical marginals.]
The set of terminal row identifiers in the cover agrees exactly with the stored membership flags. All group maxima match their historical traces. A scalar calculation with MPFR elementary functions retested 18 rows, including the row with the largest recorded endpoint and all eight reevaluated rows. One widened reciprocal changed the last grid point from 50 to the next binary64 number. The resulting extra knot increased the cut adjustment of row 861 by about $0.0001114$. Restoring directed division reproduced its recorded endpoint. Both calculations remained below the uniform bound.

#tag[General marginals.]
Re-evaluating the two tables of Appendix A.1 with separate code gave upper bounds no larger than the stored first-three-rank values at all 40,961 nodes and lower bounds no smaller than the stored delayed deductions at all 163,841 nodes. The latter test rounds an averaging length up to the next half mesh step and uses the right edge of each whole or partial cell. A second support count based on clipping segments and comparing secants agreed on all 57 rules. For each rule, ball arithmetic also evaluated the vertex with the largest recorded upper value directly over its active subsets, using the stored tables. The 57 calculated values were below the logged bounds. These evaluations do not compare every competing vertex.

A further check rebuilds both binary input formats from the rational rules. It tests the increasing scales, nonnegative normalized weights, boundary zeros of all six bands and node cost inequalities. The vertex input encloses the sum of the penalty and uplift, whereas the item input encloses each separately. We compare both with the same rational data, matching by rule identifier. A segment clipping test matches every one- and two-point support, including its masses. A secant test checks each expected three-point count by corner. The item-domain sweep checks $lambda>=1$ and strict separation from the upper probability endpoint on every rectangle.

For item costs, an alternative bound using linear interpolation on integration panels checked two complete rectangles, under the interpolation argument of Appendix A.3. These were rectangle 31267 in rule 50, which has the smallest recorded joint slack, and rectangle 49271 in rule 57, which has the largest recorded item bound. As in Section 7.2, these are ranks of upper endpoints. The supplement gives the inequalities and the tests. The replay in Section 7.3 evaluated every rule–rectangle pair with the original program. The alternative bound was applied only to these two rectangles.

#tag[Comparison of formulas and source.]
After revision 40, one review rederived Section 5 and compared the row programs with a separate double precision implementation on synthetic rows. A second recomputed the rule regions, correction constants, node costs and support counts in rational arithmetic. A third rederived the curvature, tail and remainder constants of the item program by hand. None of them evaluated a stored input row or an actual item rectangle. The reviewers had access to the manuscript and the code, so these were not blind reviews. They do not replace a review of the complete proof.

= Conclusion
The two sale formats exploit different features of the value distribution. A buyer may have a few extreme values or a highly predictable total, and a menu can charge differently in those states. The examples quantify a revenue gain from doing so. The upper arguments instead exploit which utility differences a truthful mechanism must leave to the buyer.

Three questions remain. Can the best uniform factors be identified exactly? Can a deterministic heterogeneous menu attain the larger lower bound here? And how large can the optimized expression $U_* / M$ become? The harmonic formula in Section 3 settles only the variant with separate revenue in the denominator. A sharp answer for $U_* / M$ would quantify how much of the difficulty is already present before any probabilistic estimate of the residual.

#tag[Research and writing disclosure.]
Jaewoo Lee chose the research goals and coordinated the project. ChatGPT and Claude developed the constructions and proofs, wrote and ran the numerical programs, and prepared and reviewed the text. ChatGPT prepared the integrated draft with access to prior arguments. Three GPT sessions examined selected questions before seeing the manuscript and code. A separate Claude session examined four questions, then reviewed the manuscript and code excerpts without running them. Three further GPT sessions reviewed the deletion argument and the two upper computations. One second-stage input disclosed a provisional assessment. These GPT sessions shared a model family. Revision 39 adopted the direct bound and compared the two archived vectors. Three new GPT sessions examined the analysis and both upper bounds in revision 40. One verified the comparison for all eight entries. Four Claude sessions then carried out the replay of Section 7.3 and the three source comparisons of Section 7.4. Two others executed the later diagnostics and applied the resulting corrections in revision 42. Full independent verification and human review remain open. This working paper has not been peer reviewed.


#counter(heading).update(0)
#set heading(numbering:"A.1")
= Enclosures for the independent case
This appendix gives the estimates used to extend finite checks to the continuous arguments in Section 6. We use the notation of that section. Decimal constants in analytical inequalities denote rationals.

== Computing the residual count
Write $Phi_3(x)=x-integral_0^x (d_1+d_2+d_3)(b) dd b$. On $[0,1]$ it is $1-(1+x)e^(-x)$. For $s>=1$ let $a(s)$ be the root in $(0,1]$ of $a e^(-a)=e^(-s)$ and set $F(s)=s-1-(1-a(s))^2/2$, extending $F$ by zero below one. The length $E_1(u,s)$ for $1<=s<=u$ is $u-a(s)$, by the threshold update. Here $E_1(u,s)$ is a prefix volume, whereas $E_1(x)$ with one argument denotes the exponential integral. With $p=e^(u-b)$, substitution in the density formula gives, for $b>=1$,
$ d_2(b)&=1-(1+a(b))e^(-a(b))+(b-a(b))e^(-b), \
 e^b d_3(b)&=integral_1^b [(u-1)min(1,(u-1)/p)+(F(u)-F(u-p))/p] dd u. $
Enclose roots by signs on both sides. The first integral splits at $u=1+d$, with $d=b-1$ for $b<=2$ and $d=a(b-1)$ otherwise. The second integrand averages $F'(u-v p)$ over $0<=v<=1$. Above one, $F'=1-a$ is increasing and concave. For fixed $v$ the argument $u-v p$ is increasing and concave with slope at most one. Thus a trapezoidal lower estimate can overstate the integral only in the cell crossing one. Because $1-a(s)<=sqrt(2(s-1))$, for mesh $h=2^(-13)$ the excess is at most $h sqrt(2h)/2=2^(-20)$. Subtract it once after averaging. Increasing $p$ lowers the average. For the subtracted $F(u-p)$ use upper chords of the convex function $F$.

For $b>=1$, $Phi''_3=e^(-b)(D_1+D_2-A_1)$. The three factors are nonnegative nondecreasing and bounded by $b,b^2/2,b$ respectively. For nondecreasing $G>=0$, the variation of $e^(-b)G$ on this range is at most $2 integral_1^infinity e^(-b)G(b) dd b$, by the product rule and integration by parts. The resulting variation bound of six gives a cumulative upper correction $6 H^2/8$ in trapezoidal integration of $Phi'_3$ with $H=2^(-11)$. The cell bound follows from the kernel $(b-l)(r-b)/2$ vanishing at both endpoints.

For the delayed part put $P(x,y)=sum_(r>=2) E_(r)(x,y)$. The diagonal is the integral of $(E_1+P)(u,u-e^(u-y))$ through $y$. Beyond that diagonal add the integral of $(E_1+P)(u,y-1)$ from $y$ to $x$. Nondecreasing integrands allow lower left sums. In the expression
$ e^b sum_(n>=4) d_(n)(b) = integral_0^b integral_0^1 P(u,u-v e^(u-b)) dd v dd u $
round the length $e^(u-b)$ upwards to a whole number of mesh cells and average lower right-endpoint values in the subtracted depth. This can only reduce the average. Before rounding, the average is nondecreasing in both $u$ and $b$. Take left sums and integrate the factor $e^(-b)$ separately. Shift by one, multiply by $e^(-1)$ and subtract this lower estimate from the upper estimate for $Phi_3$. Interpolate $f_*$ by upper chords through depth 20 and continue with slope one. Below $1/32$ integrate $x(1-x+x^2/2)$ as an upper bound for $f'_*$.

== Boundary cases for item cost
For $q<=0.0021$ use $C=c$ and, component by component, $x=c/tau$, $a=min(x/2,1)$ and $K=1+a q$. In the tail the ratio of the averaged exponential kernel $overline(h)(u,r)$ to $h(u)$ for this component is the mean of $e^(w/tau) u/(u-w)$ on $0<=w<=r$. It is at least $1+r/(2tau)>=K$. Drop the correction $G$ and pay the $H$ bands separately. Relative to the $K=1$ cost $overline(ell)(c,r)-ell(c)$ the savings per component are at least
$ (K-1)ell_(i)(c) - (K-1-ln K)/(q x) >= q [a ell_(i)(c)-a^2/(2x)], $
where $ell_i$ uses just this exponential. This follows by integrating the change of the kernel and adding the tangent intercept.

Jensen applied to a unit exponential gives $E_1(x)>=e^(-x)/(1+x)$. For $x<=2$ the bracket is therefore at least $(1-e^(-x)/(1+x))/2-x/8$. This concave expression is bounded below by its chords on $[0,1]$ and $[1,2]$. For $x>=2$ use $(1/2-e^(-x)/(1+x))/x$. Together they give $0.224 min(x,1,2/x)$. Since $-ell'=A_0/z$, averaging the difference over a width $r$ costs at most $q/(2(1-q)^2)min(1,tau/c)$ per component. On a node interval $[l,h]$ containing $c$ this yields the conservative uniform charge
$ 0.00106 min(1,tau/l) -0.0021 dot 0.224 min(l/tau,1,1.9958 tau/h). $
Initially both terms carry the factor $q/0.0021$. The displayed difference is nonnegative, so the factor can be dropped. Each point gives an upper bound on the same averaged cost. On $[c-r,c]$, average the upper bounds given by the corresponding node intervals. Indeed, each $z$ in this interval satisfies $z<=c<=z/0.9979$. The upper price-cost term can use $tau/z$, and $2tau/c>=1.9958tau/z$ in the savings term. Therefore the bound applies also when the interval crosses a node.

Charge each node the larger adjacent estimate per component, then mix and add $sum_k T_k H_k$. The supplied $Q$ dominates these charges on every node, hence by interpolation on each interval. At the first node $H_k=0$ and $Q>=0.0011$. Beyond the last node omit the savings. For $q>0.0021$ and $c<=2.1 dot 10^(-9)$ take $C=3.5 dot 10^(-6)$ and $K_i=1$. Here $H=0$, and $1-e^(-y)<=y$ and the averaged kernel estimate give the cost before subtracting $Q$ at most $C/0.0057+r/(2(C-r))<0.0011$. In the remaining region $c q<=1$. Sorting the rectangle endpoints yields 468 open strips in $q$. In each, check connected coverage from $2.1 dot 10^(-9)$ through the reciprocal of its left endpoint. Closed rectangles cover the boundaries.


== Interpolation over an item rectangle
On $[c_0,c_1] times [q_0,q_1]$ keep $lambda$ and the chosen $K$ fixed. Write $Delta c=c_1-c_0$ and $Delta q=q_1-q_0$. Bound $q d_Q$ first by chords in $q$ and then in $c$, and divide by $q$. This changes the $q$ weights by factors $q'/q$ at the respective endpoints $q'$. The new weights still sum to one. A lower second derivative bound $-D$ gives chord cost $D Delta^2/8$. One may use $P$ in place of $Q$ if a separately certified lower bound on the average of $E$ is subtracted. For the latter, partition the averaging variable and minimize over the entire argument range of each cell, including its internal nodes.

#tag[Penalty term.]
For $Z=integral_(lambda-q)^lambda P(c x) dd x$,
$ (-Z)_(q q)=c P'((lambda-q)c), quad
 c Z_(c c)=lambda^2 P'(lambda c)-(lambda-q)^2 P'((lambda-q)c)-2Z_c. $
Use respective bounds $a,b$ on the magnitude of a downward slope at the left endpoint and an upward slope at the right endpoint, and $m$ on all downward slope magnitudes in the range. The resulting cost is at most
$ ((Delta q)^2 c_1 a + (Delta c)^2 [lambda^2 b+(lambda-q_0)^2 a+2q_1 lambda m]/c_0)/(8 q_0). $
The endpoint derivative identities hold piecewise. The integrated penalty has continuous first derivatives at the moving internal nodes. The same calculation works for $Q$ directly using its own slopes.

#tag[Exponential terms.]
Change variables to $u=c w$. The average of $A_0$ and positive exponential terms are convex in $c$ by the integral representation of $(1-e^(-x))/x$. The cost from the negative exponential after integration, combined with the second derivative of $-B_K/c$, is bounded for each scale by
$ ((Delta c)/c_0)^2 1/8 min(K[2U(y)-e^(-y)],2(1+ln K)/y), quad y=c_0/tau. $
Indeed the second derivative loss integrated over $w>=1$ is bounded by $q K integral_1^infinity w e^(-c w/tau) (dd w)/tau^2$. Differentiating the intercept cancels the matching lower endpoint term. Dropping its nonnegative curvature gives the first estimate. Retaining the $K-1-ln K$ term and using $q<=1$ gives the second. In $q$, the integral over the interval $[lambda-q,lambda]$ of a decreasing kernel has nonnegative second derivative.

#tag[Highest-point correction.]
Because $A<=4$, the positive part of the second derivative of the smooth branch of $G$ is at most $1.5/t^2$. Substitute $z=v/t$ and maximize $A e^(-z) z^2(z-3)$ at $3+sqrt(3)$. This one-sided bound suffices for the chord estimate below. The negative part can be larger in magnitude, so Appendix A.4 uses two-sided enclosures for the interpolation error. The cap introduces a downward kink. At fixed $w>=lambda$ the possible switch arguments are $t=c(w-lambda)$ for $c_0<=c<=c_1$. If $c_1(w-lambda)<=T$, retain the cap 1.43 throughout. Otherwise replace it throughout by $eta$, taking the minimum with the smooth branch in both cases. This is a common lower bound for the correction at that $w$, and the reduced cap introduces only a downward slope jump. In the integration variable $t'=c'(w-lambda)$ of a corner $c'$, the first test becomes $t'<=c'T/c_1$. The term subtracted in $q d_Q$ is $w G J(q/w)$ under $(dd w)/w$. Integrating the bounds $J''<=1.26p+1.65p^2$ and $J<=0.21p^3+0.1375p^4$ gives the cost
$ (1.43(0.63+0.55q_1/lambda)(Delta q)^2 q_1/q_0+
 1.5(0.105+(0.1375/3)q_1/lambda)((Delta c)/c_0)^2 q_1^2)/(8lambda^2). $

#tag[Band terms.]
For a fixed band index the contribution inside the positive part after multiplication by $q$ is $w integral_((lambda-q)c)^(lambda c) H_(k)(z) dd z$. Let $a_k$ bound the upward slope at the left and $b_k$ the downward magnitude at the right. Differentiating the moving endpoints twice gives the additional cost per band
$ (2T_k/c_0-T_k/c_1) ((Delta q)^2 c_1^2 a_k +(Delta c)^2 [lambda^2 b_k+(lambda-q_0)^2 a_k])/(8q_0). $
The support of a possible band in $w-lambda$ is contained in $[T_k/c_1,2T_k/c_0]$. This gives the prefactor. For each fixed $w$ keep the band of the actual item while applying the chord inequalities to all four corners. Taking a positive part preserves the chord inequality because it is convex and nondecreasing.

A subtlety arises because the actual $c$ determines the band, even when a corner uses $c'$. One safe bound uses the largest possible band value, including zero when appropriate. Alternatively use $[F+u h]_+=max(F,-u h)+u h$. Pay $B'=sum_k T_k overline(H_k)(lambda c',c'q')$ first. The actual integrated last term is $(c'/c) B'$. After averaging the two $c$ endpoints, the excess is bounded by
$ ((c_1-c)(c-c_0)(B_1-B_0))/(c(c_1-c_0)) <= ((Delta c)^2 lambda sum_k T_k s_k)/(4c_0), $
where $s_k$ bounds the upward slope over the entire range. Inside $max(F,-u h)$ use the least lower value among the bands that the actual $t$ can meet. Include zero only when $t$ can lie below $1/32$ or reach 2. The bands are adjacent, so no other case requires zero. For each approach maximize over the four corners and add all its appropriate costs *before* taking the smaller bound. Choosing the better formula separately at each corner would lose the common correction.

== Certified integration at a corner
For one scale set $y=u/tau$, $p=r/u$, $h(u)=e^(-y)/u$ and $W_(n)(y)=e^(-y)sum_(j=0)^n y^j/j!$. Then $(-1)^n h^((n))(u)=(n! W_(n)(y))/u^(n+1)$. With respect to $dd u$, the base price integrand on $[c,C]$ is $1/u-h(u)$, and beyond $C$ it is $overline(h)(u,r)-h(u)$. Subtract $(K-1)h(u)$ in both cases and mix with the rule weights. On the tail also subtract $G J(p)/r$ and account for $H$. The base terms have nonnegative fourth derivatives, bounded by
$ 24 min(1,y^5/120)/u^5 quad "and" quad
 (60r W_(5)((u-r)/tau))/(u-r)^6, $
respectively. The first bound uses $1-W_4(y)<=y^5/120$. The second averages the fifth derivative bound over shifts of mean $r/2$. The negative exponential fourth derivatives have the opposite sign, so the larger of the two magnitude sums suffices.

For a panel of width $d$, interpolate at four equally spaced points. The nodal polynomial in coordinates $z in [0,3]$ satisfies $abs(z(z-1)(z-2)(z-3))<=1$. The uniform error is at most $d^4 max abs(f^((4)))/1944$. Convert the cubic to Bernstein coefficients and add the outward error. Nonnegative basis functions of integral $d/4$ permit coefficientwise maxima of upper polynomials or minima of lower polynomials. A negative coefficient must use a lower width when the integral is bounded above. When the correction is subtracted, an alternative upper polynomial can omit it altogether. Compare the two integrated upper bounds over a panel. Clipping individual negative coefficients in a lower polynomial to zero could violate the bound.

For $G$, the smooth uncapped branch has derivative of order $n$ equal to $A e^(-z)z^2 (P_(n)(z))/t^n$, $z=v/t$, with the successive polynomials
$ 1, quad z-3, quad z^2-8z+12, quad z^3-15z^2+60z-60. $
Enclose $e^(-z)z^2 P_(n)(z)$ and its product with $z^n$ on $[0,40]$ by intervals of width $1/64$. Beyond 40 replace the coefficients of $P_n$ by their absolute values. Only powers $z^k$ with $k<=9$ occur, so every term $z^k e^(-z)$ decreases there and the value at 40 is an upper bound. For $z>=40$ the program encloses the smooth branch itself by $[0,7.1 dot 10^(-16)]$. This is valid because $(1+z)e^(-z)$ decreases and $A<=4$, which give $A(1+z)e^(-z)<=164e^(-40)<7.1 dot 10^(-16)$. Use the large-$p$ branch of $J$ across an uncertain switch only as a lower bound. It is a tangent in $p^2$ to the unsaturated formula. Check positivity where used or omit that saving. Likewise restrict the cap 1.43 to panels guaranteed to be before the switch and use the lower cap elsewhere. Beyond all bands and $u-C>=42 max_i tau_i$, the residual integral is at most $E_1(42)<10^(-18)$, since averaging shifted kernels moves the lower limit by at most $r<=C$.


#pagebreak(weak:true)

== A direct bound for the final item rectangle

#tag[Choice of tangent.]
Consider rectangle 18706 and rule 21, using zero-based indices. The stored multiplier is $lambda=1$, so $r=c q, C=c$. Choose $K_i=1$ at all 22 scales throughout the rectangle. Section 6.6 allows this choice after the rule is selected. It leaves the selection statistics unchanged. Thus $w=omega$, $B_1/r=A_0(c)$ and the integral over $[c,C]$ vanishes.

#tag[The positive part.]
For $u>=c$ we have $0<p=r/u<=q<=q_+<0.0041$. The small-probability branch of the correction gives $G(u-c)J(p)>=0$. Omitting the subtracted correction gives an upper bound. After division by $u$ the remaining expression is already nonnegative because $h$ is decreasing and $H>=0$. Write $X^"av"=overline(X)$ for the backward average in Section 6.6. The upper integrand is

$ overline(h)(u,r)-h(u)+overline(H)(c,r,u-c) >= 0. $

For $0<=s<=r$ a change of variable and exponential decay give

$ integral_c^infinity (h(u-s)-h(u)) dd u = integral_(c-s)^c h(v) dd v. $

Average in $s$ uniformly from zero to $r$. Each band has length $T_k$. Set $W(z)=Q(z)-sum_(k=0)^5 T_k H_(k)(z)$. Combining the averaged integral with the two nonintegral terms gives

$ d_(Q)(1)<=overline(ell)(c,r)-ell(c)-overline(W)(c,r). $

Since $(z A_0(z))'=omega(z)$ and $0<=A_0<=1$, we have $-ell'(z)=(A_0(z))/z<=1/(c-r)$ on $[c-r,c]$. The upper bound on the mixture average follows from $1-e^(-x)<=x$. Averaging displacements gives $r/2$, so

$ d_(Q)(1) <= q/(2(1-q)) - min_(c-r<=z<=c) W(z). $

#tag[Exact inputs.]
Reading the binary endpoints as rationals gives

$ (c_-,c_+)=((7131166370947743,7347439755768779))/2^56, $

$ q_+=2q_- = 1152921504606847/2^58. $

In particular $q_+$ is slightly larger than 0.004. The ordered nodes satisfy $z_(68)<=c_-(1-q_+)<=c-r<=c<=c_+<=z_(69)$. Read $H_(k)(z_i)$ at offset $194k+i$ in the band array. The endpoint values are

$ (W(z_(68)),W(z_(69)))=((23233341450543,22264275163195))/2^50. $

Since $W$ is affine between those nodes and the probability term is increasing, we obtain

$ d_(Q)(1)<= U := q_+/(2(1-q_+)) - 22264275163195/2^50 < -0.01776. $

#tag[A check on the historical subdivision.]
For a vector with $K_i>=1$ the new weight satisfies $w>=omega$. Only the intercept can increase the cost. Discard the nonpositive term $-(K_i-1)q(1-e^(-c/tau_i))$ from the scaled intercept difference and use $x-ln(1+x)<=x^2/2$ for $x=K_i-1>=0$. Then

$ d_(Q)(K)<=U+(B_1-B_K)/r <= U+(sum_i rho_i tau_i (K_i-1)^2)/(2 c_- q_-). $

For the two archived vectors the added bounds are each below 0.00055. Both costs are therefore below $-0.0172$ throughout the parent. All four recorded upper endpoints for each vector exceed $-0.0172$. This confirms all eight comparisons. The proof uses only the bound with all entries equal to one.

#pagebreak(weak:true)

== Why the deletion bound retains the item mark

#tag[Reference law.]
Fix the cutoff and the fallback draws of Section 6.1. For an item point $z=(j,u)$ let $s=a(z)$ denote its merged coordinate. The tie rule fills each height atom in order. Disintegrate item length by rank as $nu(dd z)=dd s K_(s)(dd z)$ using Section 6.1. The conditional law may depend on the rank. In particular, a rank need not determine the local depth. For the reference Poisson law $P$ the ordered component with $n$ points has measure

$ e^(-L) ii_(0<s_1<dots.c<s_n<L) product_(i=1)^n dd s_i K_(s_i)(dd z_i). $

Ordering cancels the factorial. Thus inserting one point in a specified gap contributes its intensity with its mark. Let $M$ count pairs of a deleted point $z$ and the configuration $eta$ immediately after deletion. We need the following inequality against every nonnegative test function of both arguments, conditional on the fallback draws.

$ E M(dd z,dd eta)<=e^u nu(dd z) P(dd eta). $

#tag[A scan.]
Fix a retained prefix ending at $v$ with entering density $w$ relative to the reference configuration law. Solve $W'=min(W,1), W(v)=w$. Preassign deletion probability $q=min(W,1)/W$, with probability zero when $W=0$. For a candidate at $s$, insert all earlier candidates already deleted in this scan. Integrating their ordered locations and marks yields the incoming density

$ w sum_(k>=0) (integral_v^s q(t) dd t)^k / (k!) = w exp(integral_v^s q(t) dd t)= W(s). $

Only the earlier deleted marks have been integrated out. The current mark and the entire suffix are retained. Hence deletion has density $min(W,1)$ against insertion intensity times the remaining configuration law, and retention has density $(W-1)_+$. When there is no candidate left the same expansion at $s=L$ gives the terminal density.

#tag[Short configurations.]
After the initial deletion the admissible insertion length is the first remaining coordinate. The next scan therefore starts with that mass. Retention feeds the following scan as in Section 6.2. For a nonempty prefix with fewer than three points, continue the reference process past the boundary. Linear growth of each flow and integration by parts give

$ integral_0^infinity e^(-t) (W-W')(L+t) dd t = W(L). $

Averaging over the next exponential gap recovers the terminal mass for two points. For one point, integrate the third point first and then the second. The empty configuration contributes no residual points.

#tag[Two exclusive actions.]
Spend $A=min(D_L,1,e^u-1)$ on a final top deletion and $R_4$ on entering rank four, as defined in Section 6.2. If $R_4>0$, linear growth over the last unit gives $D_L=R_4+1$. Hence $A+R_4<=D_L$ in all cases. For a fixed pair the number of earlier points still present determines the ordinary rank uniquely. All ordinary deletions together cost at most one in density. The final top action adds at most $e^u-1$, proving the measure inequality. Only now, under the reference law, do we use the void probability $e^(-m_(j)(t))$ for a crossing at $t>=epsilon$. A remaining tie above the level precludes that crossing.

#tag[The shift in the count.]
From rank four on, translate the candidate and every retained coordinate after the second coordinate $b$ one unit to the left. The delayed entering density is exactly the undelayed one for the translated prefix. Later gaps are unchanged. The Jacobian is one and these scans integrate out the marks. After integrating the suffix, the ratio of the ordered prefix factors is $e^(-s)/e^(-(s-1))=e^(-1)$ for $s>1$. This gives the delayed intensity from the undelayed intensity at $s-1$. The extra top deletion is never translated.

#pagebreak(weak:true)
#set par(leading:0.48em,spacing:0.53em)
#set text(size:10.3pt)
= Guide to the computational supplement
The computational record is a separate file, selling-computation.zip, which unpacks to the directory L-Selling-R39/. Run python3 -B verify.py in that directory. Table 5 uses paths relative to its subdirectory archive/L-Selling-R37/L-Selling-R36/computation/. The surrounding archive preserves the earlier sources, logs and replay instructions. The checks of revision 39 are in the top-level checks/ directory. The archive keeps the historical sources and records, and the copy of the paper inside it predates this revision. The later runs of Section 7.3 are documented outside the archive, in REPRODUCIBILITY.md and evidence/. The script verify_evidence.py, also outside the archive, takes the path of the archive as its argument. It only compares stored numbers.

#tabled((0.8fr,1.3fr,2.1fr),
[*Argument*],[*Location*],[*What to inspect*],table.hline(stroke:0.45pt+rule),
[Proposition 5],[#raw("barrier.py")],[Coefficient recurrence and exact price sweep],
[I-L],[#raw("lower/")],[Integer caps, binomial masses, polynomial products and bundle-price check],
[G-L],[#raw("lower/t1280/")],[One distribution in a nested archive, marked sums and error propagation],
[Lemma 6],[#raw("sign/")],[The three-item test for changing the threshold],
[I-U],[#raw("inputs/iid-upper/") \ #raw("govern/") and #raw("iid/")],[Row inputs, coverage trees, group arithmetic and final bounds],
[G-U],[#raw("inputs/general-upper/") \ #raw("vertex/") and #raw("products/")],[Rule data, support enumeration, integration and rectangle costs],
[Joint limits],[#raw("audit.py") and #raw("budget.csv")],[Exact comparisons of recorded endpoints under matching rule identifiers])
#cap[*Table 5.* Replaying the arithmetic starts from the input arrays. Auditing a summary uses the recorded outputs. The latter does not regenerate the enclosures.]

#heading(level:2,numbering:none)[Verification in revision 39]
The checker compares every recorded group score with the row maximum and all 513 scores available from 19 historical replay rows with their corresponding entries. It also checks transition counts and grid reuse, reconstructs the vertex inputs and traces each item pair through refinement. The direct certificate in Appendix A.5 is evaluated with rational arithmetic. These checks use stored outputs for the remaining upper computations. A successful run does not certify all numerical integrals.

The file archive/L-Selling-R37/R37/Rank-deletion-EN.md gives a longer derivation of Appendix A.6. The source and records for the original arithmetic remain available for separate replay.

#heading(numbering:none)[References]
#let refitem(key,body)=block(above:4pt,below:4pt,breakable:false)[#set text(9.9pt)
 #grid(columns:(44pt,1fr),text(weight:"bold",fill:teal)[#key],body)]
#refitem[BILW][M. Babaioff, N. Immorlica, B. Lucier and S. M. Weinberg. _A Simple and Approximately Optimal Mechanism for an Additive Buyer._ #link("https://arxiv.org/abs/1405.6146")[arXiv:1405.6146], version 3, 2020.]
#refitem[CDW][Y. Cai, N. R. Devanur and S. M. Weinberg. _A Duality-Based Unified Approach to Bayesian Mechanism Design._ #link("https://arxiv.org/abs/1812.01577")[arXiv:1812.01577].]
#refitem[CGJ+][Y. Cai, V. Gupta, Y. Jiang, C. Liaw, A. Mehta, G. Velegkas and D. Wang. _Improved Revenue Guarantees for Selling Separately and Bundling._ #link("https://arxiv.org/abs/2609.28873v1")[arXiv:2609.28873], 2026.]
#refitem[GH][Y. Giannakopoulos and J. Hahn. _On the Power of Determinism in Multi-Item Auctions._ #link("https://arxiv.org/abs/2609.35711v3")[arXiv:2609.35711], version 3, 2026.]
#refitem[H][Y. Huang. _A Bulow–Klemperer Theorem for Bundling and Improved Approximation Bounds for Simple Auctions._ #link("https://arxiv.org/abs/2610.24973v2")[arXiv:2610.24973], version 2, 2026.]
#refitem[HN][S. Hart and N. Nisan. _Approximate Revenue Maximization with Multiple Items._ #link("https://arxiv.org/abs/1204.1846")[arXiv:1204.1846], version 3, 2017.]
#refitem[LP][G. Last and M. Penrose. _Lectures on the Poisson Process._ Cambridge University Press. #link("https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf")[Author manuscript], 2017. Theorems 4.1 and 5.6.]
#refitem[MS][W. Ma and D. Simchi-Levi. _Reaping the Benefits of Bundling under High Production Costs._ Proceedings of AISTATS, #link("https://proceedings.mlr.press/v130/ma21b.html")[PMLR 130], 1342–1350, 2021.]

