source("Library.r")


# Combined CSV ------------------------------------------------------------

# Raw_data <- list.files(
#   "/Users/alejandrocarranza/Desktop/Experiment_data/Dissertation Work/26EG07_v1/Raw Data/26EG07_v1CSV",
#   pattern = "\\.csv$",
#   full.names = TRUE
# ) %>%
#   lapply(function(file) {
#     read_csv(file, col_types = cols(ID = col_character()))
#   }) %>%
#   bind_rows() %>%
#   filter(ID != "He")
# 
# 
# write_csv(Raw_data, "Data/Raw_Full_Data.csv")
Raw_data<- read_csv("Data/Raw_Full_Data.csv")
n_distinct(Raw_data$ID)

# Math Data Graded------------------------------------------------------------
Math_Answers<-read_csv("Data/Math_Data_Graded.csv")

Math_Check<-read_csv("Data/Math_Data_Graded.csv")%>%
  group_by(ID, block_number)%>%ungroup()%>%select(ID, block_number)%>% distinct()
Math_Check%>%count(ID)%>% filter(n!=4)


Typing_Check<-Raw_data%>%group_by(ID)%>%select("ID", "block_number","Experiment_Section", "sequence_count")%>% 
  filter(Experiment_Section%in% "Math_DualTask")%>%
  distinct(.keep_all = TRUE)
Typing_Check%>%count(ID)%>% filter(n!=4)


Exclude<-Math_Answers%>%
  filter(Participant_Answer=="EXCLUDE_PARTICIPANT")%>% 
  distinct(ID)

Math_Answers_Clean<-Math_Answers %>%
  filter(!ID %in% Exclude$ID)%>%
  filter(!ID %in% c("49589","61931"))
#49589 and 61931 had less than 4 typing blocks.
write_csv(Math_Answers_Clean, "Data/Math_Data_Graded_Clean.csv")
n_distinct(Math_Answers_Clean$ID)


Removed_IDs <- Math_Answers %>%
  distinct(ID) %>%
  filter(
    ID %in% Exclude$ID |
      ID %in% c("49589", "61931")
  )

nrow(Removed_IDs)
Removed_IDs
# Demographics ------------------------------------------------------------------

Demo<- Raw_data%>%group_by(ID)%>%select("ID", "gender", "age", "feedback")%>%
  distinct(.keep_all = TRUE)%>%
  filter(!ID %in% Exclude$ID)%>%
 filter(!ID %in% c("49589","61931"))%>%
  ungroup()
#Select people to remove for example
write_csv(Demo, "Data/Demographics.csv")

mean_demo<-Demo%>%
  summarise(Mean = mean(age), n=n())

Gender_demo<-Demo%>%count(gender)


# Baseline & Post Score ---------------------------------------------------

Continous_typing<- Raw_data%>%group_by(ID)%>%select("ID", "Experiment_Section", "sequence_count")%>% 
  filter(Experiment_Section%in%c("Continuous_Typing_base", "Continuous_Typing_post"))%>%
  distinct(.keep_all = TRUE)%>%
  filter(!ID %in% Exclude$ID)%>%
filter(!ID %in% c("49589", "61931"))
write_csv(Continous_typing, "Data/Continuous_Typing_Data.csv")

# Math Typing Scores ------------------------------------------------------

Math_typing<-Raw_data%>%group_by(ID)%>%select("ID", "condition","block_number", "focus_direction", "math_difficulty", "Experiment_Section", "sequence_count")%>% 
  filter(Experiment_Section%in% "Math_DualTask")%>%
  distinct(.keep_all = TRUE)%>%
  filter(!ID %in% c("49589", "61931"))%>%
  filter(!ID %in% Exclude$ID)

write_csv(Math_typing, "Data/Math_Typing_Data.csv")


# RT_data -----------------------------------------------------------------

Math_typing_rt<-Raw_data%>%group_by(ID)%>%select("ID", "condition","block_number", "focus_direction", "math_difficulty", "Experiment_Section", "sequence_rt", sequence_number)%>% 
  filter(Experiment_Section%in% "Math_DualTask") %>%
  filter(!ID %in% c("49589", "61931"))%>%
  filter(!ID %in% Exclude$ID)

write_csv(Math_typing_rt, "Data/Math_Typing_Data_RT.csv")


# Math Problems -----------------------------------------------------------
Math_Problems<-Raw_data%>%group_by(ID)%>%select("ID", "condition", "focus_direction",
                                                "math_difficulty", "Experiment_Section", "block_number",
                                                "math_problem_order", "math_problem_text", "math_problem_answer")%>% 
  filter(Experiment_Section%in% "Math_Problems_Displayed")%>%
  distinct(.keep_all = TRUE)%>%mutate("Participant_Answer" ="", "Number_Attempted"="")
write_csv(Math_Problems, "Data/Math_Problems_data.csv")


