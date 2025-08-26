library(data.table)
library(caret)

set.seed(77)

train <- fread('./project/volume/data/raw/train_file.csv')
test <- fread('./project/volume/data/raw/test_file.csv')

train_y <- train$result
test_y <- test$result
test$result <- 0

master = rbind(train, test)
dummies <- dummyVars(result ~ ., data = master)
train <- predict(dummies, newdata = train)
test <- predict(dummies, newdata = test)

train <- data.table(train)
train$result <- train_y
test <- data.table(test)

#lm model
lm_model <- lm(result ~ ., data = train)
summary(lm_model)


test$result <- predict(lm_model, newdata = test)

submit$result <- test$result

fwrite(submit, "./project/volume/data/processed/submit_lm_model_1.csv")
