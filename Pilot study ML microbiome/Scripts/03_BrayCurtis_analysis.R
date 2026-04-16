############################################################
# Script: Bray-Curtis Dissimilarity Analysis
# Purpose:
#   - Compute Bray-Curtis dissimilarity matrix
#   - Export matrix as CSV
############################################################

library(vegan)
library(dplyr)

# ------------------------------------------------
# 1. Load data
# ------------------------------------------------
my_data <- read.csv("data/full_data.csv")

# ------------------------------------------------
# 2. Select phylum-level variables
# ------------------------------------------------
phylum_data <- my_data %>%
  select(Firmicutes, Proteobacteria, Bacteroidetes, Fusobacteria)

# ------------------------------------------------
# 3. Compute Bray-Curtis dissimilarity
# ------------------------------------------------
bc_matrix <- vegdist(phylum_data, method = "bray")

# Convert to a full matrix
bc_full <- as.matrix(bc_matrix)

# ------------------------------------------------
# 4. Export Bray-Curtis matrix
# ------------------------------------------------
write.csv(bc_full, "outputs/BrayCurtis_matrix.csv", row.names = TRUE)

cat("\nBray-Curtis dissimilarity matrix exported successfully.\n")
