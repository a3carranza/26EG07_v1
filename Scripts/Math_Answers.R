source("Library.R")


# Math Data ---------------------------------------------------------------

Math_answers <- read_csv("Data/Math_Data_Graded_Clean.csv") %>%
  group_by(ID, block_number) %>%
  mutate(Block_Score = sum(Participant_Answer, na.rm = TRUE)) %>%
  ungroup()

Number_completed <- Math_answers %>%
  select(ID, focus_direction, math_difficulty, block_number,
         Number_Attempted, Block_Score) %>%
  distinct() %>%
  mutate(
    # 111 is a data-entry error for 11
    Number_Attempted   = if_else(Number_Attempted == 111, 11, Number_Attempted),
    Proportion_correct = Block_Score / Number_Attempted,
    Score_Correct      = Block_Score / 14,
    across(c(ID, focus_direction, math_difficulty, block_number), as.factor)
  )

n_distinct(Number_completed$ID)  # number of participants


# Analysis based on Proportion completed from Attempted -------------------

model_num <- aov(
  Proportion_correct ~ focus_direction * math_difficulty +
    Error(ID / (focus_direction * math_difficulty)),
  data = Number_completed
)
summary(model_num)

Number_graph <- ggplot(Number_completed, aes(x = math_difficulty,
                                             y = Proportion_correct,
                                             fill = focus_direction)) +
  geom_bar(stat = "summary", fun = "mean", position = position_dodge(1)) +
  geom_errorbar(stat = "summary",
                fun.data = mean_se,
                position = position_dodge(1),
                width = 0.2) +
  scale_y_continuous(
    breaks = seq(0, 1, 0.2),
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c(
    "math"   = "#dc267f",
    "typing" = "#785ef0"
  )) +
  coord_cartesian(ylim = c(0, 1)) +
  labs(x = "Cognitive Load", y = "Proportion Correct", fill = "Task Instructions") +
  theme_classic() +
  theme(text = element_text(size = 16))

Number_graph


# Analysis based on Raw score per block -----------------------------------

# Anova
model_score <- aov(
  Score_Correct ~ focus_direction * math_difficulty +
    Error(ID / (focus_direction * math_difficulty)),
  data = Number_completed
)
summary(model_score)
eta_squared(model_score, partial = TRUE, ci = 0.95)

# Means
mathdiff_means <- Number_completed %>%
  group_by(math_difficulty) %>%
  summarise(Means = mean(Score_Correct), SD = sd(Score_Correct))

Typedir_Means <- Number_completed %>%
  group_by(focus_direction) %>%
  summarise(Means = mean(Score_Correct), SD = sd(Score_Correct))

Int_means <- Number_completed %>%
  group_by(math_difficulty, focus_direction) %>%
  summarise(Means = mean(Score_Correct),
            SD    = sd(Score_Correct),
            SE    = SD / sqrt(n()),
            .groups = "drop")


# Graphs

Graph_data <- Number_completed
Graph_data$math_difficulty <- fct_recode(Graph_data$math_difficulty,
                                         "Low"  = "easy",
                                         "High" = "hard")
Graph_data$focus_direction <- fct_recode(Graph_data$focus_direction,
                                         "Math Focus"        = "math",
                                         "Typing Task Focus" = "typing")

score_graph <- ggplot(Graph_data, aes(x = math_difficulty,
                                      y = Score_Correct,
                                      fill = focus_direction)) +
  geom_bar(stat = "summary", fun = "mean", position = position_dodge(1)) +
  geom_errorbar(stat = "summary",
                fun.data = mean_se,
                position = position_dodge(1),
                width = 0.2) +
  scale_y_continuous(
    breaks = seq(0, 1, 0.2),
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c(
    "Math Focus"        = "#dc267f",
    "Typing Task Focus" = "#785ef0"
  )) +
  coord_cartesian(ylim = c(0, 1)) +
  labs(x = "Cognitive Load", y = "Average Block Score", fill = "Task Instructions") +
  theme_classic() +
  theme(text = element_text(size = 16))

score_graph

# Analysis 2: raw score per block -----------------------------------------

model_score <- aov(
  Score_Correct ~ focus_direction * math_difficulty +
    Error(ID / (focus_direction * math_difficulty)),
  data = Number_completed
)
summary(model_score)
eta_squared(model_score, partial = TRUE, ci = 0.95)

# Descriptive
mathdiff_means <- Number_completed %>%
  group_by(math_difficulty) %>%
  summarise(Mean = mean(Score_Correct), SD = sd(Score_Correct))

Typedir_means <- Number_completed %>%
  group_by(focus_direction) %>%
  summarise(Mean = mean(Score_Correct), SD = sd(Score_Correct))

Int_means <- Number_completed %>%
  group_by(math_difficulty, focus_direction) %>%
  summarise(Mean = mean(Score_Correct),
            SD   = sd(Score_Correct),
            SE   = SD / sqrt(n()),
            .groups = "drop")

score_graph <- plot_by_condition(Graph_data, Score_Correct, "Average Block Score")
score_graph

