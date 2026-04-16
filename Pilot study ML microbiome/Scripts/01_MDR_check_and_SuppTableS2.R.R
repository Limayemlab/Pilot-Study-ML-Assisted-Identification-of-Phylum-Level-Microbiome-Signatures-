###############################################
# Script: MDR Check and Supplementary Table S2
# Purpose:
#   - Verify MDR variation
#   - Generate Supplementary Table S2
###############################################

library(dplyr)

# ------------------------------------------------
# 1. Load data
# ------------------------------------------------
my_data <- read.csv("data/full_data.csv")

# ------------------------------------------------
# 2. Extract MDR variable and check variation
# ------------------------------------------------
MDR <- my_data$MDR

cat("MDR distribution:\n")
print(table(MDR))

cat("\nVariance of MDR:\n")
print(var(MDR))

# ------------------------------------------------
# 3. Create Supplementary Table S2
# ------------------------------------------------
supp_table_s2 <- data.frame(
  Sample_ID = c("S1 (In)", "S2 (Ef)", "S3 (In)", "S4 (Ef)", "S5 (In)", "S6 (Ef)"),
  Treatment_Stage = c("Influent", "Effluent", "Influent", "Effluent", "Influent", "Effluent"),
  MDR_Status = MDR,
  Shannon = c(4.139, 2.817, 4.338, 2.242, 4.345, 2.912),
  Firmicutes = c(23.58, 16.68, 28.20, 7.94, 30.22, 3.41),
  Proteobacteria = c(46.92, 28.00, 38.56, 65.29, 38.93, 34.68),
  Bacteroidetes = c(19.54, 46.70, 18.86, 1.22, 13.15, 2.68),
  Fusobacteria = c(3.56, 0.00, 5.15, 0.00, 5.73, 0.00)
)

# ------------------------------------------------
# 4. Export Supplementary Table S2
# ------------------------------------------------
write.csv(supp_table_s2, "outputs/Supplementary_Table_S2.csv", row.names = FALSE)

cat("\nSupplementary Table S2 exported successfully.\n")


