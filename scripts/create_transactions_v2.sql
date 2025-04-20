DROP TABLE IF EXISTS transactions_v2;

CREATE EXTERNAL TABLE IF NOT EXISTS transactions_v2 (
    transaction_id INT,
    user_id INT,
    amount DOUBLE,
    currency STRING,
    transaction_date TIMESTAMP,
    is_fraud INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
STORED AS TEXTFILE
LOCATION 's3a://hse-cloud-storage/data/transactions_v2'
TBLPROPERTIES (
    "skip.header.line.count"="1"
);
