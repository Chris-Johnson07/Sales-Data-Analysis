library(tidyverse)

df <- read.csv2('sales_data_sample_raw_data.csv',header = TRUE,sep = ',')

#Show highest cummulative sales earnings by product code
df %>% group_by(PRODUCTCODE) %>% 
  summarise(Total_Value = sum(SALES)) %>% 
  arrange(desc(Total_Value))

#Show highest number of orders by product code
df %>% group_by(PRODUCTCODE) %>% 
  summarise(Num_Sales = n()) %>% 
  arrange(desc(Num_Sales))

#Show highest sold product
df %>% group_by(PRODUCTCODE) %>% 
  summarise(Total_Sold = sum(QUANTITYORDERED)) %>% 
  arrange(desc(Total_Sold))

#Show most frequent customers
df %>% group_by(CUSTOMERNAME) %>% 
  summarise(Num_Sales = n()) %>% 
  arrange(desc(Num_Sales))

#Show highest earnings by customer
df %>% group_by(CUSTOMERNAME) %>% 
  summarise(Total_Value = sum(SALES)) %>% 
  arrange(desc(Total_Value))

