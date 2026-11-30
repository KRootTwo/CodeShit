cat << 'EOF' > Assignment_5_pandas.ipynb
{
 "cells": [
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "# Data Science Workshop 1 (CSE 2195)\n",
    "## Assignment 5: Pandas"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "import pandas as pd\n",
    "import numpy as np"
   ]
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q1.\n",
    "Consider the following Series:\n",
    "```python\n",
    "import pandas as pd\n",
    "import numpy as np\n",
    "\n",
    "S = pd.Series(\n",
    "    [12, 15, np.nan, 18, 15, 20, np.nan, 12, 25],\n",
    "    index=['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i']\n",
    ")\n",
    "```\n",
    "Write a program to identify all elements whose values are greater than the mean of the non-missing observations and whose corresponding index labels occur before the first occurrence of the maximum value. Your program must work correctly even if the order of the index labels is changed."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q2.\n",
    "Construct a Pandas Series from the following data:\n",
    "```python\n",
    "data = {\n",
    "    'Math': 85,\n",
    "    'Physics': 92,\n",
    "    'Chemistry': 78,\n",
    "    'Biology': 92,\n",
    "    'Statistics': 85\n",
    "}\n",
    "```\n",
    "Write a program to:\n",
    "- **(a)** Find the subjects having the same marks.\n",
    "- **(b)** Identify the second-highest distinct mark.\n",
    "- **(c)** Return all subjects whose marks are greater than the median.\n",
    "- **(d)** Create a new Series containing the rank of each subject, assigning the same rank to equal marks."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q3.\n",
    "Consider:\n",
    "```python\n",
    "S = pd.Series([4, 7, 4, 9, 7, 12, 4, 9, 15, 7])\n",
    "```\n",
    "Without converting the Series into a list or using Python loops, write a program to identify the values that occur exactly twice and return their original positions and index labels. Explain how your solution handles repeated values."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q4.\n",
    "A Series contains daily temperature observations, but some observations are missing:\n",
    "```python\n",
    "temperature = pd.Series([28, 30, np.nan, 32, 31, np.nan, 35, 34, 33, np.nan])\n",
    "```\n",
    "Write a program to replace each missing observation with the mean of its nearest available preceding and succeeding observations. If either neighbour does not exist, use the available neighbour. The solution must not use interpolation or a loop."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q5.\n",
    "Consider the following nested dictionary:\n",
    "```python\n",
    "data = {\n",
    "    'Student1': {'Math': 85, 'Physics': 90, 'Chemistry': 80},\n",
    "    'Student2': {'Math': 78, 'Physics': 88},\n",
    "    'Student3': {'Math': 92, 'Chemistry': 89},\n",
    "    'Student4': {'Physics': 75, 'Chemistry': 95}\n",
    "}\n",
    "```\n",
    "Construct a DataFrame from this dictionary. Then:\n",
    "- **(a)** Calculate the average marks of each student using available observations only.\n",
    "- **(b)** Identify the student with the highest average.\n",
    "- **(c)** Identify the subject with the highest average performance.\n",
    "- **(d)** Find students who have scored above the subject-wise average in every subject for which their marks are available.\n",
    "- **(e)** Explain why missing observations must not automatically be replaced with zero in this problem."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q6.\n",
    "A dictionary contains the following information:\n",
    "```python\n",
    "employees = {\n",
    "    'E101': {'Department': 'IT', 'Salary': 55000, 'Experience': 4},\n",
    "    'E102': {'Department': 'HR', 'Salary': 48000, 'Experience': 6},\n",
    "    'E103': {'Department': 'IT', 'Salary': 72000, 'Experience': 8},\n",
    "    'E104': {'Department': 'Finance', 'Salary': 65000, 'Experience': 5},\n",
    "    'E105': {'Department': 'HR', 'Salary': 52000, 'Experience': 3}\n",
    "}\n",
    "```\n",
    "Convert the dictionary into a DataFrame and create a new column called `Salary_per_Experience`. Identify the employee who has the highest salary-to-experience ratio within their respective department. Your solution must use Pandas operations rather than manually extracting dictionary values."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q7.\n",
    "Two dictionaries represent the marks obtained by students in two examinations:\n",
    "```python\n",
    "exam1 = {'A': 75, 'B': 80, 'C': 90, 'D': 65, 'E': 85}\n",
    "exam2 = {'B': 85, 'C': 88, 'D': 70, 'F': 95, 'G': 60}\n",
    "```\n",
    "Construct a DataFrame that combines both examinations. Write a program to:\n",
    "- **(a)** Identify students appearing in both examinations.\n",
    "- **(b)** Identify students appearing in exactly one examination.\n",
    "- **(c)** Calculate improvement or decline for students appearing in both examinations.\n",
    "- **(d)** Find the student with the highest combined marks.\n",
    "- **(e)** Explain how index alignment influences the resulting DataFrame."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q8.\n",
    "Consider the following dictionary:\n",
    "```python\n",
    "sales = {\n",
    "    'North': [120, 150, 180, 200],\n",
    "    'South': [100, 140, 160],\n",
    "    'East': [90, 110, 130, 170],\n",
    "    'West': [200, 180, np.nan, 140]\n",
    "}\n",
    "```\n",
    "Construct a DataFrame in which the rows represent four consecutive quarters. Write a program to identify:\n",
    "- **(a)** The region with the greatest total sales.\n",
    "- **(b)** The quarter with the highest overall sales.\n",
    "- **(c)** The region with the most consistent sales, using standard deviation.\n",
    "- **(d)** The region whose sales increased in every available consecutive quarter.\n",
    "\n",
    "Missing observations must be handled appropriately."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q9.\n",
    "The following table represents the academic performance of eight students:\n",
    "\n",
    "| Student | Department | Mathematics | Statistics | Computer Science | Attendance (%) |\n",
    "| :--- | :--- | :---: | :---: | :---: | :---: |\n",
    "| S101 | Mathematics | 85 | 92 | 78 | 95 |\n",
    "| S102 | Physics | 72 | 80 | 88 | 82 |\n",
    "| S103 | Mathematics | 90 | 85 | 95 | 91 |\n",
    "| S104 | Computer Science | 65 | 75 | 82 | 78 |\n",
    "| S105 | Physics | 88 | 90 | 85 | 96 |\n",
    "| S106 | Computer Science | 78 | 82 | 90 | 85 |\n",
    "| S107 | Mathematics | 95 | 88 | 92 | 89 |\n",
    "| S108 | Physics | 80 | 76 | 84 | 93 |\n",
    "\n",
    "**Tasks:**\n",
    "- **(a)** Construct a Pandas DataFrame using the given table, taking `Student` as the index.\n",
    "- **(b)** Identify students whose average marks across the three subjects are greater than the overall average of all subject marks.\n",
    "- **(c)** Among the students identified in Task (b), retain only those whose attendance is greater than their respective department's average attendance.\n",
    "- **(d)** Determine the subject having the highest coefficient of variation.\n",
    "- **(e)** Identify the student whose performance has the greatest variability across the three subjects, using standard deviation.\n",
    "- **(f)** Re-index the resulting DataFrame in descending order of average marks without changing the original DataFrame."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q10.\n",
    "The following tables represent the quarterly sales (in thousands of rupees) of two companies in different regions:\n",
    "\n",
    "**Company A**\n",
    "\n",
    "| Region | Q1 | Q2 | Q3 | Q4 |\n",
    "| :--- | :---: | :---: | :---: | :---: |\n",
    "| North | 120 | 150 | 180 | 200 |\n",
    "| South | 100 | 140 | 160 | 190 |\n",
    "| East | 90 | 110 | 130 | 170 |\n",
    "| West | 200 | 180 | 160 | 140 |\n",
    "| Central | 150 | 170 | 190 | 210 |\n",
    "\n",
    "**Company B**\n",
    "\n",
    "| Region | Q1 | Q2 | Q3 | Q4 |\n",
    "| :--- | :---: | :---: | :---: | :---: |\n",
    "| North | 110 | 160 | 175 | 195 |\n",
    "| South | 120 | 130 | 155 | 185 |\n",
    "| East | 95 | 120 | 125 | 165 |\n",
    "| West | 190 | 185 | 170 | 150 |\n",
    "| Coastal | 140 | 160 | 180 | 200 |\n",
    "\n",
    "**Tasks:**\n",
    "- **(a)** Construct two Pandas DataFrames using the given tables, taking `Region` as the index.\n",
    "- **(b)** Perform element-wise addition of the two DataFrames using ordinary addition and the `add()` method with `fill_value=0`. Explain the difference in the results.\n",
    "- **(c)** Construct a new DataFrame containing only the regions common to both companies and calculate the total annual sales for each common region.\n",
    "- **(d)** Identify the region in which Company A has the greatest percentage advantage or disadvantage over Company B in annual sales.\n",
    "- **(e)** Calculate the correlation between the quarterly sales of the two companies for each common region.\n",
    "- **(f)** Identify the quarter in which the difference between the two companies' total sales is maximum, considering only common regions.\n",
    "- **(g)** Filter the regions where the annual sales of both companies exceed their respective median annual sales."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q11.\n",
    "Consider:\n",
    "```python\n",
    "df = pd.DataFrame({\n",
    "    'Name': ['Amit', 'Bina', 'Chitra', 'Deepak', 'Esha', 'Farhan'],\n",
    "    'Age': [22, 25, 21, 28, 24, 26],\n",
    "    'Marks': [78, 92, 85, 67, 92, 88],\n",
    "    'Attendance': [85, 90, 95, 70, 88, 92],\n",
    "    'Department': ['IT', 'Math', 'IT', 'Physics', 'Math', 'IT']\n",
    "}, index=[101, 105, 110, 115, 120, 125])\n",
    "```\n",
    "Using appropriate Pandas indexing methods, select students who satisfy all the following conditions:\n",
    "- Marks are greater than the overall median marks.\n",
    "- Attendance is above the department-wise average attendance.\n",
    "- Age is not the minimum age in the dataset.\n",
    "\n",
    "Return only the `Name`, `Marks` and `Department` columns, preserving the original index."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q12.\n",
    "A DataFrame contains information about students, but its index is non-consecutive and non-numeric:\n",
    "```python\n",
    "df = pd.DataFrame({\n",
    "    'Name': ['A', 'B', 'C', 'D', 'E'],\n",
    "    'Marks': [75, 90, 65, 85, 95],\n",
    "    'Age': [20, 21, 19, 22, 20]\n",
    "}, index=['S1', 'S3', 'S5', 'S7', 'S9'])\n",
    "```\n",
    "Write a program to select:\n",
    "- **(a)** The second and fourth rows by position.\n",
    "- **(b)** Rows whose index labels lie between `S3` and `S7`, using label-based slicing.\n",
    "- **(c)** The last three rows with their original index.\n",
    "- **(d)** The rows whose marks are greater than the marks of student `S3`.\n",
    "\n",
    "Explain the difference between the behaviour of `loc` and `iloc` in this particular dataset."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q13.\n",
    "Given a DataFrame containing marks in five subjects, write a program to dynamically select all numerical columns whose variance is greater than the median variance of all numerical columns. Your solution must not explicitly mention the column names. Also, return the student records restricted to those selected columns."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q14.\n",
    "Consider a DataFrame containing 100 students and 10 subject columns. Write an executable program to identify the five students who have the largest difference between their highest and lowest subject marks, but only among students who have scored above the overall median in at least six subjects.\n",
    "\n",
    "Your solution must avoid iterating over individual rows."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q15.\n",
    "Consider:\n",
    "```python\n",
    "df = pd.DataFrame({\n",
    "    'A': [10, 20, 30, 40, 50],\n",
    "    'B': [15, 25, 35, 45, 55],\n",
    "    'C': [12, 22, 32, 42, 52]\n",
    "}, index=['p', 'q', 'r', 's', 't'])\n",
    "```\n",
    "Re-index the DataFrame using the following new index:\n",
    "```python\n",
    "new_index = ['t', 'q', 'u', 'p', 'v']\n",
    "```\n",
    "Write a program that:\n",
    "- **(a)** Reorders the existing rows.\n",
    "- **(b)** Introduces missing rows where necessary.\n",
    "- **(c)** Fills the missing values using the column-wise median of the original DataFrame.\n",
    "- **(d)** Drops rows whose values in column `B` are below 25.\n",
    "\n",
    "Explain why re-indexing is different from renaming an index."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q16.\n",
    "Consider a DataFrame with 12 observations and four numerical columns. Write a program to remove all rows in which at least two numerical entries are missing. Then remove columns having more than 30% missing observations. Finally, identify whether any rows or columns have been removed by your operations.\n",
    "\n",
    "Your solution must work for any DataFrame with numerical columns and must not hard-code row or column labels."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q17.\n",
    "Consider:\n",
    "```python\n",
    "df = pd.DataFrame({\n",
    "    'A': [10, 20, 30, 40, 50, 60],\n",
    "    'B': [5, 10, 15, 20, 25, 30],\n",
    "    'C': [100, 90, 80, 70, 60, 50]\n",
    "}, index=list('abcdef'))\n",
    "```\n",
    "Use Boolean filtering to retain rows for which:\n",
    "- Column `A` is greater than its own median.\n",
    "- Column `B` is less than its 75th percentile.\n",
    "- Column `C` is not among the two largest values.\n",
    "\n",
    "Then remove the row having the smallest value in column `A` from the filtered result."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q18.\n",
    "A DataFrame contains duplicate index labels. Write a program to identify all index labels occurring more than once, retain only the duplicate groups whose average value in a specified numerical column exceeds the overall column median, and remove the remaining duplicate groups.\n",
    "\n",
    "You must preserve the original order of observations and justify your choice of duplicate-handling method."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q19.\n",
    "Consider the following Series:\n",
    "```python\n",
    "s1 = pd.Series([10, 20, 30, 40], index=['a', 'b', 'c', 'd'])\n",
    "s2 = pd.Series([5, 15, 25, 35], index=['b', 'c', 'd', 'e'])\n",
    "```\n",
    "Perform addition, subtraction, multiplication and division of the two Series. Then construct a new Series containing only those index labels for which both original Series have valid observations. Compare the results of ordinary arithmetic with the corresponding Pandas methods using a specified fill value of zero."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q20.\n",
    "Consider:\n",
    "```python\n",
    "df1 = pd.DataFrame({\n",
    "    'Math': [80, 90, 70],\n",
    "    'Physics': [75, 85, 95]\n",
    "}, index=['A', 'B', 'C'])\n",
    "\n",
    "df2 = pd.DataFrame({\n",
    "    'Physics': [80, 70, 90],\n",
    "    'Chemistry': [85, 95, 75]\n",
    "}, index=['B', 'C', 'D'])\n",
    "```\n",
    "Calculate the element-wise sum of both DataFrames using three different approaches:\n",
    "- **(a)** Ordinary addition.\n",
    "- **(b)** The `add()` method without a fill value.\n",
    "- **(c)** The `add()` method with a fill value of zero.\n",
    "\n",
    "Explain the differences in the resulting DataFrames and identify the cases in which treating missing values as zero could lead to an incorrect statistical conclusion."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q21.\n",
    "Two DataFrames represent monthly revenue for two companies. Their row indices represent months, but their columns represent different geographical regions.\n",
    "\n",
    "Write a program to calculate the percentage difference between the two companies for matching month-region combinations only. The program must:\n",
    "- Align both DataFrames correctly.\n",
    "- Ignore unmatched month-region combinations.\n",
    "- Handle division by zero.\n",
    "- Return a DataFrame with the same structure as the intersection of the original indices and columns."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q22.\n",
    "Consider:\n",
    "```python\n",
    "S = pd.Series([10, 20, 30, 40], index=['a', 'b', 'c', 'd'])\n",
    "```\n",
    "Write a program to subtract the mean of the Series from every element, divide the result by its standard deviation, and then add the standardized Series to another Series having a different index.\n",
    "\n",
    "Identify the resulting index and explain why the number of output elements may be different from the number of elements in either original Series."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q23.\n",
    "A DataFrame contains marks of 50 students in six subjects. Write a program to calculate:\n",
    "- Mean, median, variance and standard deviation for each subject.\n",
    "- The coefficient of variation for each subject.\n",
    "- The subject having the highest relative variability.\n",
    "- The subject having the greatest difference between the mean and median.\n",
    "\n",
    "Identify the limitations of using the mean alone to compare subject performance."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q24.\n",
    "Consider the following DataFrame:\n",
    "```python\n",
    "df = pd.DataFrame({\n",
    "    'A': [10, 20, 30, 40, 1000],\n",
    "    'B': [12, 18, 25, 32, 45],\n",
    "    'C': [5, 5, 5, 5, 5]\n",
    "})\n",
    "```\n",
    "Write a program to calculate the mean, median, range, interquartile range and standard deviation of every column. Identify which columns may contain outliers or have zero variability. Justify your conclusions using the calculated statistics rather than visual inspection."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q25.\n",
    "Consider a DataFrame containing the following information:\n",
    "- Student ID\n",
    "- Gender\n",
    "- Department\n",
    "- Marks in Mathematics\n",
    "- Marks in Statistics\n",
    "- Marks in Computer Science\n",
    "\n",
    "Write a program to produce a statistical summary that separately calculates the mean, median and standard deviation of all numerical marks for each department. Identify the department that exhibits the greatest variation in performance across subjects.\n",
    "\n",
    "Your solution must use an appropriate Pandas aggregation method and must not use a separate command for each subject."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q26.\n",
    "A DataFrame contains 1,000 daily observations of stock prices, with some missing values and extreme observations. Write a program to compute descriptive statistics after excluding missing observations and then compare the mean and standard deviation before and after removing observations outside the $1.5 \\times \\text{IQR}$ limits.\n",
    "\n",
    "Determine whether removing outliers necessarily improves the statistical representation of the data. Support your conclusion with the computed results."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q27.\n",
    "Consider:\n",
    "```python\n",
    "df = pd.DataFrame({\n",
    "    'Department': ['IT', 'HR', 'IT', 'Finance', 'HR', 'IT', 'Finance', 'IT', 'HR', 'Finance'],\n",
    "    'Gender': ['M', 'F', 'F', 'M', 'M', 'F', 'F', 'M', 'F', 'M'],\n",
    "    'Experience': [2, 5, 3, 8, 4, 6, 7, 2, 5, 9],\n",
    "    'Salary': [30000, 45000, 35000, 70000, 42000, 60000, 68000, 32000, 48000, 75000]\n",
    "})\n",
    "```\n",
    "Using `value_counts()` and appropriate Pandas operations, construct a cross-tabulation of `Department` against `Gender`. Identify the department with the highest proportion of female employees, rather than simply the highest number of female employees. Also calculate the salary distribution by department."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q28.\n",
    "Consider the following DataFrame:\n",
    "```python\n",
    "df = pd.DataFrame({\n",
    "    'X': [2, 4, 6, 8, 10],\n",
    "    'Y': [5, 10, 15, 20, 25],\n",
    "    'Z': [20, 15, 10, 5, 0],\n",
    "    'W': [3, 8, 7, 12, 10]\n",
    "})\n",
    "```\n",
    "Calculate the covariance and correlation matrices. Identify:\n",
    "- **(a)** The pair of variables with the strongest positive linear association.\n",
    "- **(b)** The pair with the strongest negative linear association.\n",
    "- **(c)** Whether covariance and correlation provide identical information about the strength of association.\n",
    "\n",
    "Justify your answer mathematically."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q29.\n",
    "A DataFrame contains the following columns:\n",
    "- Advertising expenditure\n",
    "- Product price\n",
    "- Monthly sales\n",
    "- Number of customers\n",
    "\n",
    "Write a program to calculate Pearson and Spearman correlation matrices. Identify pairs of variables for which the two correlation measures give substantially different results. Discuss what this difference suggests about the relationship between the variables."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q30.\n",
    "Generate a DataFrame containing at least 100 observations and four numerical variables. Construct the data such that:\n",
    "- Two variables have a strong positive correlation.\n",
    "- Two variables have a strong negative correlation.\n",
    "- One pair has a nonlinear relationship but a weak Pearson correlation.\n",
    "\n",
    "Calculate the covariance and correlation matrices and explain why a low Pearson correlation does not necessarily imply the absence of a meaningful relationship."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q31.\n",
    "A Pandas Series can be viewed as a one-dimensional labelled array. Explain why the index is not merely an additional descriptive feature but an essential component of Pandas operations.\n",
    "\n",
    "Construct a mathematical or computational counterexample to demonstrate a situation in which two Series containing identical numerical values produce different results because their indices are different."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q32.\n",
    "Consider the conversion of nested dictionaries into DataFrames. Explain how Pandas determines the row and column indices when dictionary keys are missing from some nested dictionaries.\n",
    "\n",
    "Discuss the consequences of converting missing dictionary entries into zeros instead of retaining `NaN` values. Provide an example where this decision changes the interpretation of a statistical result."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q33.\n",
    "Explain why `loc` and `iloc` cannot always be used interchangeably, even when a DataFrame contains integer indices.\n",
    "\n",
    "Construct an example in which both methods return different observations despite using the same numerical argument. Also discuss the importance of inclusive slicing in label-based indexing."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q34.\n",
    "Suppose a DataFrame contains 10,000 rows and 100 columns. A researcher wants to select observations satisfying several dependent conditions, where one condition is calculated from the median of a subset of columns.\n",
    "\n",
    "Discuss the advantages and limitations of Boolean indexing, `query()`, and `loc` for this task. Propose an efficient strategy and justify your choice."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q35.\n",
    "Explain the fundamental difference between re-indexing, resetting an index and renaming index labels.\n",
    "\n",
    "Can re-indexing change the numerical values of an existing observation? Discuss the circumstances under which re-indexing introduces missing values and why this behaviour is important in data analysis."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q36.\n",
    "A researcher removes all rows containing at least one missing value before performing statistical analysis.\n",
    "\n",
    "Critically examine whether this is always a scientifically justified approach. Discuss the potential effects of deleting observations on sample size, statistical bias and the representativeness of the dataset. Give an example where removing missing observations may lead to a misleading conclusion."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q37.\n",
    "Pandas performs arithmetic operations based on index and column labels rather than simply matching observations by their physical positions.\n",
    "\n",
    "Explain the mathematical and computational consequences of this design. Construct an example where ordinary element-wise addition produces an unexpected result for a user who assumes positional matching.\n",
    "\n",
    "Under what circumstances is automatic alignment advantageous, and when can it become a source of error?"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q38.\n",
    "Consider two datasets representing the same variable but collected over different time periods. Explain the difference between:\n",
    "- Inner alignment.\n",
    "- Outer alignment.\n",
    "- Left alignment.\n",
    "- Right alignment.\n",
    "\n",
    "Discuss how the choice of alignment affects subsequent calculations of means, variances and correlations. Is filling all unmatched observations with zero always appropriate? Justify your answer."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q39.\n",
    "Two datasets have the same mean and standard deviation but different distributions.\n",
    "\n",
    "Is it possible for one dataset to be highly symmetric and the other strongly skewed? Explain your reasoning and construct a suitable numerical example or counterexample.\n",
    "\n",
    "Discuss why descriptive statistics such as the median, quartiles, skewness and range may be necessary in addition to the mean and standard deviation."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q40.\n",
    "A dataset contains a numerical variable with several extreme observations.\n",
    "\n",
    "Compare the sensitivity of the following measures to extreme values:\n",
    "- Mean\n",
    "- Median\n",
    "- Variance\n",
    "- Standard deviation\n",
    "- Interquartile range\n",
    "\n",
    "Explain why the choice of a descriptive statistic should depend on the distribution and the objective of the analysis rather than simply on computational convenience."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q41.\n",
    "Suppose two numerical variables have a Pearson correlation coefficient equal to zero.\n",
    "\n",
    "Does this necessarily imply that the variables are statistically independent? Explain your answer using a mathematical example.\n",
    "\n",
    "Also discuss the difference between:\n",
    "- Zero covariance.\n",
    "- Zero Pearson correlation.\n",
    "- Statistical independence."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  },
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "### Q42.\n",
    "A researcher observes a strong positive correlation between the amount of time students spend studying and their examination marks.\n",
    "\n",
    "Can the researcher conclude that increasing study time necessarily causes an increase in marks?\n",
    "\n",
    "Discuss the limitations of correlation-based conclusions, the possible role of confounding variables, and how the relationship might be investigated more rigorously."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": []
  }
 ],
 "metadata": {
  "kernelspec": {
   "display_name": "Python 3",
   "language": "python",
   "name": "python3"
  },
  "language_info": {
   "codemirror_mode": {
    "name": "ipython",
    "version": 3
   },
   "file_extension": ".py",
   "mimetype": "text/x-python",
   "name": "python",
   "nbconvert_exporter": "python",
   "pygments_lexer": "ipython3",
   "version": "3.11.0"
  }
 },
 "nbformat": 4,
 "nbformat_minor": 4
}
EOF