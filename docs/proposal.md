# Evaluating LLM Prompting Methods for Autoformalization Faithfulness of Math Problems
**Members:** Derrick Liu (dliu85@jh.edu), Steven Tan (stan40@jh.edu)

## 1. Motivation
Large Language Models (LLMs) have demonstrated remarkable ability to work with formal mathematical verification systems in order to solve many Olympiad and open research problems in math (Ospanov et. al, 2025). While LLMs excel at writing mathematical proofs in formal language and have been used to automate formal proofs in languages such as Lean, they struggle with autoformalization, which is the task of translating questions from informal to formal language. An LLM proof can fail in three ways: not passing the Lean verification, passing the Lean verification but failing to prove the statement, or proving the wrong informal statement due to a mistranslation from informal to formal statements (Ospanov et. al, 2025). 

Recent work has thus emphasized the need for high-quality benchmarks with human-verified informal / formal statement pairs. Biyani et al. (2025) introduce IndiMathBench and evaluate frontier models using metrics such as Bidirectional Equivalence (BEq) and Generalized Tree Edit Distance (GTED) (Biyani et al. 2025). They also perform an ablation showing that iterative formalization with Lean compiler feedback improves compilation rate compared with zero-shot prompting. However, this ablation focuses on syntactic validity, not whether the generated formalizations are faithful to the informal problem.

In this project, we will study how prompting strategies affect both compilation rate and autoformalization faithfulness. Using both miniF2F-v2 (Ospanov et. al, 2025) and IndiMathBench (Biyani et al. 2025), we will compare prompting methods such as zero-shot prompting, few-shot prompting, retrieval-augmented prompting, and iterative compiler-feedback prompting. Our goal is to reproduce the structure of Biyani et al.'s compilation-rate ablation while extending the evaluation to include measures of formalization quality.

## 2. Expected Outcomes

We expect to produce an empirical comparison of prompting strategies for Lean autoformalization on miniF2F-v2 and IndiMathBench. First, we will measure compilation rate in order to reproduce the main finding of Biyani et al.'s ablation: that iterative compiler feedback improves the likelihood that generated Lean theorem statements compile. We will then extend this evaluation using faithfulness metrics such as BEq, which tests logical equivalence to a human-verified reference formalization, and GTED, which measures structural similarity between formal statements.

We expect iterative feedback to improve compilation rate, but we do not assume that higher compilation rate will necessarily imply higher semantic faithfulness (out of those programs that do compile). One possible outcome is that iterative refinement with compiler feedback mainly repairs Lean syntax while failing to resolve any mathematical mistranslations. On the other hand, other strategies such as few-shot or retrieval-augmented prompting may improve faithfulness by exposing the model to verified formalization patterns. As an additional possible direction, we may also examine variants of BEq or GTED, such as changing the prover used for BEq or varying GTED parameters, to better understand how different metrics capture autoformalization quality.

## 3. Division of Work

- Derrick: Work on implementing the code for evaluating LLM output using BEq, GTED, compilation rate, and any other evaluation strategies that we decide to add.
- Steven: Work on implementing the code for the agent harness, including prompting the LLM with different strategies on the benchmark datasets (IndiMathBench, miniF2F-v2, and others).
- Both: Writing the final report, generating figures, and updating the project code as needed.

## Bibliography

[1] Ospanov, Azim, Farzan Farnia, and Roozbeh Yousefzadeh. 2025. “miniF2F-Lean Revisited: Reviewing Limitations and Charting a Path Forward.” *arXiv preprint arXiv:2511.03108*.

[2] Biyani, Param, Shashank Kirtania, Yasharth Bajpai, Sumit Gulwani, and Ashish Tiwari. 2025. “IndiMathBench: Autoformalizing Mathematical Reasoning Problems with a Human Touch.” *arXiv preprint arXiv:2512.00997*.

[3] “Benchmark for Different Olympiad-Level Questions, from AIME to IMO, in Both Chinese and English.” arXiv. https://arxiv.org/html/2503.21380v3.

[4] “Benchmark for Undergraduate-Level Math Problems.” arXiv. https://arxiv.org/html/2605.14061v1.

[5] “Prompting Methods on FOL Autoformalization.” arXiv. https://arxiv.org/html/2610.12030v1.

[6] Anthropic. “Formalizing Fermat’s Last Theorem.” Anthropic Research. https://www.anthropic.com/research/formalizing-fermats-last-theorem.