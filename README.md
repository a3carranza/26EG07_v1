# Typing Task: Pilot


# Overview

2x2 Within-Subject Design. **IV 1: Math difficulty (Hard vs. Easy)**.
Hard math involved one step algebra, easy math was simple arithmetic.
**IV 2: Focus Direction (Math vs Typing)** In each block participants
were instructed to devote more focus to typing or to the math problems.
All participant completed the typing task as a secondary measure of
load. Secondary task was composed of a four key sequence: 4-3-1-2.

## Demographics

Collected: 73

*Removed:* 29 Two were removed for corrupted typing data, 27 removed for
non-compliance with study, I.E. were totally silent for one or more
blocks.

**Total Participants Analyzed:** 44

    Mean Age: 20.75 

    Female: 40 

## Math Problem Data

### Anova results

#### Block Proportion Correct

| Effect                            |  df | df (error) |     F |       p | Partial η² |
|:----------------------------------|----:|-----------:|------:|--------:|-----------:|
| focus_direction                   |   1 |         43 |  4.08 |    .050 |       0.09 |
| math_difficulty                   |   1 |         43 | 23.35 | \< .001 |       0.35 |
| focus_direction × math_difficulty |   1 |         43 |  0.63 |    .433 |       0.01 |

- **focus_direction:** *F*(1, 43) = 4.08, *p* = .050, η²<sub>p</sub> =
  .09
- **math_difficulty:** *F*(1, 43) = 23.35, *p* \< .001, η²<sub>p</sub> =
  .35
- **focus_direction × math_difficulty:** *F*(1, 43) = 0.63, *p* = .433,
  η²<sub>p</sub> = .01

#### Block Score Graph

![](README_files/figure-commonmark/Block_Score_Graph-1.png)

*Note.* Error Bars denote SE. Score is out of 14.

**Math Means:**

- **easy:** *M* = 7.67, *SD* = 4.07
- **hard:** *M* = 5.52, *SD* = 3.73

**Inst Means:**

- **math:** *M* = 6.19, *SD* = 4.01
- **typing:** *M* = 7.00, *SD* = 4.05

## Typing Task Data

| Effect                            |  df | df (error) |    F |    p | Partial η² |
|:----------------------------------|----:|-----------:|-----:|-----:|-----------:|
| focus_direction                   |   1 |         43 | 4.24 | .046 |       0.09 |
| math_difficulty                   |   1 |         43 | 1.13 | .293 |       0.03 |
| focus_direction × math_difficulty |   1 |         43 | 0.08 | .774 |       0.00 |

- **focus_direction:** *F*(1, 43) = 4.24, *p* = .046, η²<sub>p</sub> =
  .09
- **math_difficulty:** *F*(1, 43) = 1.13, *p* = .293, η²<sub>p</sub> =
  .03
- **focus_direction × math_difficulty:** *F*(1, 43) = 0.08, *p* = .774,
  η²<sub>p</sub> = .00

#### Average number of sequences typed across conditions.

![](README_files/figure-commonmark/Sequences_graph-1.png)

*Note.* Error Bars denote SE

**Math Means:**

- **easy:** *M* = 24.88, *SD* = 10.88
- **hard:** *M* = 25.56, *SD* = 11.06

**Inst Means:**

- **math:** *M* = 24.45, *SD* = 10.37
- **typing:** *M* = 25.98, *SD* = 11.49

### Average number of sequences across time

Mauchly’s test indicated a violation of sphericity, *W* = 0.18, *p* \<
.001, so Greenhouse–Geisser corrected values are reported (ε = .62)

| Effect       |  df | df (error) |     F |       p | Partial η² |
|:-------------|----:|-----------:|------:|--------:|-----------:|
| block_number | 3.1 |     133.27 | 73.98 | \< .001 |       0.63 |

- **block_number:** *F*(3.1, 133.27) = 73.98, *p* \< .001,
  η²<sub>p</sub> = .63

![](README_files/figure-commonmark/Time_point_graph-1.png)

*Note.* Error Bars denote SE

**Pairwise t-tests were conducted across the 6 time-points, with
p-values adjusted using the Holm–Bonferroni method to maintain a
familywise error rate of .05**

| group1   | group2  | statistic |  df | p.adj | p.adj.signif |
|:---------|:--------|----------:|----:|------:|:-------------|
| Baseline | Block 1 |    11.435 |  43 | 0.000 | \*\*\*\*     |
| Baseline | Block 2 |     6.796 |  43 | 0.000 | \*\*\*\*     |
| Baseline | Block 3 |     5.386 |  43 | 0.000 | \*\*\*\*     |
| Baseline | Block 4 |     4.387 |  43 | 0.000 | \*\*\*       |
| Baseline | Post    |    -5.566 |  43 | 0.000 | \*\*\*\*     |
| Block 1  | Block 2 |    -4.059 |  43 | 0.001 | \*\*\*       |
| Block 1  | Block 3 |    -4.826 |  43 | 0.000 | \*\*\*       |
| Block 1  | Block 4 |    -5.788 |  43 | 0.000 | \*\*\*\*     |
| Block 1  | Post    |   -13.623 |  43 | 0.000 | \*\*\*\*     |
| Block 2  | Block 3 |    -1.442 |  43 | 0.314 | ns           |
| Block 2  | Block 4 |    -2.220 |  43 | 0.095 | ns           |
| Block 2  | Post    |   -12.580 |  43 | 0.000 | \*\*\*\*     |
| Block 3  | Block 4 |    -1.367 |  43 | 0.314 | ns           |
| Block 3  | Post    |   -11.405 |  43 | 0.000 | \*\*\*\*     |
| Block 4  | Post    |   -10.354 |  43 | 0.000 | \*\*\*\*     |
