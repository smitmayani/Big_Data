# Big_Data


# Stock Market Big Data Analytics Pipeline: Stock Price Prediction

This repository contains the code and documentation for an end-to-end Big Data analytics pipeline focused on predicting stock market prices. The project leverages a suite of big data technologies including Hadoop HDFS, Apache Hive, Apache Spark (with PySpark), and Spark MLlib to process, analyze, and build predictive models on large-scale historical financial datasets.

## Project Overview

This project addresses the challenge of predicting future stock prices by extracting actionable insights from voluminous and complex financial data. It demonstrates a complete workflow, from raw data ingestion and warehousing to advanced analytics, feature engineering, and the development and evaluation of various machine learning models for stock price prediction. The ultimate goal is to provide data-driven insights that can inform trading strategies, risk management, and portfolio optimization.

## Technologies Used

* **Hadoop HDFS (3.3.6):** Distributed file system for scalable and fault-tolerant data storage.
* **Apache Hive (3.1.3):** Data warehousing solution for structuring, querying, and managing large datasets stored in HDFS.
* **Apache Spark (3.5.0) / PySpark (3.9):** High-performance distributed processing engine used for complex data transformations, advanced analytics, and machine learning model training.
* **Jupyter Notebooks:** For interactive development, experimentation, and documenting the analytical workflow.
* **Beeline:** Hive command-line client for executing HiveQL scripts.
* **Docker (24.0.5):** (Potentially used for containerizing the development environment, as suggested in the project documentation, to ensure reproducibility and ease of setup).

## Project Structure

* `Hive Table Creation and Schema Definition.sql`: Contains SQL scripts to set up the `stock_market` database in Hive, define the `all_stocks` external table with market partitioning, and create the `cleaned_stocks` view with calculated `daily_return`.
* `HiveQL for Exploratory Analysis.sql`: Provides HiveQL queries for performing basic exploratory data analysis, such as deriving market-level statistics and identifying top-performing stocks.
* `Data Processing with Spark.ipynb`: A PySpark Jupyter notebook that demonstrates loading cleaned data from Hive, performing extensive feature engineering (e.g., calculating various moving averages, rolling volatility, and other financial indicators), and saving the enriched dataset back to Hive.
* `ML_Algorithum.ipynb`: A PySpark Jupyter notebook encapsulating the machine learning pipeline. This includes data preparation, splitting into training and testing sets (with time series considerations), training multiple regression models (Linear Regression, Random Forest, SVR, Gradient Boosting, MLP), and evaluating their performance using metrics like MAPE, RMSE, MBE, and R-squared, along with TimeSeriesSplit cross-validation.
* `System_Architecture.txt`: Outlines the layered architecture of the Big Data pipeline, illustrating the flow from deployment and storage to processing and querying components.


## Setup and Running the Project

To set up and run this project, you will need a configured Hadoop, Hive, and Spark environment.

1.  **Environment Setup:**
    * Ensure Hadoop HDFS is running.
    * Start Hive Metastore and HiveServer2:
        ```bash
        hive --service metastore &
        hiveserver2 &
        ```
    * (Optional: If you use Docker for your environment, follow your `docker-compose.yml` or setup instructions to spin up the services.)
2.  **Data Ingestion:**
    * Place your 15GB historical stock market dataset (expected as CSV files) into the `/stock_data/` directory in HDFS. Ensure the data is organized into subdirectories corresponding to your defined market partitions (e.g., `/stock_data/forbes2000/`, `/stock_data/nasdaq/`, `/stock_data/nyse/`, `/stock_data/sp500/`).
3.  **Hive Table and View Creation:**
    * Connect to Hive via Beeline:
        ```bash
        beeline -u jdbc:hive2://localhost:10000 -n hadoop
        ```
    * Execute the SQL commands found in `Hive Table Creation and Schema Definition.sql` to establish the `stock_market` database, the `all_stocks` external table, and the `cleaned_stocks` view.
4.  **Data Processing and Feature Engineering (Spark):**
    * Open `Data Processing with Spark.ipynb` in your Jupyter environment.
    * Verify your Spark session is correctly configured to connect to the Hive metastore.
    * Run all cells in the notebook to perform data processing, feature engineering, and persist the `processed_stocks` table back into Hive.
5.  **Machine Learning Model Training and Evaluation (Spark MLlib):**
    * Open `ML_Algorithum.ipynb` in your Jupyter environment.
    * Execute all cells to load the processed data, train various machine learning models, and evaluate their predictive performance for stock prices.

## Results and Insights

This project delivers the following key outcomes and insights:

* **Comprehensive Data Management:** Demonstrates effective handling of large-scale financial data using Hadoop HDFS and Apache Hive for structured storage and efficient querying.
* **Enriched Financial Features:** Successfully engineers new predictive features (e.g., moving averages, volatility) from raw stock data using Spark's powerful analytical capabilities.
* **Predictive Model Development:** Trains and evaluates multiple machine learning regression models for stock price prediction, providing a quantitative basis for forecasting.
* **Actionable Insights for Decision-Making:** The generated models and exploratory analyses offer valuable insights for:
    * **Algorithmic Trading:** Predictive signals can be used to inform automated trading strategies.
    * **Risk Reduction:** Understanding volatility and potential market trends aids in proactive risk management.
* **Performance Comparison:** Provides an understanding of the performance trade-offs between HiveQL and Spark for various data operations.

## Contributing

Contributions are welcome! Please feel free to fork the repository, make improvements, and submit pull requests.

## License

This project is licensed under the MIT License.
```
