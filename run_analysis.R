install.packages("dplyr")
library(dplyr)

if (!file.exists("UCI HAR Dataset")) {
  download.file("https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip", "data.zip")
  unzip("data.zip")
}

features <- read.table("UCI HAR Dataset/features.txt")[,2]
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("activityId", "activity"))

X_train <- read.table("UCI HAR Dataset/train/X_train.txt", col.names = features)
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "activityId")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")

X_test <- read.table("UCI HAR Dataset/test/X_test.txt", col.names = features)
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "activityId")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")

X <- rbind(X_train, X_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)
merged <- cbind(subject, y, X)

tidy <- merged %>% select(subject, activityId, contains("mean"), contains("std"))
tidy <- merge(tidy, activities, by = "activityId") %>% select(-activityId)

names(tidy) <- gsub("^t", "time", names(tidy))
names(tidy) <- gsub("^f", "frequency", names(tidy))
names(tidy) <- gsub("Acc", "Accelerometer", names(tidy))
names(tidy) <- gsub("Gyro", "Gyroscope", names(tidy))
names(tidy) <- gsub("Mag", "Magnitude", names(tidy))
names(tidy) <- gsub("BodyBody", "Body", names(tidy))
names(tidy) <- gsub("\\.mean\\.", "Mean", names(tidy))
names(tidy) <- gsub("\\.std\\.", "STD", names(tidy))
names(tidy) <- gsub("\\.meanFreq\\.", "MeanFreq", names(tidy))
names(tidy) <- gsub("\\.", "", names(tidy))

tidy_avg <- tidy %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

write.table(tidy_avg, "tidy_data.txt", row.names = FALSE)
print("DONE")