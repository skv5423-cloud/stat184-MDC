# DC vs Marvel Movie Ratings
STAT 184 final project analyzing DC and Marvel movie ratings.

Group members: Anwi Janga, Sophie Vu

Question: On average, do Marvel movies have higher ratings than DC movies?

Datasets: https://www.kaggle.com/datasets/agarwalyashhh/dc-and-mcu, https://www.kaggle.com/datasets/jcraggy/marvel-vs-dc-imdb-rotten-tomatoes
License: Apache 2.0


Planning and Wrangling:
Before starting the project, we created a plan to filter data, join the datasets, and conduct hypothesis testing. We first found our datasets on Kaggle and decided to join the datasets by movies that were present in both sets so we could compare the IMDb and Rotten Tomatoes ratings. Then we planned to filter and clean the data by removing null values and movies not present in both datasets. Then, we would conduct hypothesis testing using a 2-sided t-test and create visual representations of the t-test findings and dataset distributions.

Cleaning
1. Join 2 datasets using join(), making sure to only include DC and Marvel movies
2. Drop unnecessary columns such as Content_Rating, Runtime, Genre, Overview, Directors, Starring, Votes using select()
3. Remove rows with null IMDb ratings using filter()
4. Arrange the dataset in descending rating order using arrange(desc())

Exploratory Data Analysis

Use summary statistics on each movie type. We will create two histograms: one for DC movie ratings
distribution and one for the Marvel movie ratings distribution. We will observe the shape of the
distribution. Further, we will create a summary statistics table containing means, medians,
standard deviations, first quarters, third quarters, and interquartile ranges of each movie type.
For this, we will use the functions groupby(), summarise(), mean(), median(), etc., and store
the data in 2-row dataframe.

Function

Our function will create histograms of each movie rating distribution so we don't repeat
the same code to make 2 histograms. The function will take a string identifying the type
of movie and a dataframe containing ratings of one type of movie. The function will use
ggplot() and geom_hist() to create the graphs.

How to Render:
1. Clone or download the GitHub Repository
2. Open the project in RStudio or PositCloud
3. Open Report.qmd
4. Restart the R session
5. Click the Render button to generate the report, or open the HTML report in your web browser

File Guide
1. Data/raw: contains the raw datasets from Kaggle
2. AI-logs: description of our AI use
3. MCU_DC: our main R data file with our code

Adapted Code:
No source of AI was used on this project.
