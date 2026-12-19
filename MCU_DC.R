library(tidyverse)
movies1 <- read.csv("Data/raw/MCU_vs_DC_Movies.csv")
movies2 <- read.csv("Data/raw/mdc.csv")

#clean movie dataset 1 by dropping uneccesary columns

movies1_clean <- movies1 %>% 
  select (Name, Comic, Directors, IMDB_rating)
nrow(movies1_clean)

#clean movie dataset 2
#rename columns so they match dataset 1, standardize marvel categorization, and select the same columns as dataset1
#check row counts
movies2_clean <- movies2 %>%
  rename(Name = title,
         Comic = entity,
         Directors = director,
         RT_audience = tom_aud_score) %>%
  mutate(Comic = if_else(Comic == "MARVEL", "MCU", Comic)) %>%
  select(Name, Comic, Directors, RT_audience)
nrow(movies2_clean)

#join the 2 datasets and match columns by movie name, the movie director, and the comic universe (mcu vs dc)
movies_joined <- inner_join(
  movies1_clean, 
  movies2_clean, 
  by = c("Name", "Comic", "Directors")
)
nrow(movies_joined)

#takes care of null value in imdb_rating and check row count after filtering null values
movies_clean <- movies_joined %>%
  filter(!is.na(IMDB_rating), !is.na(RT_audience))
nrow(movies_clean)

#check how many movies are in Marvel vs DC
movies_clean %>%
  count(Comic)

# arrange by movie ratings
movies_clean <- movies_clean %>% 
  arrange(desc(IMDB_rating))


# this function creates histograms taking comic name and movie dataset as arguments
create_histogram <-function(comic, movie_table) {
  histogram <- ggplot(movie_table, aes(x = IMDB_rating)) +
    geom_histogram(binwidth = 0.5) +
    labs(
      title = paste("Distribution of", comic, "Movie Ratings"),
      x = "IMDB rating"
    )
  return(histogram)
}


# Marvel movie distribution

marvel_ratings <- movies_clean %>%
  filter(Comic == 'MCU')

marvel_histo <- create_histogram("Marvel", marvel_ratings)
marvel_histo
# what to notice: distribution is left-skewed and unimodal with a high point around 7.2



# DC movie distribution
dc_ratings <- movies_clean %>% 
  filter(Comic == "DC")

dc_histo <- create_histogram("DC", dc_ratings)
dc_histo
# what to notice: ratings are scattered and don't seem to follow a trend



# Summary Statistics Table
summary_table <- movies_clean %>%
  group_by(Comic) %>%
  summarise(num_rows = n(),
            mean_imdb_rating = mean(IMDB_rating),
            median_imdb_rating = median(IMDB_rating),
            sd_imdb_ratings = sd(IMDB_rating),
            q1_imdb = quantile(IMDB_rating, 0.25),
            q3_imdb = quantile(IMDB_rating, 0.75),
            iqr_imdb = IQR(IMDB_rating),
            mean_RT_rating = mean(RT_audience),
            median_RT_rating = median(RT_audience),
            sd_RT_ratings = sd(RT_audience),
            q1_RT = quantile(RT_audience, 0.25),
            q3_RT = quantile(RT_audience, 0.75),
            iqr_RT = IQR(RT_audience))
# what to notice: Marvel movies consistently receive higher average ratings and are less variable than DC movies for both imdb and rotten tomato scores



#data table
data_table <- tribble(
  ~Variable, ~Type, ~units, ~Meaning,
  "Name",   "Character", "N/A", "The title of each movie in the dataset",
  "IMDB_rating", "Numeric", "Rating points (1-10)", "The IMDb movie rating for each movie",
  "Comic", "Character", "N/A", "The comic franchise that each movie belongs to (MCU or DC)",
  "Directors", "Character", "N/A", "The person who directed the movie",
  "RT_audience", "Numeric", "Rating points (0-100)", "The rotten tomato audience score for each movie"
)


# Movie Boxplots
ggplot(movies_clean, aes(x=Comic, y=IMDB_rating, fill=Comic))+
  geom_boxplot() +
  labs(
    title = "Marvel vs DC Movie Ratings",
    x = "Comic",
    y = "Movie Rating"
  )
# what to notice: DC movie imdb ratings has much greater variations than Marvel. Marvel
# clusters around 7



#t test for the mean of IMDB rating
imdb_test <- t.test (marvel_ratings$IMDB_rating,
        dc_ratings$IMDB_rating,
        alternative = "greater")
round(imdb_test$p.value, digits = 5)
imdb_test

# t test for the mean of rotten tomato audience score
tomato_test <- t.test (marvel_ratings$RT_audience,
                       dc_ratings$RT_audience,
                       alternative = "greater")
round(tomato_test$p.value, digits = 5)
tomato_test

#bar chart to represent marvel movies having a higher on average imdb rating than dc
average_ratings_imdb <- movies_clean %>%
  group_by(Comic) %>%
  summarise(avg_rating_imdb = mean(IMDB_rating))
average_ratings_imdb

ggplot(average_ratings_imdb, aes(x = Comic, y = avg_rating_imdb, fill = Comic)) +
  geom_col(width = 0.5) +
  labs(
    title = "MCU Movies Receive Higher Average IMDb Ratings",
    x = "Comic",
    y = "Mean IMDb Rating (1-10)", 
    caption = "Source: Kaggle MCU vs. DC movie datasets")
#what to notice: MCU movies have higher mean imdb ratings than DC movies.
#mean marvel imdb rating: 7.43, mean DC imdb rating: 6.06


#bar chart to represent marvel movies having a higher audience rotten tomato score
average_ratings_rt <- movies_clean %>%
  group_by(Comic) %>%
  summarise(avg_rating_rt = mean(RT_audience))
average_ratings_rt

ggplot(average_ratings_rt, aes(x = Comic, y = avg_rating_rt, fill = Comic)) +
  geom_col(width = 0.5) +
  labs(
    title = "MCU Movies Receive Higher Average Rotten Tomatoes Ratings",
    x = "Comic",
    y = "Mean Rotten Tomato Score",
    caption = "Source: Kaggle MARVEL vs. DC - IMDB & ROTTEN TOMATOES dataset")
#what to notice: Marvel movies have a much larger average rating than DC movies.
#marvel movie mean RT tomato rating is around 80 while DC's is around 60

