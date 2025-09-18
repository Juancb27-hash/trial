# Create the data
placebo <- c(2, 3, 5)
low_dosage <- c(5, 4, 6)
high_dosage <- c(8, 9, 7)

data <- data.frame(
  response = c(placebo, low_dosage),
  Group = factor(rep(c("Placebo", "low_dosage"), each=3))
)
print(data)
# Create the boxplot
ggplot(data, aes(x=Group, y=response, fill=Group)) +
  geom_boxplot() +
  labs(title="Comparison of Symptom Severity Scores",
       x="Group",
       y="Symptom Severity Score") +
  theme_minimal() +
  scale_fill_manual(values=c("green", "red")) # You can choose the colors you prefer

t.test(low_dosage, placebo)





# Combine the data into a single vector and create a factor for the groups
response <- c(placebo, low_dosage, high_dosage)
group <- factor(c(rep("Placebo", length(placebo)),
                  rep("Low Dosage", length(low_dosage)),
                  rep("High Dosage", length(high_dosage))))

data=data.frame(response, group)

ggplot(data, aes(x = group, y = response, fill = group)) +  # Update aes for group
  geom_boxplot() +
  labs(title="Comparison of Symptom Severity Scores",
       x="Group",
       y="Symptom Severity Score") +
  theme_minimal() +
  scale_fill_manual(values=c("green", "red", "blue"))  # Update colors for 3 groups

# Perform one-way ANOVA
anova_result <- aov(response ~ group, data = data)  # Include data argument

# Display the summary of the ANOVA
summary(anova_result)
