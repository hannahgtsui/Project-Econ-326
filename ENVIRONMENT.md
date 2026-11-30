# ECON 326 setup

Install Conda and open a terminal where `conda --version` works. On Windows, use Anaconda Prompt or a Conda-initialized shell. On macOS and Linux, use a Conda-initialized terminal.

From the repository root, create and activate the shared environment:

```sh
conda env create -f environment.yml
conda activate econ326
```

[The environment file](environment.yml) installs JupyterLab, R, IRkernel, and the R packages used by the notebook. Conda resolves packages for your platform, so exact package versions may vary.

## Open the notebook

With `econ326` active, run these commands from the repository root:

```sh
jupyter kernelspec list
jupyter lab "Econ 326 Project - Updated .ipynb"
```

The kernelspec list should include `ir`. Select the **R** kernel in JupyterLab. The space before `.ipynb` is part of the tracked filename. The notebook loads data using paths relative to the repository root.

## Verify the data inputs

Run this from the repository root with `econ326` active:

```sh
Rscript verify-data.R
```

[The verification script](verify-data.R) checks the six notebook inputs, including the worksheet and header choices, required columns, and CPI values for the two May dates. It also reads all Excel worksheets under `Econ326_Data/` and CSV files in the repository root and `Econ326_Data/`. The script does not run the notebook or write data.

The notebook computes HC1 robust standard errors using base R. See the [README](README.md) for how the notebook uses HC1 in the regression results and coefficient-equality test.
