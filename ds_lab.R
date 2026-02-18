 #Install packages if you don't have them yet
 install.packages(c("tidyverse", "palmerpenguins", "skimr"))

 #Load the libraries
library(tidyverse)
library(palmerpenguins)
library(skimr)

 #Load the dataset
data("penguins")

head(penguins)

glimpse(penguins)

skim(penguins)

penguins %>%
  count(species, island, name = "total_count") %>%
  arrange(desc(total_count))

penguins_clean <- penguins %>% drop_na()

theme_set(theme_minimal())

ggplot(penguins_clean, aes(x = bill_length_mm, y = bill_depth_mm, color = species, shape = species)) +
  geom_point(size = 3, alpha = 0.8) +
  labs(
    title = "Bill Depth vs. Bill Length",
    subtitle = "Distinct clusters appear for each penguin species",
    x = "Bill Length (mm)",
    y = "Bill Depth (mm)",
    color = "Species",
    shape = "Species"
  ) +
  scale_color_brewer(palette = "Set1")

ggplot(penguins_clean, aes(x = species, y = body_mass_g, fill = species)) +
  geom_boxplot(alpha = 0.7, outlier.color = "red", outlier.shape = 1) +
  labs(
    title = "Body Mass Distribution by Species",
    x = "Penguin Species",
    y = "Body Mass (g)"
  ) +
  scale_fill_brewer(palette = "Set2") +
  theme(legend.position = "none") # Hide legend since x-axis already shows species

ggplot(penguins_clean, aes(x = flipper_length_mm, fill = species)) +
  geom_histogram(alpha = 0.5, position = "identity", bins = 30) +
  labs(
    title = "Distribution of Flipper Lengths",
    x = "Flipper Length (mm)",
    y = "Frequency",
    fill = "Species"
  ) +
  scale_fill_manual(values = c("darkorange", "purple", "cyan4"))