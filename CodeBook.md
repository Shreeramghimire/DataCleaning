# CodeBook

## Raw Data
Data from the UCI Human Activity Recognition Using Smartphones Dataset.

## Transformations
1. Merged training and test sets.
2. Extracted only measurements on the mean and standard deviation.
3. Used descriptive activity names instead of codes.
4. Labeled variables with descriptive names:
   - `t` → Time
   - `f` → Frequency
   - `Acc` → Accelerometer
   - `Gyro` → Gyroscope
   - `Mag` → Magnitude
   - `BodyBody` → Body
5. Created a tidy dataset with the average of each variable for each activity and subject.

## Tidy Dataset
- Rows: Each combination of subject (1–30) and activity (e.g., WALKING, SITTING)
- Columns: Average of each mean/std variable
- File: `tidy_dataset.txt`
