install.packages("dplyr")


library(dplyr)
library(bibliometrix)

biblioshiny()

## ARTIGOS SEMELLHANTES

planilha1 <- read.csv("ENVIRONMENTAL_OL_SCOPUS.csv", header=TRUE, sep = ",")
planilha2 <- read.csv("SOCIAL_SCIENSE_OL_SCOPUS.csv", header=TRUE, sep=",")

valores_iguais <- inner_join(planilha1, planilha2, 
                             by = c("Title" = "Title"))
