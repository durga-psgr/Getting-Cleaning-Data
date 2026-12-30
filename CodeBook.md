# CodeBook

## Data Source
UCI HAR Dataset from Samsung Galaxy S accelerometer and gyroscope.
30 subjects, 6 activities: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING

## Variables
- subject: ID of volunteer (1-30)
- activity: Descriptive activity name
- All other variables: Average of mean and std measurements.
  time = time domain, frequency = frequency domain
  Accelerometer / Gyroscope, Magnitude, X/Y/Z axis
  Mean = mean value, STD = standard deviation

## Transformations
1. Merged train and test sets
2. Selected only mean and std columns
3. Replaced activity IDs with descriptive names
4. Renamed variables descriptively
5. Grouped by subject and activity and calculated mean of each variable