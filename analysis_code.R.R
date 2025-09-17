
# title: "HW5: Class 1 survey analysis code, dataset uploaded to GitHub including a README file"
# author: "Ebrima_Touray"
# date: "2025-09-17"

# ---- Q1. loading necessary packages & Importing dataset 
# Load necessary packages
library(readr)
library(dplyr)

# Import the dataset directly from the Github repository
C1survey <- read_csv("https://raw.githubusercontent.com/kijohnson/Advanced-Data-Analysis/main/Class%201%20Survey%20Fall%202025%202.csv")

# Quick check of the data structure
glimpse(C1survey)

# ---- Q2. Number of observations & variables
# Number of rows (observations)
n_obs <- nrow(C1survey)
n_obs

# Number of columns (variables)
n_vars <- ncol(C1survey)
n_vars

# ---- Q3. Renaming varibales & displaying them
# New list of variable names provided
new_names <- c("id", "like_cats", "like_dogs", "have_desert", "slogan", "fav_day", 
               "larkORowl", "fav_food", "fav_drink", "fav_season", "fav_month", 
               "hobby", "program", "specialization", "stat_software", "R_exp", 
               "coding_comfort", "coding_length", "top_three", "public_health_interest", 
               "fav_num", "bday", "bmonth", "country", "state", "city", "highest_educ_level")

# Apply new names
names(C1survey) <- new_names

# Display to check that renaming worked
names(C1survey)

# ---- Q4. Number of factors, integer, numerical, & chracter variables
# A function to summarize variable classes
table(sapply(C1survey, class))

# ---- Q5. Unusual values in Bday & month, cleaning, & medians
# Convert to numeric (if not already)
C1survey$bday <- as.numeric(C1survey$bday)
C1survey$bmonth <- as.numeric(C1survey$bmonth)

# Check distributions
table(C1survey$bday, useNA = "ifany")
table(C1survey$bmonth, useNA = "ifany")

# Assume valid bday = 1–31, valid bmonth = 1–12
# Replace invalid entries with NA
C1survey$bday[!(C1survey$bday %in% 1:31)] <- NA
C1survey$bmonth[!(C1survey$bmonth %in% 1:12)] <- NA

# Compute medians after cleaning
median_bday <- median(C1survey$bday, na.rm = TRUE)
median_bmonth <- median(C1survey$bmonth, na.rm = TRUE)

median_bday
median_bmonth

# ---- Q6. Creating new variable bseason, Cross-tabulate, & Adding margins
C1survey <- C1survey %>%
  mutate(bseason = case_when(
    bmonth %in% c(12, 1, 2) ~ "Winter",
    bmonth %in% c(3, 4, 5) ~ "Spring",
    bmonth %in% c(6, 7, 8) ~ "Summer",
    bmonth %in% c(9, 10, 11) ~ "Fall",
    TRUE ~ NA_character_
  ))

# Crosstab of bmonth vs season
tab <- table(C1survey$bmonth, C1survey$bseason)
tab

# Add margins (sum of columns)
addmargins(tab)

# ---- Q7. Favorite variable
# Create a crosstab of like_cats vs like_dogs
cat_dog_tab <- table(C1survey$like_cats, C1survey$like_dogs)

# Display the table
cat_dog_tab

# Calculate proportions for clearer interpretation
prop.table(cat_dog_tab)

# Most cat-lovers also like dogs (about 89%), while dog-liking is more common overall. Disliking both animals is rare (about 9%). This suggests a strong overlap in liking cats and dogs.


















