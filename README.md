# Imaging_data-toolkit_in-R
An R toolkit for processing bioluminescence imaging (BLI) data stored in CSV format, performing logarithmic transformations (`log10` or natural log `ln`), and calculating row-wise summary statistics (mean and SEM)[cite: 1, 2].

This is the R version of my [imaging-data-toolkit](https://github.com/chaog5/imaging-data-toolkit) repository in Python. While the Python version uses an object-oriented programming (OOP) approach, this R implementation takes a functional approach to accomplish the same task.

## Repository Structure

```text
IMAGING-DATA-TOOLKIT_IN-R/
├── data/
│   ├── df_processed.csv
│   └── simulated_data.csv
├── examples/
│   └── data_processing_example.ipynb
├── results/
├── ImagingDataProcessorR.R
├── LICENSE
└── README.md
```

## Prerequisites

Make sure you have R installed along with the required packages:
- `dplyr`
- `readr`

You can install them in R using:

```r
install.packages(c("dplyr", "readr"))
```

## Functions

### `get_data_frame(df_name, use_log10 = TRUE, use_ln = FALSE)`
Reads a CSV file and transforms all columns starting with `BLI`.

- **`df_name`**: Path or name of the input CSV file (automatically appends `.csv` if omitted).
- **`use_log10`**: If `TRUE`, casts `BLI` columns to numeric, applies a base-10 logarithm (`log10`), and computes `mean_log10` and `sem_log10` across `BLI` columns for each row (default: `TRUE`).
- **`use_ln`**: If `TRUE`, casts `BLI` columns to numeric, applies a natural logarithm (`log`), and computes `mean_ln` and `sem_ln` across `BLI` columns for each row (default: `FALSE`).[cite: 2]

> **Note:** `use_log10` and `use_ln` cannot both be `TRUE` at the same time[cite: 2].

### `save_df(df, file_name)`
Writes a data frame to a CSV file[cite: 2].

- **`df`**: The R data frame to save (throws an error if the input is not a data frame).
- **`file_name`**: Output file path or name (automatically appends `.csv` if omitted).[cite: 2]

## Examples

For a step-by-step walkthrough, check out the Jupyter notebook in [`examples/data_processing_example.ipynb`](examples/data_processing_example.ipynb)[cite: 1].

## License

This project is licensed under the terms specified in the [LICENSE](LICENSE) file

## Author
Chao Gao, PhD (in chemistry)
[![GitHub](https://img.shields.io/badge/GitHub-@chaog5-blue?style=flat&logo=github)](https://github.com/chaog5)