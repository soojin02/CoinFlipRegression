rm(list = ls())
library(data.table)

set.seed(77)

train <- fread('./project/volume/data/raw/train_file.csv')
test <- fread('./project/volume/data/raw/test_file.csv')

test_y <- data.table(id = test$id, result = 0.4)

fwrite(test_y, './project/volume/data/processed/submit_1.csv')

