# Insurance-Risk-AI-Model
This project explores the evolution of insurance pricing by comparing industry-standard GLMs (Generalized Linear Models) against a modern Random Forest AI/ML model. Using the insuranceData dataset (60k+ policies), I developed a dual-model system to identify where traditional math fails to capture complex risk patterns.
This project explores the gap between traditional actuarial science and modern machine learning. Using a dataset of 60,000+ records, I performed a comparative analysis between a Poisson-Gamma GLM (the industry-standard "math") and a Random Forest ML model (the "AI"). While the GLM relies on linear formulas, the Random Forest AI acts as a digital detective, using an ensemble of 100 decision trees to uncover non-linear interaction effects that standard formulas often miss. The project culminates in a Test Driver experiment, where both models price a specific high-risk profile. The result reveals a clear Price Gap, demonstrating how AI/ML can identify hidden risks and prevent "Adverse Selection" by providing more accurate, data-driven premiums than traditional statistical models alone.
# How to Run
How to Run the Model
To replicate these results and see the AI vs. Math comparison for yourself, follow these steps:

Install R and RStudio: Make sure you have the latest version of R installed.

Install Required Packages: Open your R console and run:

R
install.packages(c("insuranceData", "randomForest", "tidyverse"))
Run the Script: Copy the script from this repository and run it.

Check the Console: The script will automatically train both models and print a "Bottom Line" comparison for the Test Driver.
