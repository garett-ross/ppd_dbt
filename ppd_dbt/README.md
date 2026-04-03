# Land Registry ELT with dbt

## Price Paid Data
The land registry publishes the sale prices for all residential properties sold in England and Wales. I have used this in making purchase/don't purchase decisions. The data is big, and running queries on it on most platforms is quite time consuming. This project uses DuckDB to ingest and reshape it into a relational format.

## Project structure
pp-complete.csv is excluded from the git project, and is read by duckdb directly in the stg_ppd model. I would have liked to use the seed funcitonality of dbt but reading the data as a seed was waaaay too memory intensive. DuckDB is magic though, and can create the view in less than 30 seconds. The whole database is created in a few minutes.

The price paid data has a transaction reference (utr), price, date, and address columns. The transactions are treated as fact data, while address and location details are dimensions. Property type is also extracted to a dimension table. Relationship tests are specified in models/trnsformations/schema.yml

## Data quality and tests
Unexpected data quality issues in location strings caused soe difficulty getting the dim_address table to be distinct. (paon, saon, and postcode) ought to all be unique, but combine it with locality, town, district, and county and suddenly there are duplicates. The clean_field macro was introduced to make sure all location fields are standardised.
