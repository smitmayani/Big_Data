"""Create a small, made-up stock price data set for the pipeline.

Every symbol and price is invented. Prices follow a random walk whose volatility
changes slowly over time. A few duplicate and incomplete rows are added on
purpose, so the cleaning step has something to do.
"""
from pathlib import Path

import numpy as np
import pandas as pd

MARKETS = {"demo_a": 10, "demo_b": 10}
DAYS = 1000
OUT = Path(__file__).parent / "data" / "raw"

rng = np.random.default_rng(42)
dates = pd.bdate_range("2020-01-01", periods=DAYS)
number = 0

for market, n_symbols in MARKETS.items():
    frames = []
    for _ in range(n_symbols):
        number += 1
        log_vol = np.zeros(DAYS)
        for t in range(1, DAYS):
            log_vol[t] = 0.97 * log_vol[t - 1] + rng.normal(0, 0.12)
        vol = 0.015 * np.exp(log_vol)
        close = rng.uniform(20, 200) * np.exp(np.cumsum(rng.normal(0, vol)))
        open_ = np.r_[close[0], close[:-1]] * np.exp(rng.normal(0, vol / 4))
        frames.append(pd.DataFrame({
            "symbol": f"DEMO{number:02d}",
            "trade_date": dates.strftime("%Y-%m-%d"),
            "open": open_,
            "high": np.maximum(open_, close) * (1 + np.abs(rng.normal(0, vol / 2))),
            "low": np.minimum(open_, close) * (1 - np.abs(rng.normal(0, vol / 2))),
            "close": close,
            "volume": (1e6 * np.exp(rng.normal(0, 0.3, DAYS)) * vol / 0.015).astype(int),
        }))
    df = pd.concat(frames, ignore_index=True).round(4)
    df = pd.concat([df, df.sample(25, random_state=1)], ignore_index=True)  # duplicates
    df.loc[df.sample(15, random_state=2).index, "close"] = np.nan           # missing prices
    folder = OUT / f"market={market}"
    folder.mkdir(parents=True, exist_ok=True)
    df.to_csv(folder / "prices.csv", index=False)
    print(f"{folder.name}: {len(df):,} rows")
