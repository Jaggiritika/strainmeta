import pandas as pd
import glob

files = glob.glob("*_bracken_species.csv")

dfs = []

for f in files:
    df = pd.read_csv(f)
    dfs.append(df)

merged = dfs[0]

for df in dfs[1:]:
    merged = merged.merge(df,
                          on="Species",
                          how="outer")

merged = merged.fillna(0)

merged.to_csv("bracken_abundance_matrix.csv",
              index=False)
              