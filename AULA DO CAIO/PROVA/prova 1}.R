#PROVA 06.11 -
if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(ggrepel) == F) install.packages("ggrepel"); require(ggrepel)
if(require(readxl) == F) install.packages("readxl"); require(readxl)
if(require(here) == F) install.packages("here"); require(here)


#ATIVIDADE 1 - Carregue o banco 1 e 2 no R
setwd(here("PROVA/"))


meu_banco2 <- read_xlsx("banco 2.xlsx")
bancoRDS <- readRDS("banco 1.RDS")


#ATIVIDADE 2 - Use a função left_join() para adicionar a coluna país no banco 1.
bancoRDS <- bancoRDS |>  left_join( meu_banco2) 
#18 COLUNAS


#ATIVIDADE 1.1 - ver o número de linhas e de colunas e o tipo de cada variável.
glimpse(bancoRDS)
#Quantas entrevistas o banco tem? 19.205 ENTREVISTAS
#Quantas variáveis o banco tem? 18 VARIAVEIS




#ATIVIDADE 1.2 - ver as primeiras e as últimas linhas do banco.
# Qual país das primeiras linhas? Argentina
#E das últimas? Venezuela


head(bancoRDS)
bancoRDS |> tail(3)


#ATIVIDADE 1.3Use unique() em pais para ver quais países estão no banco. 
#São quantos países? 17 PAISES
unique(bancoRDS$pais)


#2.1 ATIVIDADE - Crie o objeto brasil, que contenha apenas as entrevistas feitas no Brasil.
#Quantas entrevistas foram feitas no Brasil? 1204 entrevistas


brasil <- bancoRDS |> filter(pais == "Brasil")


#2.2 ATIVIDADE- Crie o objeto jovens, com todos os respondentes com menos de 29 anos. 
#Quantas linhas ele tem? 5.415 LINHAS


jovens <- bancoRDS |> filter(edad < 29)


#3.1 ATIVIDADE - No banco geral, crie a variável confianca_media, que é a média das quatro variáveis de confiança (trust_congress, trust_jud, trust_elec e trust_pres), arredondada para 2 casas decimais com round().
1


bancoRDS <- bancoRDS |>  mutate (confianca_media = 
                                   round((trust_congress + trust_jud + trust_elec + trust_pres)/4),2)

bancoRDS <- bancoRDS |>
  mutate(faixa etaria = case_when(
    edad <= 24 ~ "16-24",
    
  )
                                  )