"""Start a local Spark session with a small Hive metastore inside the project."""
from pathlib import Path

from pyspark.sql import SparkSession

ROOT = Path(__file__).resolve().parent


def get_spark():
    work = ROOT / ".spark"
    work.mkdir(exist_ok=True)
    spark = (
        SparkSession.builder.master("local[4]")
        .appName("stock-pipeline")
        .config("spark.sql.warehouse.dir", str(work / "warehouse"))
        .config("spark.hadoop.javax.jdo.option.ConnectionURL",
                f"jdbc:derby:;databaseName={work / 'metastore'};create=true")
        .config("spark.sql.shuffle.partitions", "8")
        .config("spark.driver.extraJavaOptions", f'"-Dderby.system.home={work}"')
        .config("spark.ui.showConsoleProgress", "false")
        .enableHiveSupport()
        .getOrCreate()
    )
    spark.sparkContext.setLogLevel("ERROR")
    return spark


def sql_statements(name, **values):
    """Return the statements of a file in sql/, with ${name} placeholders filled in."""
    lines = (ROOT / "sql" / name).read_text().splitlines()
    text = "\n".join(l for l in lines if not l.strip().startswith("--"))
    for key, value in values.items():
        text = text.replace("${" + key + "}", str(value))
    return [s.strip() for s in text.split(";") if s.strip()]
