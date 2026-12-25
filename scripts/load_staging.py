from pathlib import Path
from getpass import getpass
import sys
import psycopg
from psycopg import sql

folder_path = Path(__file__).resolve().parents[1] / "data" / "raw"

table_names = [
    "campaign_desc",
    "campaign_table",
    "causal_data",
    "coupon",
    "coupon_redempt",
    "hh_demographic",
    "product",
    "transaction_data"
]

selected_tables = sys.argv[1:] or table_names

with psycopg.connect(
    host="localhost",
    port=5432,
    dbname="grocery_retail",
    user="postgres",
    password=getpass("PostgreSQL password: ")
) as conn:

    with conn.cursor() as cur:

        for table_name in selected_tables:
            if table_name not in table_names:
                raise ValueError(f"Unknown table: {table_name}")

            file_path = folder_path / f"{table_name}.csv"
            table = sql.Identifier("staging", table_name)

            cur.execute(
                sql.SQL("SELECT EXISTS (SELECT 1 FROM {})")
                .format(table)
            )

            if cur.fetchone()[0]:
                raise ValueError(f"Table {table_name} is not empty")

            query = sql.SQL(
                "COPY {} FROM STDIN WITH (FORMAT CSV, HEADER TRUE)"
            ).format(table)

            print(f"Loading {table_name}...")

            with file_path.open("rb") as file:
                with cur.copy(query) as copy:
                    while block := file.read(1024 * 1024):
                        copy.write(block)

            print(f"{table_name}: loaded")

print("Import completed successfully")