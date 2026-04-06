data(iris)
head(iris)
View(iris)

#Build the model

library(e1071)

mymodel <- svm(Species~., data = iris, 
               kernel="poly", cost=4, gamma=3)

summary(mymodel)

#Plot the model

plot(mymodel, data = iris, 
     Petal.Width~Petal.Length,
     slice = list(Sepal.Width = 2, Sepal.Length= 4))
plot

#Prediction

pred <- predict(mymodel, data= iris)
pred

#Create confusion matrix

tab <- table(predicted=pred, actual=iris$Species)
tab

plot(iris$Petal.Length, iris$Sepal.Width, col=iris$Species)

#Accuracy 

sum(diag(tab))/sum(tab) * 100

