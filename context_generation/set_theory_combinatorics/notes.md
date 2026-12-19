# Notes (keywords from the user's sample topics)

subsets of {1..n}; intersection/union/empty/inequality of sets; counting triples/pairs/unordered pairs; powerset;
Finset.range/Icc; card (#); filter; sums over elements; divisibility by 3; "k-good" predicates;
objects on a circle (equal spacing, adjacency, diametrically opposite) -> ZMod n / Fin n / cycleGraph;
choose k objects; digits of natural numbers (Nat.digits), odd/even digits, n-digit numbers;
n x n array, rows/columns increasing (Fin n -> Fin n -> N, StrictMono), a_jj, max over arrangements, bound on a sum;
pick a sub-collection from a set of squares; congruence mod 12 (Nat.ModEq, Int.ModEq, ZMod);
function T : N -> N defined piecewise, iterates T^k, exists k with T^k n = 1, count of {n | T^k n = 1}, recurrence c_{k+2} = c_{k+1}+c_k;
process on a circle of girls with apples (state vector, move relation, process terminates = well-founded / no infinite chain);
digit sets S subset of {0..9}, every n = p + q with digits in S, smallest |S| (IsLeast);
polygon vertices with coins, moves, max and min of collected coins (IsGreatest/IsLeast over reachable end states, ReflTransGen);
patterns: "number of X is f(n)" -> card = ; "find the number" -> answer constant; "max/min" -> IsGreatest/IsLeast/sSup/sInf;
"prove that process stops" -> WellFounded / no infinite sequence; "exists k" ; "for k >= 1".

# Verified in Mathlib tree
Finset.card notation `#` is scoped in Finset (Data/Finset/Card.lean). Nat.ModEq/Int.ModEq notations global.
f^[n] = Nat.iterate global notation. Nat.factorial `n !` scoped in Nat. Cardinal `#`, ℵ₀, 𝔠 scoped in Cardinal.
cycleGraph over Fin n, pathGraph, turanGraph, Sym2 s(a,b), Finset.sym2, powersetCard, card_powersetCard,
derangements, numDerangements, Nat.Partition, Composition, catalan, DyckWord, Hall, Pigeonhole, EGZ, HalesJewett, Shadow, LYM, Intersecting.
