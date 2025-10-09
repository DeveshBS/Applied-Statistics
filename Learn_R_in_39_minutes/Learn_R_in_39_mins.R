#Learn R in 39 minutes

#load the tidyverse package
library(tidyverse)


data()
View(mpg)
?mpg
?mean

#viewing the structure of the dataset
glimpse(mpg)

?filter

#filtering cars with city mileage >=20
filter(mpg, cty>=20)
mpg_efficient<-filter(mpg, cty>=20)
View(mpg_efficient)

#filtering only ford cars
mpg_ford<-filter(mpg, manufacturer=="ford")
View(mpg_ford)

#adding a column converting city mileage to km/l
mpg_metric<-mutate(mpg, cty_metric = 0.425144*cty)
glimpse(mpg_metric)

#using %>%
mpg_metric<-mpg%>%
  mutate(mpg, cty_metric = 0.425144*cty)
View(mpg)

#grouping and summarising
mpg %>%
  group_by(class)%>%
  summarise(mean(cty), median(cty))

# Data viz with ggplot2
#histogram of city mileage
ggplot(mpg, aes(x=cty)) + geom_histogram() + labs(x="city mileage")
#frequency polygon of city mileage
ggplot(mpg, aes(x=cty)) + geom_freqpoly() + labs(x="city mileage")
#histogram and frequency polygon combined
ggplot(mpg, aes(x=cty)) + geom_histogram() + geom_freqpoly() +
  labs(x="city mileage")
#scatter plot
ggplot(mpg, aes(x=cty, y=hwy))+geom_point() + geom_smooth(method="lm")
#scatter plot differentiated with color for class
ggplot(mpg, aes(x=cty, y=hwy, color=class))+geom_point()+
  scale_color_brewer(palette = "Dark2")
