library(tidyverse)
movies <- read.csv("Data/raw/MCU_vs_DC_Movies.csv")

# clean movie data set by dropping unneccesary columns
movies <- movies %>% select (-c(Content_Rating, Runtime, Genre, Overview, Directors, Starring, Votes))

# takes care of null value in imdb_rating
movies_clean <- movies %>%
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



#t test for the mean 
test <- t.test (marvel_ratings$IMDB_rating,
        dc_ratings$IMDB_rating,
        alternative = "greater")
test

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
  )