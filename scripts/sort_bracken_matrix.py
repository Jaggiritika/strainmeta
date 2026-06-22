import pandas as pd

df = pd.read_csv("bracken_abundance_matrix.csv")

# sum abundance across all samples
df["Total"] = df.iloc[:, 1:].sum(axis=1)

# sort descending
df = df.sort_values("Total", ascending=False)

# remove helper column
df = df.drop(columns=["Total"])

df.to_csv("bracken_abundance_matrix_sorted.csv",
          index=False)
