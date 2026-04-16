############################################################
# Script: Random Forest Model for MDR Prediction
# Purpose:
#   - Train Random Forest model using phylum-level data
#   - Predict MDR status
#   - Export variable importance and model summary
############################################################

library(randomForest)
library(dplyr)

# ------------------------------------------------
# 1. Load data
# ------------------------------------------------
my_data <- read.csv("data/full_data.csv")

# ------------------------------------------------
# 2. Select predictors and response
# ------------------------------------------------
predictors <- my_data %>%
  select(Firmicutes, Proteobacteria, Bacteroidetes, Fusobacteria)

response <- as.factor(my_data$MDR)

# ------------------------------------------------
# 3. Train Random Forest model
# ------------------------------------------------
set.seed(123)
rf_model <- randomForest(x = predictors, y = response, importance = TRUE)

# ------------------------------------------------
# 4. Export variable importance
# ------------------------------------------------
importance_df <- as.data.frame(importance(rf_model))
write.csv(importance_df, "outputs/RF_importance.csv", row.names = TRUE)

# ------------------------------------------------
# 5. Export model summary
# ------------------------------------------------
capture.output(rf_model, file = "outputs/RF_model_summary.txt")

cat("\nRandom Forest model completed. Importance and summary exported.\n")
