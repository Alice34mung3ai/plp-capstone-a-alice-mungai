
import pandas as pd


def clean_dataframe(
    df,
    dataset_name,
    date_columns=None,
    duplicate_subset=None,
    invalid_numeric_rules=None
):
    """
    Clean a DataFrame and return the cleaned data
    together with a log of cleaning operations.

    Parameters:
        df: Input pandas DataFrame.
        dataset_name: Name of the dataset.
        date_columns: Columns to convert to datetime.
        duplicate_subset: Columns used to identify duplicates.
        invalid_numeric_rules: Dictionary of numeric columns
            and invalid-value conditions.

    Returns:
        cleaned_df: Cleaned DataFrame.
        cleaning_log: DataFrame recording cleaning actions.
    """

    cleaned_df = df.copy()
    log = []

    # Record initial dataset information
    initial_rows = len(cleaned_df)
    initial_columns = len(cleaned_df.columns)

    log.append({
        "dataset": dataset_name,
        "operation": "Initial inspection",
        "details": "Recorded original dataset dimensions",
        "rows_before": initial_rows,
        "rows_after": initial_rows
    })

    # Remove duplicate records
    rows_before = len(cleaned_df)

    duplicate_count = cleaned_df.duplicated(
        subset=duplicate_subset
    ).sum()

    cleaned_df = cleaned_df.drop_duplicates(
        subset=duplicate_subset
    )

    log.append({
        "dataset": dataset_name,
        "operation": "Duplicate removal",
        "details": f"Removed {duplicate_count} duplicate rows",
        "rows_before": rows_before,
        "rows_after": len(cleaned_df)
    })

    # Convert specified columns to datetime
    if date_columns:
        for column in date_columns:
            if column in cleaned_df.columns:
                original_non_null = cleaned_df[column].notna().sum()

                cleaned_df[column] = pd.to_datetime(
                    cleaned_df[column],
                    errors="coerce"
                )

                conversion_failures = (
                    original_non_null
                    - cleaned_df[column].notna().sum()
                )

                log.append({
                    "dataset": dataset_name,
                    "operation": "Date conversion",
                    "details": (
                        f"{column}: converted to datetime; "
                        f"{conversion_failures} conversion failures"
                    ),
                    "rows_before": len(cleaned_df),
                    "rows_after": len(cleaned_df)
                })

    # Handle invalid numeric values
    if invalid_numeric_rules:
        for column, rule in invalid_numeric_rules.items():
            if column in cleaned_df.columns:
                invalid_count = rule(cleaned_df[column]).sum()

                cleaned_df.loc[
                    rule(cleaned_df[column]),
                    column
                ] = pd.NA

                log.append({
                    "dataset": dataset_name,
                    "operation": "Invalid value handling",
                    "details": (
                        f"{column}: replaced {invalid_count} "
                        "invalid values with missing values"
                    ),
                    "rows_before": len(cleaned_df),
                    "rows_after": len(cleaned_df)
                })

    # Record final dataset information
    log.append({
        "dataset": dataset_name,
        "operation": "Final inspection",
        "details": (
            f"Final dimensions: {len(cleaned_df)} rows "
            f"and {len(cleaned_df.columns)} columns"
        ),
        "rows_before": initial_rows,
        "rows_after": len(cleaned_df)
    })

    cleaning_log = pd.DataFrame(log)

    return cleaned_df, cleaning_log
