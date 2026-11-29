source("Library.R")

Math_Data<-read_csv("Data/Math_Typing_Data.csv")%>%
  mutate(ID= as.factor(ID), 
         focus_direction=as.factor(focus_direction),
         math_difficulty=as.factor(math_difficulty))
RT_data<-read_csv("Data/Math_Typing_Data_RT.csv")%>%
  mutate(ID= as.factor(ID), 
         focus_direction=as.factor(focus_direction),
         math_difficulty=as.factor(math_difficulty))
Continous_Data<- read_csv("Data/Continuous_Typing_Data.csv")%>%
  mutate(condition = case_when(Experiment_Section == "Continuous_Typing_base"~ "Baseline", 
                               Experiment_Section == "Continuous_Typing_post"~ "Post"))%>%
  mutate(ID= as.factor(ID), 
         condition=as.factor(condition))

Math_Data%>%count(ID)%>% filter(n!=4)
length(unique(Math_Data$ID))

# Math Data ---------------------------------------------------------------



model<-aov(sequence_count ~ focus_direction * math_difficulty + Error(ID/(focus_direction * math_difficulty)), 
    data = Math_Data)
summary(model)
eta_squared(model, partial = TRUE)


focus_avg<- Math_Data%>% 
  group_by(focus_direction)%>%
  summarise(Mean=mean(sequence_count), SD= sd(sequence_count))
Cog_avg<-Math_Data%>% 
  group_by(math_difficulty)%>%
  summarise(Mean=mean(sequence_count), SD= sd(sequence_count))
Int_abg<- Math_Data%>% 
  group_by(math_difficulty,focus_direction,)%>%
  summarise(Mean=mean(sequence_count), SD= sd(sequence_count), SE= (SD/sqrt(count(Math_Data)/4)))


# RT Analysis -------------------------------------------------------------


RT_data$math_difficulty <- factor(RT_data$math_difficulty)
RT_data$focus_direction <- factor(RT_data$focus_direction)
RT_data$seq_c <- scale(RT_data$sequence_number) 

contrasts(RT_data$math_difficulty) <- contr.sum
contrasts(RT_data$focus_direction) <- contr.sum

MixedModel2 <- glmer(sequence_rt ~ math_difficulty * focus_direction  +
                       (1 | ID),
                     data = RT_data, 
                     family = Gamma(link = "log"))


Anova(MixedModel2, type = "III")



emmeans(MixedModel2, pairwise ~ focus_direction | math_difficulty, type = "response")
emmeans(MixedModel2, pairwise ~ math_difficulty | focus_direction, type = "response")

emm <- emmeans(MixedModel2, ~ math_difficulty * focus_direction)


# Graphs ------------------------------------------------------------------


Graph_data<-Math_Data
Graph_data$math_difficulty<- fct_recode(Graph_data$math_difficulty,
                                       "Low"= "easy",
                                       "High"= "hard")
Graph_data$focus_direction<- fct_recode(Graph_data$focus_direction,
                                        "Math Focus"= "math",
                                        "Typing Task Focus"= "typing")


Math_graph<-ggplot(Graph_data, aes(x=math_difficulty, y =sequence_count, fill = focus_direction)) +
  geom_bar(stat="summary", fun = "mean", position= position_dodge(1)) +
  geom_errorbar(  stat = "summary",
                  fun.data = mean_se,
                  position = position_dodge(1),
                  width = 0.2)+
  labs(y="Average Sequences Completed", 
       x = "Cognitive Load", 
       fill= "Task Instruction")+
  scale_y_continuous(
    breaks = seq(0, 30, 5),
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c(
    "Math Focus" = "#dc267f",
    "Typing Task Focus" = "#785ef0"
  ))+
  coord_cartesian(ylim = c(0, 30)) +
  theme_classic() +
  theme(text = element_text(size = 16))+
  theme_classic()

  
Math_graph

ModelMeans <- emmeans(
  MixedModel2,
  ~ math_difficulty * focus_direction,
  type = "response"
)%>%as.data.frame()

