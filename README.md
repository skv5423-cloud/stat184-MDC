# DC vs Marvel Movie Ratings
STAT 184 final project analyzing DC and Marvel movie ratings.

Group members: Anwi Janga, Sophie Vu

Question: On average, do Marvel movies have higher ratings than DC movies?

Dataset: https://www.kaggle.com/datasets/agarwalyashhh/dc-and-mcu
License: Apache 2.0


Planning and Wrangling:

Cleaning
1. Join 2 datasets using join() making sure to only include DC and Marvel movies
2. Drop unnecessary columns such as Content_Rating, Runtime, Genre, Overview, Directors, Starring, Votes using select()
3. Remove rows with null IMDB rating using filter()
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

Adapted Code:
No source of AI was used on this project.