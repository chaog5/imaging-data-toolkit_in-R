library(ggplot2)
library(readr)
library(dplyr)

df <- read_csv('data/simulated_data.csv')
df |> slice_head(n=5)

individual_graph <- df |> 
    ggplot(aes(x = `time(min)`)) +
    geom_point(aes(y = BLI_M01, color = "M01")) +
    geom_point(aes(y = BLI_M02, color = "M02")) +
    geom_point(aes(y = BLI_M03, color = "M03")) +
    geom_line(aes(y = BLI_M01, color = "M01")) +
    geom_line(aes(y = BLI_M02, color = "M02")) +
    geom_line(aes(y = BLI_M03, color = "M03")) +
    labs(
        title='Individual Kinetic Curves',
        x='time(min)',
        y='BLI_log10',
        color='Mouse'
    ) +
    theme_classic()

print(individual_graph)
