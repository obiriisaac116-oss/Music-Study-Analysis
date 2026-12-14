# Load the clean survey dataset
music_data <- read.csv("~/Documents/Music-Study-Analysis/data/clean_music_reponses.csv")

#Display the first 6 rows
head(music_data)

#Check number of rows and columns
dim(music_data)

#Check the structure of the dataset
str(music_data)

#Count missing values in each column
colSums(is.na(music_data))

#Summary statistics for the dataset for the dataset
summary(music_data)

#Frequency distribution of academic levels

#Count * students in each academic_level
level_counts <- table(music_data$academic_level)

#Calculate the percentage for each level
level_percentages <- prop.table(level_counts)*100

#Display the percentages
round(level_percentages,2)

#Count how many students prefer each music genre
table(music_data$music_genre)

genre_counts <- table(music_data$music_genre)
genre_percentages <- prop.table(genre_counts)*100
round(genre_percentages,2)


#Count students' concentration effects
concentration_counts <- table(music_data$concentration_effect)

#Calculate percentages
concentration_percentages <- prop.table(concentration_counts)*100

#Round to two decimal places
round(concentration_percentages,2)


frequency_counts <- table(music_data$listening_frequency)
frequency_percentages <- prop.table(frequency_counts)*100
round(frequency_percentages,2)


volume_counts <- table(music_data$listening_volume)
volume_percentages <- prop.table(volume_counts)*100
round(volume_percentages,2)


# Count task completion responses
task_counts <- table(music_data$easier_task_completion)

# Calculate percentages
task_percentages <- prop.table(task_counts) * 100

# Display percentages rounded to 2 decimal places
round(task_percentages, 2)

# Count productivity responses
productivity_counts <- table(music_data$productivity_description)

# Calculate percentages
productivity_percentages <- prop.table(productivity_counts) * 100

# Display percentages rounded to 2 decimal places
round(productivity_percentages, 2)


# Count information recall responses
recall_counts <- table(music_data$better_information_recall)

# Calculate percentages
recall_percentages <- prop.table(recall_counts) * 100

# Display percentages rounded to 2 decimal places
round(recall_percentages, 2)


# Count recommendation responses
recommendation_counts <- table(music_data$recommend_music_studying)

# Calculate percentages
recommendation_percentages <- prop.table(recommendation_counts) * 100

# Display percentages rounded to 2 decimal places
round(recommendation_percentages, 2)

# Cross-tabulation of listening frequency and concentration
frequency_concentration <- table(
  music_data$listening_frequency,
  music_data$concentration_effect
)

# Display the results
frequency_concentration

# Cross-tabulation of listening frequency and concentration
frequency_concentration <- table(
  music_data$listening_frequency,
  music_data$concentration_effect
)

# Display the results
frequency_concentration

# Examine listening frequency and concentration together
frequency_concentration <- table(
  music_data$listening_frequency,
  music_data$concentration_effect
)

# Display the results
frequency_concentration

# Examine listening volume and concentration together
volume_concentration <- table(
  music_data$listening_volume,
  music_data$concentration_effect
)

# Display the results
volume_concentration


# Examine music genre and productivity together
genre_productivity <- table(
  music_data$music_genre,
  music_data$productivity_description
)

# Display the results
genre_productivity


# Examine academic level and music distraction
level_distraction <- table(
  music_data$academic_level,
  music_data$music_distraction
)

# Display the results
level_distraction

# Test listening frequency and concentration
chisq.test(frequency_concentration)

# Test listening volume and concentration
chisq.test(volume_concentration)

# Test music genre and productivity
chisq.test(genre_productivity)

# Test academic level and music distraction
chisq.test(level_distraction)


barplot(
  table(music_data$academic_level),
  main = "Students by Academic Level",
  xlab = "Academic Level",
  ylab = "Number of Students",
  col = "skyblue"
)


barplot(
  table(music_data$music_genre),
  main = "Preferred Music Genres",
  xlab = "Music Genre",
  ylab = "Number of Students",
  las = 2,
  col = "lightgreen"
)


barplot(
  table(music_data$concentration_effect),
  main = "Music and Concentration",
  xlab = "Concentration Effect",
  ylab = "Number of Students",
  las = 2,
  col = "orange"
)

barplot(
  table(music_data$listening_frequency),
  main = "Listening Frequency",
  xlab = "Listening Frequency",
  ylab = "Number of Students",
  col = "purple"
)



# Save frequency distributions
write.csv(
  as.data.frame(table(music_data$academic_level)),
  "academic_level_results.csv",
  row.names = FALSE
)

write.csv(
  as.data.frame(table(music_data$music_genre)),
  "music_genre_results.csv",
  row.names = FALSE
)

write.csv(
  as.data.frame(table(music_data$concentration_effect)),
  "concentration_results.csv",
  row.names = FALSE
)

# Save cross-tabulations
write.csv(
  as.data.frame(frequency_concentration),
  "frequency_concentration_results.csv",
  row.names = FALSE
)

write.csv(
  as.data.frame(volume_concentration),
  "volume_concentration_results.csv",
  row.names = FALSE
)


chisq.test(frequency_concentration)
chisq.test(volume_concentration)
chisq.test(genre_productivity)
chisq.test(level_distraction)


# Check expected frequencies for each test

chisq.test(frequency_concentration)$expected

chisq.test(volume_concentration)$expected

chisq.test(genre_productivity)$expected

chisq.test(level_distraction)$expected


# Check expected frequencies

test1 <- chisq.test(frequency_concentration)
test2 <- chisq.test(volume_concentration)
test3 <- chisq.test(genre_productivity)
test4 <- chisq.test(level_distraction)

# Count expected frequencies below 5

sum(test1$expected < 5)
sum(test2$expected < 5)
sum(test3$expected < 5)
sum(test4$expected < 5)


sum(test1$expected < 5)
sum(test2$expected < 5)
sum(test3$expected < 5)
sum(test4$expected < 5)

# Percentage of expected frequencies below 5

mean(test1$expected < 5) * 100
mean(test2$expected < 5) * 100
mean(test3$expected < 5) * 100
mean(test4$expected < 5) * 100

# Smallest expected frequency in each test

min(test1$expected)
min(test2$expected)
min(test3$expected)
min(test4$expected)

# Make results reproducible
set.seed(123)

# Simulation-based Chi-square tests

sim_test1 <- chisq.test(
  frequency_concentration,
  simulate.p.value = TRUE,
  B = 10000
)


# Function to calculate Cramer's V

cramers_v <- function(test, data_table) {
  n <- sum(data_table)
  rows <- nrow(data_table)
  cols <- ncol(data_table)
  
  sqrt(
    as.numeric(test$statistic) /
      (n * min(rows - 1, cols - 1))
  )
}

# Calculate effect sizes

cramers_v(sim_test1, frequency_concentration)
cramers_v(sim_test2, volume_concentration)
cramers_v(sim_test3, genre_productivity)
cramers_v(sim_test4, level_distraction)

sim_test2 <- chisq.test(
  volume_concentration,
  simulate.p.value = TRUE,
  B = 10000
)

sim_test3 <- chisq.test(
  genre_productivity,
  simulate.p.value = TRUE,
  B = 10000
)

sim_test4 <- chisq.test(
  level_distraction,
  simulate.p.value = TRUE,
  B = 10000
)

# Display results

sim_test1
sim_test2
sim_test3
sim_test4