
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


# ---------------------------------------------------------------------------
# Privacy controls (Ethics and Privacy Statement, Section 3.23)
# ---------------------------------------------------------------------------
import hashlib

# The salt is published in the repository, so the hashes are PSEUDONYMS, not
# anonymous values: they stop casual reading of raw IDs, but anyone holding the
# original dataset and this salt could re-create the mapping.
PSEUDONYM_SALT = "plp-capstone-olist-v1"


def pseudonymise_id(value):
    """Return a short, repeatable pseudonym for an identifier.

    The same input always gives the same output, so joins between tables
    (e.g. order_items.seller_id -> sellers.seller_id) still work.
    """
    if pd.isna(value):
        return value
    digest = hashlib.sha256(f"{PSEUDONYM_SALT}:{value}".encode()).hexdigest()
    return digest[:16]


def apply_privacy_controls(cleaned_data):
    """Pseudonymise or remove personal / sensitive fields before publishing.

    Actions
    -------
    * customer_unique_id and seller_id are replaced by pseudonyms in every
      table where they appear (consistently, so joins still work).
    * customer and seller ZIP-code prefixes are dropped (not needed; city and
      state are enough for the analysis).
    * the geolocation table (latitude / longitude) is removed entirely.
    * free-text review title and message are dropped; a has_comment flag is kept.

    Parameters:
        cleaned_data: dict of table name -> cleaned DataFrame.

    Returns:
        protected_data: new dict of DataFrames with the controls applied.
        privacy_log: DataFrame in the same format as the cleaning log.
    """
    protected = {name: df.copy() for name, df in cleaned_data.items()}
    log = []

    def record(dataset, operation, details, before, after):
        log.append({
            "dataset": dataset,
            "operation": operation,
            "details": details,
            "rows_before": before,
            "rows_after": after,
        })

    # 1. Pseudonymise identifiers wherever they appear
    for table, column in [
        ("customers", "customer_unique_id"),
        ("sellers", "seller_id"),
        ("order_items", "seller_id"),
    ]:
        if table in protected and column in protected[table].columns:
            df = protected[table]
            distinct = df[column].nunique()
            df[column] = df[column].map(pseudonymise_id)
            record(table, "Pseudonymisation",
                   f"{column}: {distinct} distinct values replaced by salted "
                   "SHA-256 pseudonyms (joins preserved)", len(df), len(df))

    # 2. Drop ZIP prefixes
    for table, column in [
        ("customers", "customer_zip_code_prefix"),
        ("sellers", "seller_zip_code_prefix"),
    ]:
        if table in protected and column in protected[table].columns:
            df = protected[table]
            protected[table] = df.drop(columns=[column])
            record(table, "Column removal",
                   f"{column} dropped: finer than needed; city/state suffice",
                   len(df), len(df))

    # 3. Remove the geolocation table (precise coordinates)
    if "geolocation" in protected:
        rows = len(protected["geolocation"])
        del protected["geolocation"]
        record("geolocation", "Table removal",
               "Latitude/longitude table not used in any analysis; "
               "excluded from CSV and SQLite outputs", rows, 0)

    # 4. Reviews: keep a comment flag, drop the free text
    if "reviews" in protected:
        df = protected["reviews"]
        text_cols = [c for c in ["review_comment_title", "review_comment_message"]
                     if c in df.columns]
        if text_cols:
            df["has_comment"] = df["review_comment_message"].notna().astype(int)
            protected["reviews"] = df.drop(columns=text_cols)
            record("reviews", "Column removal",
                   f"{text_cols} dropped: free text can contain names or "
                   "contact details; has_comment flag kept", len(df), len(df))

    return protected, pd.DataFrame(log)
