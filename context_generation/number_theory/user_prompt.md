Problem Description: I want to understand what all library modules are available to me for autoformalizing **Number Theory** olympiad like problem statements into lean 4. I only care about autoformalizing the theorem part, so things like tactics and everything related to solving the problem are unnecessary. Only things relevant to the theorem statement are useful. I am interested in:
- All the necessary and relevant imports, their correct paths
- How to open the correct namespace or scope to use particular symbols or literals in lean
- Examples of using them
- Other things to note
I’ll attach some examples of the type of questions I am trying to write as a lean theorem.
Examples: Samples of the kind of questions whose autoformalization I’ll be doing:
- If x, y are integers, and 17 divides both the expressions x² - 2xy + y² - 5x + 7y and x² - 3xy + 2y² + x - y, then prove that 17 divides xy - 12x + 15y.
- Determine all triples (a, b, c) of positive integers such that a ≤ b ≤ c and a + b + c + ab + bc + ca = abc + 1.
- Prove that there are infinitely many positive integers \( n \) such that \( n(n+1) \) can be expressed as a sum of two positive squares in at least two different ways. (Here \( a^2 + b^2 \) and \( b^2 + a^2 \) are considered as the same representation.)
- Let a, b, c be three natural numbers such that a < b < c and gcd(c − a, c − b) = 1. Suppose there exists an integer d such that a + d, b + d, c + d form the sides of a right-angled triangle. Prove that there exist integers l, m such that c + d = l² + m².
- Three nonzero real numbers a, b, c are said to be in harmonic progression if 1/a = 1/b + 1/c. Find all three-term harmonic progressions a, b, c of strictly increasing positive integers in which a = 20 and b divides c.
- For each integer n ≥ 1, define aₙ = [n/√n], where [x] denotes the largest integer not exceeding x, for any real number x. Find the number of all n in the set {1, 2, 3, ..., 2010} for which aₙ > aₙ₊₁.
- A natural number \( n \) is chosen strictly between two consecutive perfect squares. The smaller of these two squares is obtained by subtracting \( k \) from \( n \) and the larger one is obtained by adding \( l \) to \( n \). Prove that \( n - kl \) is a perfect square.
- Let a, b, c be positive integers such that a divides b², b divides c² and c divides a². Prove that abc divides (a + b + c)⁷.
- Find all 4-tuples (a, b, c, d) of natural numbers with a ≤ b ≤ c and a! + b! + c! = 3^d.
- Find all triples \( (p, q, r) \) of primes such that \( pq = r + 1 \) and \( 2(p^2 + q^2) = r^2 + 1 \).
- Suppose \(n\) is odd and each square of an \(n \times n\) grid is arbitrarily filled with either \(1\) or \(-1\). Let \(r_j\) and \(c_k\) denote the product of all numbers in \(j\)-th row and \(k\)-th column respectively, \(1 \leq j, k \leq n\). Prove that \[ \sum_{j=1}^{n} r_j + \sum_{k=1}^{n} c_k \neq 0. \]
- Show that there are infinitely many triples (x, y, z) of integers such that x^3 + y^4 = z^31.
- How many integers \( m \) satisfy both the following properties: (i) \( 1 \leq m \leq 5000 \); (ii) \(\lfloor \sqrt{m} \rfloor = \lfloor \sqrt{m + 125} \rfloor\)?
- For any natural number \( n \), expressed in base 10, let \( S(n) \) denote the sum of all digits of \( n \). Find all natural numbers \( n \) such that \( n^3 = 8S(n)^3 + 6nS(n) + 1 \).
- Let \( n \) be a natural number such that \( n = a^2 + b^2 + c^2 \), for some natural numbers \( a, b, c \). Prove that \[ 9n = (p_1a + q_1b + r_1c)^2 + (p_2a + q_2b + r_2c)^2 + (p_3a + q_3b + r_3c)^2, \] where \( p_j's, q_j's, r_j's \) are all nonzero integers. Further, if 3 does not divide at least one of \( a, b, c \), prove that \( 9n \) can be expressed in the form \( x^2 + y^2 + z^2 \), where \( x, y, z \) are natural numbers none of which is divisible by 3.
- Call a natural number n faithful, if there exist natural numbers a < b < c such that a divides b, b divides c and n = a + b + c. (i) Show that all but a finite number of natural numbers are faithful. (ii) Find the sum of all natural numbers which are not faithful.
- Let N denote the set of all natural numbers and let f : N → N be a function such that (a) f(mn) = f(m)f(n) for all m,n in N; (b) m + n divides f(m) + f(n) for all m,n in N. Prove that there exists an odd natural number k such that f(n) = n^k for all n in N.
- Let \( m, n \) be distinct positive integers. Prove that \[ \gcd(m, n) + \gcd(m + 1, n + 1) + \gcd(m + 2, n + 2) \leq 2|m - n| + 1. \] Further, determine when equality holds.
- Suppose r ≥ 2 is an integer, and let m₁, n₁, m₂, n₂, …, mᵣ, nᵣ be 2r integers such that |mᵢnⱼ − mⱼnᵢ| = 1 for any two integers i and j satisfying 1 ≤ i < j ≤ r. Determine the maximum possible value of r.
Please explore the repository and create comprehensive documentation following the 4-section format. Start by exploring the current directory structure to understand what you’re working with.
Your working directory is /Users/steventan/autoformalization/improving_autoformalization/context_generation/number_theory. Please refrain from doing anything outside of this directory, or deleting any of its content. You may create your notes file here if you want to.
