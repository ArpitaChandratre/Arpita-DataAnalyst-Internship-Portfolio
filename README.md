# Indian Agriculture & Crop Production Analytics

**A data analytics project to explore Indian crop production, agricultural area, seasonal patterns, and district-wise performance using Python, Excel, SQL, and Power BI.**

---

## Table of Contents

1. [Overview](#overview)
2. [Problem Statement](#problem-statement)
3. [Dataset](#dataset)
4. [Tools and Technologies](#tools-and-technologies)
5. [Methodology](#methodology)
6. [Key Insights](#key-insights)
7. [Dashboard Explanation](#dashboard-explanation)
8. [How to Run This Project](#how-to-run-this-project)
9. [Results and Conclusion](#results-and-conclusion)
10. [Future Work](#future-work)
11. [Author and Contact](#author-and-contact)

---

<a id="overview"></a>
## 1. Overview

This project analyzes Indian agriculture and crop production data to understand how crop production varies across states, districts, crops, seasons, and years.

The project uses data cleaning, exploratory data analysis (EDA), statistical analysis, SQL queries, Excel analysis, and Power BI visualizations to generate meaningful insights.

<a id="problem-statement"></a>
## 2. Problem Statement

Agricultural data contains information about different crops, cultivated areas, production levels, seasons, and geographical regions.

However, understanding this data can be difficult without proper analysis.

The main objective of this project is to:

- Analyze crop production across India.
- Identify top-performing crops and districts.
- Compare agricultural production across seasons.
- Study production trends over the years.
- Understand the relationship between cultivated area and production.
- Present findings through clear visualizations and dashboards.

<a id="dataset"></a>
## 3. Dataset

The project uses an Indian agriculture and crop production dataset.

**Dataset period:** 1997–2015

**Important columns:**

| Column | Description |
|---|---|
| State_Name | Name of the state |
| District_Name | Name of the district |
| Crop_Year | Year of crop production |
| Season | Agricultural season |
| Crop | Name of the crop |
| Area | Cultivated area |
| Production | Crop production quantity |

**Data quality:** The original dataset contains missing values in the Production column. Data inspection and cleaning were performed before analysis.

**Dataset source:** [Add the original dataset source link here.]

<a id="tools-and-technologies"></a>
## 4. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Python | Data analysis and processing |
| Jupyter Notebook | Writing and executing analysis |
| Pandas | Data cleaning and manipulation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualizations |
| Excel | Data analysis, Pivot Tables, and charts |
| SQL / PostgreSQL | Data querying and aggregation |
| Power BI | Interactive dashboard development |
| VS Code | Project organization and Git operations |
| Git and GitHub | Version control and project hosting |

<a id="methodology"></a>
## 5. Methodology

The project follows these simple steps:

1. **Data Collection:** Load the Indian agriculture dataset.
2. **Data Inspection:** Check rows, columns, data types, and missing values.
3. **Data Cleaning:** Handle missing values and prepare the dataset for analysis.
4. **Descriptive Statistics:** Calculate important statistical measures.
5. **Exploratory Data Analysis:** Analyze crop, state, district, season, and year-wise patterns.
6. **Visualization:** Create charts to understand production distribution and trends.
7. **SQL Analysis:** Use queries to summarize and compare agricultural data.
8. **Dashboard Development:** Present important KPIs and visual insights using Power BI.
9. **Interpretation:** Explain the findings and their possible business significance.

<a id="key-insights"></a>
## 6. Key Insights

The analysis explores the following areas:

- Top crops based on total production.
- Top 10 districts based on production.
- State-wise crop production comparison.
- Seasonal crop production patterns.
- Year-wise production trends.
- Relationship between cultivated area and production.
- Distribution of crop production.

**Important finding:** In the project's crop-wise production analysis, Coconut ranked first by total production.

Other findings should be updated using the final verified outputs from the notebooks and dashboard.

<a id="dashboard-explanation"></a>
## 7. Dashboard Explanation

The Power BI dashboard presents the agriculture analysis in an interactive format.

It helps users:

- View overall production and cultivated area KPIs.
- Compare production across crops and states.
- Identify high-production districts.
- Understand seasonal patterns.
- Explore year-wise production trends.
- Filter information using available slicers.

The dashboard makes it easier to explore agricultural data and understand important patterns.

<a id="how-to-run-this-project"></a>
## 8. How to Run This Project

Follow these steps to run the project on your computer.

**Step 1: Clone the repository**

```bash
git clone https://github.com/YOUR-USERNAME/Arpita-DataAnalyst-Internship-Portfolio.git
```

**Step 2: Open the project folder in VS Code**

Open the `Indian_Agriculture_Analytics` folder.

**Step 3: Install the required Python libraries**

```bash
pip install pandas numpy matplotlib seaborn jupyter openpyxl
```

**Step 4: Open Jupyter Notebook**

```bash
jupyter notebook
```

**Step 5: Run the notebooks**

Run the notebooks in sequence:

1. `01_dataset_inspection.ipynb`
2. `02_data_cleaning.ipynb`
3. `03_descriptive_statistics.ipynb`
4. `04_univariate_analysis.ipynb`
5. `05_multivariate_analysis.ipynb`

Make sure the original dataset is available in the correct `data/raw` folder before running the notebooks.

<a id="results-and-conclusion"></a>
## 9. Results and Conclusion

This project demonstrates how data analytics techniques can be used to explore Indian agricultural production data.

Through Python, Excel, SQL, and Power BI, the project examines crop production, cultivated area, seasonal patterns, district performance, and production trends.

The analysis helps identify important agricultural patterns and presents the findings through visualizations and an interactive dashboard.

<a id="future-work"></a>
## 10. Future Work

Possible improvements include:

- Add more recent agricultural datasets.
- Perform deeper statistical analysis.
- Explore crop production forecasting.
- Include weather and rainfall information.
- Improve dashboard interactivity.
- Develop predictive analytics models.

<a id="author-and-contact"></a>
## 11. Author and Contact

**Author:** Arpita Vinayak Chandratre

**Education:** B.Tech in Information Technology

**Area of Interest:** Data Analytics

- **GitHub:** [[Add your GitHub profile link](https://github.com/ArpitaChandratre/Arpita-DataAnalyst-Internship-Portfolio.git)]
- **LinkedIn:** [[Add your LinkedIn profile link](https://www.linkedin.com/in/arpita-chandratre-0131ab273/)]
- **Email:** [Add your professional email addres](arpitachandratre@gmail.com)

---

*Thank you for visiting my project!*
