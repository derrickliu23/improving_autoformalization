Problem Description: I want to understand what all library modules are available to me for autoformalizing **Algebra** olympiad like problem statements into lean 4. I only care about autoformalizing the theorem part, so things like tactics and everything related to solving the problem are unnecessary. Only things relevant to the theorem statement are useful. I am interested in:
- All the necessary and relevant imports, their correct paths
- How to open the correct namespace or scope to use particular symbols or literals in lean
- Examples of using them
- Other things to note
I’ll attach some examples of the type of questions I am trying to write as a lean theorem.
Examples: Samples of the kind of questions whose autoformalization I’ll be doing:
- For any natural number n > 1, prove the inequality: 1/2 < 1/(n^2 + 1) + 2/(n^2 + 2) + 3/(n^2 + 3) + ... + n/(n^2 + n) < 1/2 + 1/(2n).
- Let x and y be positive real numbers such that y³ + y ≤ x - x³. Prove that (a) y < x < 1; and (b) x² + y² < 1.
- If \( a, b, c \) are three positive real numbers, prove that \(\frac{a^2 + 1}{b+c} + \frac{b^2 + 1}{c+a} + \frac{c^2 + 1}{a+b} \geq 3\).
- Show that \( 3^{2008} + 4^{2009} \) can be written as product of two positive integers each of which is larger than \( 2009^{182} \).
- Let P₁(x) = ax² - bx - c, P₂(x) = bx² - cx - a, P₃(x) = cx² - ax - b be three quadratic polynomials where a, b, c are non-zero real numbers. Suppose there exists a real number α such that P₁(α) = P₂(α) = P₃(α). Prove that a = b = c.
- Let f(x) = x³ + ax² + bx + c and g(x) = x³ + bx² + cx + a, where a, b, c are integers with c ≠ 0. Suppose that the following conditions hold: (a) f(1) = 0; (b) the roots of g(x) are squares of the roots of f(x). Find the value of a²⁰¹³ + b²⁰¹³ + c²⁰¹³.
- Let \( a, b \) be real numbers and, let \( P(x) = x^3 + ax^2 + b \) and \( Q(x) = x^3 + bx + a \). Suppose that the roots of the equation \( P(x) = 0 \) are the reciprocals of the roots of the equation \( Q(x) = 0 \). Find the greatest common divisor of \( P(2013! + 1) \) and \( Q(2013! + 1) \).
- Let \( a_1, a_2, \ldots, a_{2n} \) be an arithmetic progression of positive real numbers with common difference \( d \). Let (i) \( a_1^2 + a_3^2 + \cdots + a_{2n-1}^2 = x \), (ii) \( a_2^2 + a_4^2 + \cdots + a_{2n}^2 = y \), and (iii) \( a_n + a_{n+1} = z \). Express \( d \) in terms of \( x, y, z, n \).
- Find all real numbers x and y such that x² + 2y² + 1/2 ≤ x(2y + 1).
- If \( x \) and \( y \) are positive real numbers, prove that \[ 4x^4 + 4y^3 + 5x^2 + y + 1 \geq 12xy. \]
- Three positive real numbers a, b, c are such that a² + 5b² + 4c² - 4ab - 4bc = 0. Can a, b, c be the lengths of the sides of a triangle? Justify your answer.
- Show that there are infinitely many positive real numbers a which are not integers such that a(a − 3{a}) is an integer. (Here {a} denotes the fractional part of a. For example {1.5} = 0.5; {−3.4} = 0.6.)
- Let x, y, z be real numbers such that x^2 + y^2 + z^2 − 2xyz = 1. Prove that (1 + x)(1 + y)(1 + z) ≤ 4 + 4xyz.
- Let \( a, b, c \) be positive real numbers such that \[ \frac{a}{1+b} + \frac{b}{1+c} + \frac{c}{1+a} = 1. \] Prove that \( abc \leq \frac{1}{8} \).
- Let \(a, b, c\) be positive real numbers such that \(abc = 1\). Prove that \[ \frac{a^3}{(a-b)(a-c)} + \frac{b^3}{(b-c)(b-a)} + \frac{c^3}{(c-a)(c-b)} \geq 3. \]
- Show that for every real number \( a \) the equation \[ 8x^4 - 16x^3 + 16x^2 - 8x + a = 0 \] has at least one non-real root and find the sum of all the non-real roots of the equation.
- If α is a real root of the equation x⁵ - x³ + x - 2 = 0, prove that [α⁶] = 3. (For any real number a, we denote by [a] the greatest integer not exceeding a.)
- Find all functions f : R → R such that f(x² + yf(z)) = xf(x) + zf(y) for all x,y,z in R. (Here R denotes the set of all real numbers.)
- Prove that for every positive integer \(n\) there exists a unique ordered pair \((a, b)\) of positive integers such that \[ n = \frac{1}{2}(a + b - 1)(a + b - 2) + a. \]
- If \( x, y, z \) are positive real numbers, prove that \[ (x+y+z)^2(yz+zx+xy)^2 \leq 3(y^2+yz+z^2)(z^2+zx+x^2)(x^2+xy+y^2). \]
- Find all functions f : ℝ → ℝ such that: f(x + y)f(x - y) = (f(x) + f(y))^2 - 4x^2f(y), for all x, y ∈ ℝ, where ℝ denotes the set of all real numbers.
- Define a sequence \((f_0(x), f_1(x), f_2(x), \ldots)\) of functions by \[ f_0(x) = 1, \quad f_1(x) = x, \quad (f_n(x))^2 - 1 = f_{n+1}(x)f_{n-1}(x), \text{ for } n \geq 1. \] Prove that each \( f_n(x) \) is a polynomial with integer coefficients.
- Let a, b, c, x, y, z be positive real numbers such that a + b + c = x + y + z and abc = xyz. Further, suppose that a ≤ x < y < z ≤ c and a < b < c. Prove that a = x, b = y and c = z.
Please explore the repository and create comprehensive documentation following the 4-section format. Start by exploring the current directory structure to understand what you’re working with.
Your working directory is /Users/steventan/autoformalization/improving_autoformalization/context_generation/algebra. Please refrain from doing anything outside of this directory, or deleting any of its content. You may create your notes file here if you want to.
