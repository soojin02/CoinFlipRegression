library(data.table)

set.seed(77)

train <- fread('./project/volume/data/raw/train_file.csv')
test <- fread('./project/volume/data/raw/test_file.csv')

train_y <- train$result
test_y <- test$result
test$result <- 0


train <- data.table(train)
train$result <- train_y
test <- data.table(test)

#glm model
glm_model <- glm(result ~ V1 + V2 + V3 + V4 + V5 + V6 + V7 + V8 + V9 + V10, data = train, family = binomial)
summary(glm_model)


test$id <- fread('./project/volume/data/raw/test_file.csv')$id

test$result <- predict(glm_model, newdata = test, type = "response")

submit <- test[, .(id, result)]

fwrite(submit, "./project/volume/data/processed/submit_glm_model_1.csv")
