DROP TABLE IF EXISTS logs_v2;

CREATE EXTERNAL TABLE IF NOT EXISTS logs_v2 (
    log_id INT,
    transaction_id INT,
    category STRING,
    comment STRING,
    log_timestamp TIMESTAMP
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';'
LINES TERMINATED BY '\n'
STORED AS TEXTFILE
LOCATION 's3a://hse-cloud-storage/data/logs_v2'
TBLPROPERTIES (
    "skip.header.line.count"="1"
);
