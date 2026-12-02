# E02 - Distributed Processing and Sentiment Analysis

## Experimental Configuration

- Run ID: 20261202_203601_868532
- Spark Version: 4.0.1
- Spark Master: local[2]
- Driver Memory: 512 MiB
- VADER Version: 3.3.2

## Data Processing

- Original Tweets: 10000
- Processed Tweets: 10000
- Corrected Dates: 3667
- Original Date Format: DD/MM/YYYY
- Daily Records: 2335
- Daily Attributes: 17
- Processed Partitions: 4
- Observed Python Workers: 2

## Computational Performance

- Recorded Execution Time:
  903.9650 seconds

- Spark Aggregation Time:
  51.9769 seconds

- Pandas Reference Aggregation Time:
  4.1637 seconds

- Storage Reduction:
  60.5772%

- Maximum Observed RAM Utilisation:
  82.30%

## Data Integrity

- Passed Checks: 67
- Total Checks: 67
- Aggregation Attribute Mismatches: 0

## Experimental Limitations

- Spark was executed on a single virtual machine.
- The dataset is relatively small.
- Spark and Pandas input conditions were different.
- Execution times do not constitute a controlled benchmark.
- Memory measurements are system-level snapshots,
  not continuous peak-memory measurements.
- VADER uses a general-purpose sentiment lexicon.
- Predictive usefulness must be evaluated separately.
- Recorded execution time excludes unmeasured activities.

## Output Datasets

HDFS:
hdfs://localhost:9000/ca2_analytics/experiments/20261202_203601_868532/processed/sentiment/daily/1796245878601210583

Local:
/home/adriana/CA2_BigData_Analytics/data/processed/sentiment/20261202_203601_868532/daily_sentiment.csv

## Next Experiment

E03 - MySQL vs. MongoDB YCSB Benchmark

## Status

Success
