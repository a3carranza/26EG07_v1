source("Library.r")


# Combine raw CSVs --------------------------------------------------------
# Only needs to run once; the combined file is saved to Data/.

# raw_dir <- "path/to/26EG07_v1/Raw Data/26EG07_v1CSV"
#
# raw_data <- list.files(raw_dir, pattern = "\\.csv$", full.names = TRUE) %>%
#   lapply(read_csv, col_types = cols(ID = col_character())) %>%
#   bind_rows() %>%
#   filter(ID != "He")
#
# write_csv(raw_data, "Data/Raw_Full_Data.csv")

raw_data <- read_csv("Data/Raw_Full_Data.csv")
n_distinct(raw_data$ID)


# Exclusions --------------------------------------------------------------

math_answers <- read_csv("Data/Math_Data_Graded.csv")

# Each participant should have 4 math blocks and 4 typing blocks
math_answers %>%
  distinct(ID, block_number) %>%
  count(ID) %>%
  filter(n != 4)

raw_data %>%
  filter(Experiment_Section == "Math_DualTask") %>%
  distinct(ID, block_number, Experiment_Section, sequence_count) %>%
  count(ID) %>%
  filter(n != 4)

# Flagged during grading
exclude_ids <- math_answers %>%
  filter(Participant_Answer == "EXCLUDE_PARTICIPANT") %>%
  distinct(ID)

# Fewer than 4 typing blocks
low_typing_ids <- c("49589", "61931")

drop_excluded <- function(df) {
  df %>%
    filter(!ID %in% exclude_ids$ID, !ID %in% low_typing_ids)
}

removed_ids <- math_answers %>%
  distinct(ID) %>%
  filter(ID %in% exclude_ids$ID | ID %in% low_typing_ids)

nrow(removed_ids)
removed_ids


# Graded math answers -----------------------------------------------------

math_answers_clean <- drop_excluded(math_answers)
write_csv(math_answers_clean, "Data/Math_Data_Graded_Clean.csv")
n_distinct(math_answers_clean$ID)


# Demographics ------------------------------------------------------------

demo <- raw_data %>%
  distinct(ID, gender, age, feedback) %>%
  drop_excluded()

write_csv(demo, "Data/Demographics.csv")

mean_demo <- demo %>%
  summarise(Mean = mean(age), n = n())

gender_demo <- demo %>%
  count(gender)


# Baseline and post typing ------------------------------------------------

continuous_typing <- raw_data %>%
  filter(Experiment_Section %in% c("Continuous_Typing_base", "Continuous_Typing_post")) %>%
  distinct(ID, Experiment_Section, sequence_count) %>%
  drop_excluded()

write_csv(continuous_typing, "Data/Continuous_Typing_Data.csv")


# Dual-task typing scores -------------------------------------------------

math_typing <- raw_data %>%
  filter(Experiment_Section == "Math_DualTask") %>%
  distinct(ID, condition, block_number, focus_direction, math_difficulty,
           Experiment_Section, sequence_count) %>%
  drop_excluded()

write_csv(math_typing, "Data/Math_Typing_Data.csv")


# Dual-task typing RTs ----------------------------------------------------

math_typing_rt <- raw_data %>%
  filter(Experiment_Section == "Math_DualTask") %>%
  select(ID, condition, block_number, focus_direction, math_difficulty,
         Experiment_Section, sequence_rt, sequence_number) %>%
  drop_excluded()

write_csv(math_typing_rt, "Data/Math_Typing_Data_RT.csv")


# Math problems for grading -----------------------------------------------
# All participants are kept here; exclusions are flagged during grading.

math_problems <- raw_data %>%
  filter(Experiment_Section == "Math_Problems_Displayed") %>%
  distinct(ID, condition, focus_direction, math_difficulty, Experiment_Section,
           block_number, math_problem_order, math_problem_text,
           math_problem_answer) %>%
  mutate(Participant_Answer = "", Number_Attempted = "")

write_csv(math_problems, "Data/Math_Problems_data.csv")

