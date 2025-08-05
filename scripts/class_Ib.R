#load the dataset into your R environment
patient_data <- read.csv("raw_data/patient_info.csv")

#Inspect the structure of the dataset using appropriate R functions
#Identify variables with incorrect or inconsistent data types.
head(patient_data)
str(patient_data)
summary(patient_data)

#Convert variables to appropriate data types where needed
patient_data$gender <- as.factor(patient_data$gender)
patient_data$diagnosis <- as.factor(patient_data$diagnosis)
patient_data$smoker <- as.factor(patient_data$smoker)

str(patient_data)

#Create a new variable for smoking status as a binary factor
patient_data$smoker_binary <- ifelse(patient_data$smoker == "Yes", 1, 0)
patient_data$smoker_binary <- as.factor(patient_data$smoker_binary)

str(patient_data)
#Save the cleaned dataset in your clean_data folder with the name patient_info_clean.csv
write.csv(patient_data, "clean_data/patient_info_clean.csv", row.names = FALSE)
