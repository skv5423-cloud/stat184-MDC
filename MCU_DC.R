library(tidyverse)
movies1 <- read.csv("Data/raw/MCU_vs_DC_Movies.csv")
movies2 <- read.csv("Data/raw/mdc.csv")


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
  filter(!is.na(IMDB_rating))

#arrange by movie ratings
movies_clean <- movies_clean %>% 
  arrange(desc(IMDB_rating))

mean_rating <- movies_clean %>%
  group_by(Comic)%>%
  summarise(avg_rating = mean(IMDB_rating))

mean_rating

# Marvel movie distribution
marvel_ratings <- movies_clean %>%
  filter(Comic == 'MCU') 

ggplot(marvel_ratings, aes(x = IMDB_rating)) +
  geom_histogram(binwidth = 0.5) +
  labs(
    title = "Distribution of Marvel Movie Ratings",
    x = "IMDB rating"
    )

# DC movie distribution
dc_ratings <- movies_clean %>% 
  filter(Comic == "DC")

ggplot(dc_ratings, aes(x = IMDB_rating)) +
  geom_histogram(binwidth = 0.5)+
  labs(
    title = "Distribution of DC Movie Ratings",
    x = "IMDB rating"
  )

# Summary Statistics Table
movies_clean %>%
  group_by(Comic) %>%
  summarise(num_rows = n(),
            mean_rating = mean(IMDB_rating),
            median_rating = median(IMDB_rating),
            sd_ratings = sd(IMDB_rating),
            q1 = quantile(IMDB_rating, 0.25),
            q3 = quantile(IMDB_rating, 0.75),
            iqr = IQR(IMDB_rating))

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
    title = "Distribution of Movie Ratings",
    x = "Comic",
    y = "Movie Rating"
  )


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

