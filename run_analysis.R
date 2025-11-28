library(dplyr)

# 1. Data
fileUrl <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zipfile <- "dataset.zip"

if (!file.exists(zipfile)) download.file(fileUrl, zipfile, mode="wb")
if (!file.exists("UCI HAR Dataset")) unzip(zipfile)

path <- "UCI HAR Dataset"

# 2. Read data
features <- read.table(file.path(path, "features.txt"))
activityLabels <- read.table(file.path(path, "activity_labels.txt"))

xTrain <- read.table(file.path(path, "train", "X_train.txt"))
yTrain <- read.table(file.path(path, "train", "y_train.txt"))
subjectTrain <- read.table(file.path(path, "train", "subject_train.txt"))

xTest <- read.table(file.path(path, "test", "X_test.txt"))
yTest <- read.table(file.path(path, "test", "y_test.txt"))
subjectTest <- read.table(file.path(path, "test", "subject_test.txt"))

# 3. Merge train and test sets
colnames(subjectTrain) <- "subject"
colnames(subjectTest) <- "subject"
colnames(yTrain) <- "activity"
colnames(yTest) <- "activity"
colnames(xTrain) <- features$V2
colnames(xTest) <- features$V2

merged <- rbind(
  cbind(subjectTrain, yTrain, xTrain),
  cbind(subjectTest, yTest, xTest)
)

# 4. Extract mean and std 
meanStdCols <- grepl("mean\\(\\)|std\\(\\)", features$V2)
filtered <- merged[, c("subject", "activity", features$V2[meanStdCols])]

# 5. Use descriptive activity names
filtered$activity <- factor(filtered$activity, levels = activityLabels$V1,
                            labels = activityLabels$V2)

# 6. Label variables 
names(filtered) <- gsub("^t", "Time", names(filtered))
names(filtered) <- gsub("^f", "Frequency", names(filtered))
names(filtered) <- gsub("Acc", "Accelerometer", names(filtered))
names(filtered) <- gsub("Gyro", "Gyroscope", names(filtered))
names(filtered) <- gsub("Mag", "Magnitude", names(filtered))
names(filtered) <- gsub("BodyBody", "Body", names(filtered))

# 7. Create tidy dataset 
tidyData <- filtered %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

# 8. Write the tidy dataset
write.table(tidyData, file = "tidy_dataset.txt", row.names = FALSE)
