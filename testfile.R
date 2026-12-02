library(dplyr)
dane <- read.csv("nauka_dane_demo.csv")
dane

sr_focus <- mean(dane$focus_score)
sr_focus

minuty <- sum(dane$duration_min)
minuty
?round
godziny <- round(minuty / 60, digits = 2)
godziny
