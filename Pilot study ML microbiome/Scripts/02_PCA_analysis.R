############################################################
# Script: PCA Analysis
# Purpose:
#   - Perform PCA on phylum-level microbiome data
#   - Export PCA scores, loadings, and PCA plot
############################################################

library(dplyr)
library(ggplot2)

# ------------------------------------------------
# 1. Load data
# ------------------------------------------------
my_data <- read.csv("data/full_data.csv")

# ------------------------------------------------
# 2. Select phylum-level variables for PCA
# ------------------------------------------------
phylum_data <- my_data %>%
  select(Firmicutes, Proteobacteria, Bacteroidetes, Fusobacteria)

# ------------------------------------------------
# 3. Run PCA
# ------------------------------------------------
pca_result <- prcomp(phylum_data, scale. = TRUE)

# ------------------------------------------------
# 4. Export PCA scores and loadings
# ------------------------------------------------
pca_scores <- as.data.frame(pca_result$x)
pca_loadings <- as.data.frame(pca_result$rotation)

write.csv(pca_scores, "outputs/PCA_scores.csv", row.names = FALSE)
write.csv(pca_loadings, "outputs/PCA_loadings.csv", row.names = FALSE)

# ------------------------------------------------
# 5. Create PCA plot
# ------------------------------------------------
pca_plot <- ggplot(pca_scores, aes(x = PC1, y = PC2)) +
  geom_point(size = 4) +
  theme_minimal() +
  ggtitle("PCA of Phylum-Level Microbiome Data")

ggsave("outputs/PCA_plot.png", pca_plot, width = 6, height = 4)

cat("\nPCA analysis completed. Scores, loadings, and plot exported.\n")

