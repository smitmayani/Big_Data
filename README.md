# Stock Price Pipeline with Spark and Hive

A data pipeline that loads daily price files into Hive tables, builds features with PySpark and compares three Spark MLlib models with a simple baseline.

> **The data is made up.** A script generates 20 invented symbols, so anyone can run the project without a download. The scores show that the pipeline works. They say nothing about real markets.

```mermaid
flowchart LR
    A[Generated CSV files] --> B[Hive external table]
    B --> C[Cleaned view]
    C --> D[PySpark features]
    D --> E[MLlib models]
    E --> F[Comparison with baseline]
```

## What it does

1. **Load:** partitioned CSV files become a Hive external table, one partition per market.
2. **Clean:** SQL removes duplicates and rows without a price (20,050 raw rows become 19,970).
3. **Build features:** window functions calculate returns, moving averages, volatility and relative volume, using only current and past days.
4. **Predict:** linear regression, random forest and gradient boosting predict the next day's closing price.

## Results

| Model | MAE | RMSE | MAPE | Direction correct |
|---|---|---|---|---|
| Baseline: price stays the same | 1.405 | 2.524 | 1.343% | n/a |
| Linear regression | 1.406 | 2.526 | 1.343% | 50.3% |
| Random forest | 1.402 | 2.518 | 1.342% | 50.3% |
| Gradient boosting | 1.404 | 2.523 | 1.343% | 50.0% |

**No model meaningfully beats the baseline.** That is the correct outcome here: the generated prices follow a random walk, so there is no direction to learn. A large improvement would have pointed to a mistake, such as future data leaking into the features.

The baseline also shows why a low error alone proves little: "no change" is only 1.3% off on average without predicting anything.

## Run it

Needs Python 3.11 and Java 17.

```bash
pip install -r requirements.txt
python generate_sample_data.py
jupyter lab
```

Run `notebooks/01_data_processing.ipynb`, restart or close its kernel, then run `notebooks/02_price_prediction.ipynb`.

| Path | Purpose |
|---|---|
| `generate_sample_data.py` | Creates the sample data |
| `sql/` | Hive table definitions and exploration queries |
| `spark_session.py` | Starts Spark with a local Hive metastore |
| `notebooks/` | Data processing and price prediction, with saved results |

## Limitations

- Tested with Spark 3.5 in local mode and its built-in Hive support, not on a Hadoop cluster.
- The sample is small. It demonstrates the steps, not performance at scale.
- Model settings are not tuned.

## License

MIT
