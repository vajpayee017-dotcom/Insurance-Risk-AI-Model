#libraries needed
library(tidyverse)
library(insuranceData)
library(randomForest)

#cleaning the data
dataCar <- dataCar %>%
  mutate(
    age_group = as.factor(agecat), 
    car_type = as.factor(veh_body),
    area_group = as.factor(area)
  ) %>%
  filter(exposure > 0)
#building the models both GLM and AI model
#GLM freq
freq_model <- glm(numclaims ~ age_group + veh_value + car_type, 
                  data = dataCar, family = poisson(link = "log"), 
                  offset = log(exposure))
#GLM Sev
claims_only <- dataCar %>% filter(claimcst0 > 0)
sev_model <- glm(claimcst0 ~ age_group + veh_value, 
                 data = claims_only, family = Gamma(link = "log"))
#AI model only frequency
ai_model <- randomForest(numclaims ~ agecat + veh_value + veh_body + area, 
                         data = dataCar, 
                         ntree = 100)
#Test driver
test_driver <- data.frame(
  agecat = 2,           
  veh_value = 3.5,      
  veh_body = "HBACK",   
  area = "A",           
  gender = "M",
  exposure = 1          # Tells the model we are pricing for 1 year
)
test_driver$age_group <- as.factor(test_driver$agecat)
test_driver$car_type  <- as.factor(test_driver$veh_body)
test_driver$veh_body <- factor(test_driver$veh_body, levels = levels(dataCar$veh_body))
test_driver$area     <- factor(test_driver$area, levels = levels(dataCar$area))
test_driver$gender   <- factor(test_driver$gender, levels = levels(dataCar$gender))
       
#GLM prediction
math_f <- predict(freq_model, newdata = test_driver, type = "response")
math_s <- predict(sev_model, newdata = test_driver, type = "response")
math_total <- math_f * math_s

#AI prediction
ai_f <- predict(ai_model, newdata = test_driver)
ai_total <- ai_f * math_s
#results
print(ai_total)
print(math_total)
#DIfference
gap <- ai_total - math_total
print(gap)                  
