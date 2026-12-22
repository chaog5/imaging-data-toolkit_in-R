library(ggplot2)
library(readr)
library(dplyr)

df_simulated <- read_csv('data/simulated_data.csv')
df_processed <- read_csv('data/df_processed.csv')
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

get_avg_err_plot <- function(df_name, selected_col) {
    if (!is.character(selected_col) || length(selected_col) == 0) {
        stop('Must select columns to plot.')
    }
    required_cols <- c('time(min)', 'mean_log10', 'sem_log10')
    if (!all(required_cols %in% selected_col) || length(selected_col) != 3) {
        stop('Must select "time(min)", "mean_log10", and "sem_log10" only.', call.=FALSE)
    }

    time_col <- NULL
    mean_col <- NULL
    sem_col <- NULL
    for (col in selected_col) {
        if (col == 'time(min)') {
            time_col <- col
        } else if (startsWith(col, prefix='mean')) {
            mean_col <- col
        } else if (startsWith(col, prefix='sem')) {
            sem_col <- col
        } else{
            stop('Unknown Error.', call.=FALSE)
        }
    }

    df_err <- df_name |>
        mutate(
            .ymin=.data[[mean_col]] - .data[[sem_col]],
            .ymax=.data[[mean_col]] + .data[[sem_col]]
        )

    avg_plot <- df_err |>
        ggplot() +
        aes(x=.data[[time_col]], y=.data[[mean_col]]) +
        geom_line() +
        geom_point() +
        geom_errorbar(
            aes(ymin=.data[['.ymin']],
                ymax=.data[['.ymax']]),
                width=0.2
                )
    return (avg_plot)
}

#print(get_individual_plot(df_name=df_simulated, selected_col=c('time(min)', 'BLI_M01', 'BLI_M02', 'BLI_M03')))
print(get_avg_err_plot(df_name=df_processed, selected_col=c('time(min)', 'mean_log10', 'sem_log10')))