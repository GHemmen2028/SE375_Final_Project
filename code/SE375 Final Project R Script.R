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

#Check ANOVA assumptions
par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))

shapiro.test(residuals(model))

#Interpreting the ANOVA results. Significant: Angle, Tension, Projectile, Tension:Projectile
#The most significant is tension pin, then projectile type, then stop angle, and finally hook position.


plot.design(Obs. ~ Angle + Tension + Hook + Projectile, data = data, main = "Main Effects of Statapult Factors", ylab = "Mean Launch Distance (inches)")

abline(h = 95, col = "red", lty = 2)

#Build Predictive Model

model <- lm(Obs. ~ (Angle + Tension + Hook + Projectile)^2, data = data)

summary(model)

#Generate possible combinations
settings <- expand.grid(Angle = levels(data$Angle),Tension = levels(data$Tension),Hook = levels(data$Hook),Projectile = levels(data$Projectile))

#Predict the distance for each combination

settings$Predicted_Obs. <- predict(model, newdata = settings)

settings$Target_Error <- abs(settings$Predicted_Obs. - 95)

View(settings)

#The run with the closest distance to 95 was run 13 which had a stop angle of 2, tension pin of 1, hook position of 3, and a projectile type of smooth.