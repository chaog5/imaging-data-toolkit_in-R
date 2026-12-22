library(ggplot2)
library(readr)
library(dplyr)

df <- read_csv('data/simulated_data.csv')
#df |> slice_head(n=5)

get_individual_plot <- function(df_name, selected_cols) {
    if (!is.character(selected_cols) || length(selected_cols) == 0) {
        stop('Must select columns to plot', call.=FALSE)
    }
    if (!('time(min)' %in% selected_cols)) {
        stop('Must select the "time" column.')
    }

    for (col in selected_cols) {
        if (col != 'time(min)' && !startsWith(col, prefix='BLI')) {
            stop("Must select BLI columns.")
        }
    }

    time_col <- NULL
    col_M01 <- NULL
    col_M02 <- NULL
    col_M03 <- NULL

    for (col in selected_cols) {
        if (col == 'time(min)') {
            time_col <- col
        } else if (endsWith(col, suffix='01')) {
            col_M01 <- col
        } else if (endsWith(col, suffix='02')) {
            col_M02 <- col
        } else if (endsWith(col, suffix='03')) {
            col_M03 <- col
        } else {
            stop('Unknown Error.')
        }
    }

    individual_graph <- df_name |> 
        ggplot(aes(x = .data[[time_col]])) +
        geom_point(aes(y = .data[[col_M01]], color = "M01")) +
        geom_point(aes(y = .data[[col_M02]], color = "M02")) +
        geom_point(aes(y = .data[[col_M03]], color = "M03")) +
        geom_line(aes(y = .data[[col_M01]], color = "M01")) +
        geom_line(aes(y = .data[[col_M02]], color = "M02")) +
        geom_line(aes(y = .data[[col_M03]], color = "M03")) +
        labs(
            title='Individual Kinetic Curves',
            x='time(min)',
            y='BLI_log10',
            color='Mouse'
        ) +
        theme_classic()
    return (individual_graph)
}

print(get_individual_plot(df_name=df, selected_col=c('time(min)', 'BLI_M01', 'BLI_M02', 'BLI_M03')))