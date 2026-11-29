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


    Error: ID
              Df Sum Sq Mean Sq F value Pr(>F)
    Residuals 43  8.873  0.2064               

    Error: ID:focus_direction
                    Df Sum Sq Mean Sq F value Pr(>F)  
    focus_direction  1 0.1461 0.14613   4.077 0.0497 *
    Residuals       43 1.5414 0.03585                 
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    Error: ID:math_difficulty
                    Df Sum Sq Mean Sq F value   Pr(>F)    
    math_difficulty  1  1.036  1.0355   23.35 1.75e-05 ***
    Residuals       43  1.907  0.0444                     
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    Error: ID:focus_direction:math_difficulty
                                    Df Sum Sq Mean Sq F value Pr(>F)
    focus_direction:math_difficulty  1 0.0153 0.01533   0.625  0.433
    Residuals                       43 1.0548 0.02453               

    # Effect Size for ANOVA (Type I)

    Group                              |                       Parameter
    --------------------------------------------------------------------
    ID:focus_direction                 |                 focus_direction
    ID:math_difficulty                 |                 math_difficulty
    ID:focus_direction:math_difficulty | focus_direction:math_difficulty

    Group                              | Eta2 (partial) |       95% CI
    ------------------------------------------------------------------
    ID:focus_direction                 |           0.09 | [0.00, 1.00]
    ID:math_difficulty                 |           0.35 | [0.17, 1.00]
    ID:focus_direction:math_difficulty |           0.01 | [0.00, 1.00]

    - One-sided CIs: upper bound fixed at [1.00].

#### Block Proportion Correct Graph

![](README_files/figure-commonmark/Score_graph-1.png)

*Note.* Error Bars denote SE. Score is out of 14.

### Proportion correct from attempted


    Error: ID
              Df Sum Sq Mean Sq F value Pr(>F)
    Residuals 43  4.461  0.1037               

    Error: ID:focus_direction
                    Df Sum Sq  Mean Sq F value Pr(>F)
    focus_direction  1 0.0004 0.000362   0.012  0.914
    Residuals       43 1.3210 0.030720               

    Error: ID:math_difficulty
                    Df Sum Sq Mean Sq F value  Pr(>F)   
    math_difficulty  1 0.3507  0.3507   8.377 0.00595 **
    Residuals       43 1.8001  0.0419                   
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    Error: ID:focus_direction:math_difficulty
                                    Df Sum Sq Mean Sq F value Pr(>F)
    focus_direction:math_difficulty  1 0.0004 0.00037   0.011  0.916
    Residuals                       43 1.4177 0.03297               

##### Attempted Graph

![](README_files/figure-commonmark/unnamed-chunk-7-1.png)

*Note.* Error Bars denote SE. Proportion correct from those attempted.

## Typing Task Data

### Anova for Typing Scores


    Error: ID
              Df Sum Sq Mean Sq F value Pr(>F)
    Residuals 43  18595   432.4               

    Error: ID:focus_direction
                    Df Sum Sq Mean Sq F value Pr(>F)  
    focus_direction  1    102  102.02   4.239 0.0456 *
    Residuals       43   1035   24.07                 
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    Error: ID:math_difficulty
                    Df Sum Sq Mean Sq F value Pr(>F)
    math_difficulty  1   20.5   20.45   1.134  0.293
    Residuals       43  775.5   18.04               

    Error: ID:focus_direction:math_difficulty
                                    Df Sum Sq Mean Sq F value Pr(>F)
    focus_direction:math_difficulty  1    0.8   0.818   0.083  0.774
    Residuals                       43  423.2   9.841               

    # Effect Size for ANOVA (Type I)

    Group                              |                       Parameter
    --------------------------------------------------------------------
    ID:focus_direction                 |                 focus_direction
    ID:math_difficulty                 |                 math_difficulty
    ID:focus_direction:math_difficulty | focus_direction:math_difficulty

    Group                              | Eta2 (partial) |       95% CI
    ------------------------------------------------------------------
    ID:focus_direction                 |           0.09 | [0.00, 1.00]
    ID:math_difficulty                 |           0.03 | [0.00, 1.00]
    ID:focus_direction:math_difficulty |       1.93e-03 | [0.00, 1.00]

    - One-sided CIs: upper bound fixed at [1.00].

#### Average number of sequences typed across conditions.

![](README_files/figure-commonmark/Sequence_graph-1.png)

*Note.* Error Bars denote SE

### Average number of sequences across time


    Error: ID
              Df Sum Sq Mean Sq F value Pr(>F)
    Residuals 43  25281   587.9               

    Error: ID:block_number
                  Df Sum Sq Mean Sq F value Pr(>F)    
    block_number   5   9307  1861.4   73.98 <2e-16 ***
    Residuals    215   5409    25.2                   
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

![](README_files/figure-commonmark/TimePoint_Graph-1.png)

*Note.* Error Bars denote SE

#### Tukey-Adjusted Pairwise Comparisons of Sequence Counts Across Blocks

     contrast                        estimate       SE  df t.ratio p.value
     block_number0 - block_number1  11.159091 1.069407 215  10.435  <.0001
     block_number0 - block_number2   7.954545 1.069407 215   7.438  <.0001
     block_number0 - block_number3   6.977273 1.069407 215   6.524  <.0001
     block_number0 - block_number4   6.136364 1.069407 215   5.738  <.0001
     block_number0 - block_number5  -6.750000 1.069407 215  -6.312  <.0001
     block_number1 - block_number2  -3.204545 1.069407 215  -2.997  0.0356
     block_number1 - block_number3  -4.181818 1.069407 215  -3.910  0.0017
     block_number1 - block_number4  -5.022727 1.069407 215  -4.697  0.0001
     block_number1 - block_number5 -17.909091 1.069407 215 -16.747  <.0001
     block_number2 - block_number3  -0.977273 1.069407 215  -0.914  0.9427
     block_number2 - block_number4  -1.818182 1.069407 215  -1.700  0.5332
     block_number2 - block_number5 -14.704545 1.069407 215 -13.750  <.0001
     block_number3 - block_number4  -0.840909 1.069407 215  -0.786  0.9696
     block_number3 - block_number5 -13.727273 1.069407 215 -12.836  <.0001
     block_number4 - block_number5 -12.886364 1.069407 215 -12.050  <.0001

    P value adjustment: tukey method for comparing a family of 6 estimates 
