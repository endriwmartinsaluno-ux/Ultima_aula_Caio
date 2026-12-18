if(require(here) == F) install.packages("here"); require(here)
if(require(bibliometrix) == F) install.packages("bibliometrix"); require(bibliometrix)
if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(splitstackshap) == F) install.packages("splitstackshap"); require(splitstackshap)

setwd(here("dados"))

M <- convert2df("savedrecs.bib", dbsource = "wos", format = "bibtex")

ggplot(M, aes(x =TC)) + geom_histogram()

sample(M$TC, 100)

per <- M |> group_by (SO) |> summarise(art = n (), cit = sum (TC))

ggplot(per, aes (x = art, y = cit)) + geom_point() + theme_bw() + labs (x = "Artigos", y = "Citações")


if(require(here) == F) install.packages("here"); require(here)
if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(readxl) == F) install.packages("reasxl"); require(readxl)
if(require(ggrepel) == F) install.packages("ggrepel"); require(ggrepel)  
if(require(GGally) == F) install.packages("GGally"); require(GGally)  
if(require(sjPlot) == F) install.packages("sjPlot"); require(sjPlot)
setwd(here("dados"))

vdem <- readRDS("vdem_data.RDS")

glimpse(vdem)

cand1 <- read_xlsx("consulta_cand_1998_RS.xlsx")
cand2 <- read_xlsx("consulta_cand_2010_RS.xlsx")
cand3 <- read_xlsx("consulta_cand_2022_RS.xlsx")

theme_set(theme_bw())                   

#histograma

ggplot(cand2, aes(x = NR_IDADE_DATA_POSSE)) + 
  geom_histogram(fill = "orange",
                 color = "black",
                 breaks = seq(18, 90, 5))+ 
  scale_x_continuous(breaks = seq(18, 90,5)) + 
  labs (x= "Idade", y = "Contagem") + facet_wrap(~DS_GENERO)

cand_fem <- cand2|>
  filter(DS_GENERO == "FEMININO")|>
group_by(SG_PARTIDO)|>  
  summarise(quantidade = n())
ggplot(cand_fem, aes(x = reorder(SG_PARTIDO, quantidade),
                     y = quantidade)) +
  geom_col() + 
  coord_flip() +
  labs(x = "partido")+
  geom_text(aes(label = quantidade),
            slize = 3)
geom_col() + 
  coord_flip() +
  labs(x = "partido")+
  geom_text(aes(label = quantidade),
            size = 3)

vdem_2010 <- vdem|> filter(year == 2010)|>
  mutate(e_regionpol_6C = as.character(e_regionpol_6C))

ggplot(vdem_2010, aes)






