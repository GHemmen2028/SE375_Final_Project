library(readxl)
library(tidyverse)

data <- read_excel("SE375 Project Proposal Excel.xlsx", sheet = "Design 2")

#Convert variables into categorical variables

data$Angle <- factor(data$Angle)
data$Tension <- factor(data$Tension)
data$Hook <- factor(data$Hook)
data$Projectile <- factor(data$Projectile)

#Calculate initial descriptive statistics

summary_data <- data %>%
  group_by(Run, Angle, Tension, Hook, Projectile) %>%
  summarise(Mean = mean(Obs.), SD = sd(Obs.), Target_Error = abs(Mean-95), .groups = 'drop') %>%
  arrange(Target_Error)

print(summary_data)

#Conduct full factorial ANOVA

model <- aov(Obs. ~ Angle * Tension * Hook * Projectile, data = data)

summary(model)