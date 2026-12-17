library(dplyr)
library(readr)


get_data_frame <- function(df_name, use_log10=TRUE, use_ln=FALSE) {
    if (!endsWith(df_name, suffix='.csv')) {
        df_name <- paste0(df_name, '.csv')
    }
    df = read_csv(df_name)

    if (use_log10 && use_ln){
        stop('Choose either log10 or log.', call.=FALSE)
    } else if (use_log10) {
        df <- df |>
        mutate(across(.cols=starts_with('BLI'), .fns=as.numeric)) |>   # cast the data type to float for BLI columns
        mutate(across(.cols=starts_with('BLI'), .fns=log10)) |>   # take log10 for each BLI data point in each BLI columns
        mutate(mean_log10 = rowMeans(pick(starts_with('BLI')), na.rm = TRUE)) |> # calculate the mean of BLI at each time point (across cols)
        mutate(sem_log10 = apply(
            pick(starts_with('BLI')),
            MARGIN=1,
            FUN=function(x){
                sd(x, na.rm=TRUE) / sqrt(sum(!is.na(x)))
            })
        ) # calculate the SEM of BLI at each time point (across cols)
    } else if (use_ln) {
        df <- df |>
        mutate(across(.cols=starts_with('BLI'), .fns=as.numeric)) |>
        mutate(across(.cols=starts_with('BLI'), .fns=log)) |>
        mutate(mean_ln = rowMeans(pick(starts_with('BLI')), na.rm=TRUE)) |>
        mutate(sem_ln = apply(
            pick(starts_with('BLI')),
            MARGIN=1,
            FUN=function(x) {
                sd(x, na.rm=TRUE) / sqrt(sum(!is.na(x)))
            }
        ))
    } else {
        warning('Unknown error...', call.=FALSE)
    }
    return(df)
}

save_df <- function(df, file_name) {
    if (!is.data.frame(df)) {
        stop('Must give a data frame to save.')
    }

    if (!endsWith(file_name, suffix='.csv')) {
        file_name <- paste0(file_name, '.csv')
    }

    return (
        write_csv(df, file_name)
    )
}

if (sys.nframe() == 0) {
    df_processed(df_name=DataFrame.csv)
    df_processed |> slice_head(n=5)
}