RT_Graph <- ggplot(ModelMeans,
                   aes(x = math_difficulty,
                       y = response,
                       color = focus_direction,
                       group = focus_direction)) +
  geom_point(size = 3,
             position = position_dodge(width = 0.1)) +
  geom_line(linewidth = 1,
            position = position_dodge(width = 0.1)) +
  geom_errorbar(aes(ymin = asymp.LCL, ymax = asymp.UCL),
                width = 0.1,
                position = position_dodge(width = 0.1)) +
  coord_cartesian(ylim = c(0, 1400)) + 
  scale_y_continuous(
    breaks = seq(0, 1400, by = 200)
  )+
  labs(
    x = "Math Difficulty",
    y = "Estimated Mean Reaction Time (ms)",
    color = "Focus Direction",
    title = "Effect of Math Difficulty and Focus Direction on Reaction Time"
  ) +
  theme_classic(base_size = 13)

RT_Graph

# Baseline/Post stats -----------------------------------------------------

continous_average <- Continous_Data %>%
  select(ID, condition,  sequence_count) %>%
  group_by(condition) %>%
  summarise(Mean = mean(sequence_count, na.rm = TRUE))



# Math + base/Post --------------------------------------------------------


combined_math <- bind_rows(Math_Data, Continous_Data) %>%
  mutate(block_number = case_when(
    condition == "Baseline" ~ 0,
    condition == "Post" ~ 5,
    TRUE ~ as.numeric(block_number)
  ))

combined_math <- combined_math %>%
  mutate(block_number = factor(block_number))



combined_math %>%
  group_by(block_number) %>%
  summarise(
    n = n(),
    mean_count = mean(sequence_count, na.rm = TRUE),
    sd_count = sd(sequence_count, na.rm = TRUE)
  )


ModelTime <- aov(
  sequence_count ~ block_number + Error(ID/block_number),
  data = combined_math
)
summary(ModelTime)

TukeyResults <- pairs(
  emmeans(ModelTime, ~ block_number),
  adjust = "tukey"
)

TukeyTableTime <- as.data.frame(summary(TukeyResults))




time_point<- ggplot(combined_math, aes(x = block_number, y = sequence_count, group = 1)) +
  stat_summary(fun = mean, geom = "line") +
  stat_summary(fun = mean, geom = "point") +
  stat_summary(fun.data = mean_se, geom = "errorbar", width = 0.2) +
  scale_x_discrete(labels = c("0" = "Baseline", "5" = "Post")) +
  coord_cartesian(ylim = c(0, 70)) + 
  scale_y_continuous(
    breaks = seq(0, 70, by = 10)
  )+
  labs(
    x = "Time Point",
    y = "Sequence Count",
  ) +
  theme_classic(base_size = 13)

time_point




# Simulate data -----------------------------------------------------------


# Fit your original model
# type_model <- lmer(
#   sequence_count ~ focus_direction * math_difficulty + (1 | ID),
#   data = Math_Data
# )
# 
# summary(type_model)
# fixef(type_model)
# 
# # Set the interaction effect to your smallest effect of interest
# sesoi2 <- 0.20
# fixef(type_model)["focus_directiontyping:math_difficultyhard"] <- sesoi2
# 
# # Extend the number of participants
# type_model_extended <- extend(
#   type_model,
#   along = "ID",
#   n = 100
# )
# 
# # Run the power curve
# power_results <- powerCurve(
#   type_model_extended,
#   along = "ID",
#   breaks = seq(40, 100, by = 2),
#   test = fixed("focus_directiontyping:math_difficultyhard", "t"),
#   nsim = 1000,
#   progress = TRUE
# )
# 
# power_results
# plot(power_results)
# 
#   
#   text <- long_data %>%
#   glmer(Accuracy ~ Text.Type + (1 | Topic) + (1 | id) + (1 | id:Topic), family = binomial, .)
# summary(text)
# Anova(text, type = 3)
# emmeans(text, "Text.Type", type = "response")
# emmeans(text, "Text.Type", type = "response") %>% pairs()
# 
