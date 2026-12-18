library(tidyverse)
movies1 <- read.csv("Data/raw/MCU_vs_DC_Movies.csv")
movies2 <- read.csv("Data/raw/mdc.csv")

<<<<<<< HEAD

#clean movie data set 1
movies1_clean <- movies1 %>% 
  select (Name, IMDB_rating, Comic, Directors)

#clean movie dataset 2
#rename columns so they match dataset 1, standardize marvel categorization, and select the same columns as dataset1
movies2_clean <- movies2 %>%
  rename(Name = title,
         Comic = entity,
         Directors = director,
         RT_audience = tom_aud_score) %>%
  mutate(Comic = if_else(Comic == "MARVEL", "MCU", Comic)) %>%
  select(Name, Comic, Directors, RT_audience)

#join the 2 datasets and match columns by movie name, the movie director, and the comic universe (mcu vs dc)
movies_joined <- inner_join(
  movies1_clean, 
  movies2_clean, 
  by = c("Name", "Comic", "Directors")
)

#takes care of null value in imdb_rating
movies_clean <- movies_joined %>%
=======
# clean movie data set by dropping unneccesary columns
movies <- movies %>% select (-c(Content_Rating, Runtime, Genre, Overview, Directors, Starring, Votes))

# takes care of null value in imdb_rating
movies_clean <- movies %>%
>>>>>>> 652dc50c8d66922babfbace71d919506a739d05c
  filter(!is.na(IMDB_rating))

# arrange by movie ratings
movies_clean <- movies_clean %>% 
  arrange(desc(IMDB_rating))

mean_rating <- movies_clean %>%
  group_by(Comic)%>%
  summarise(avg_rating = mean(IMDB_rating))

mean_rating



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
            mean_rating = mean(IMDB_rating),
            median_rating = median(IMDB_rating),
            sd_ratings = sd(IMDB_rating),
            q1 = quantile(IMDB_rating, 0.25),
            q3 = quantile(IMDB_rating, 0.75),
            iqr = IQR(IMDB_rating))
# what to notice: Marvel and DC seem to have very similar ratings across each statistic
# with Marvel being slightly higher than DC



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
# what to notice: DC movie ratings has much greater variations than Marvel. Marvel
# clusters around 7



#t test for the mean of IMDB rating
imdb_test <- t.test (marvel_ratings$IMDB_rating,
        dc_ratings$IMDB_rating,
        alternative = "greater")

<<<<<<< HEAD
round(imdb_test$p.value, digits = 5)
imdb_test

# t test for the mean of rotten tomato audience score
tomato_test <- t.test (marvel_ratings$RT_audience,
                dc_ratings$RT_audience,
                alternative = "greater")

round(tomato_test$p.value, digits = 5)
tomato_test

=======
>>>>>>> 652dc50c8d66922babfbace71d919506a739d05c
#bar chart to represent marvel movies having a higher on average rating than dc
average_ratings <- movies_clean %>%
  group_by(Comic) %>%
  summarise(avg_rating = mean(IMDB_rating))
average_ratings

ggplot(average_ratings, aes(x = Comic, y = avg_rating, fill = Comic)) +
  geom_col(width = 0.5) +
  labs(
    title = "Average Movie Ratings By Comic",
    x = "Comic",
    y = "Mean Rating"
<<<<<<< HEAD
  )

=======
  )
>>>>>>> 652dc50c8d66922babfbace71d919506a739d05c
