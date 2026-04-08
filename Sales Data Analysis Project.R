library(tidyverse)

df <- read.csv2('sales_data_sample_raw_data.csv',header = TRUE,sep = ',')

#Show highest cummulative sales earnings by product code
df$SALES <- as.numeric(df$SALES)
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

#Show highest number of orders by country
df %>% group_by(COUNTRY) %>% 
  summarise(Num_Sales = n()) %>% 
  arrange(desc(Num_Sales))

#Show highest number of orders by state
df_filtered <- df[df$COUNTRY == 'USA',]
df_filtered %>% group_by(STATE) %>% 
  summarise(Num_Sales = n()) %>% 
  arrange(desc(Num_Sales))

#Show highest number of orders by city
df_filtered2 <- df_filtered[df$STATE == 'CA',]
df_filtered2 %>% group_by(CITY) %>% 
  summarise(Num_Sales = n()) %>% 
  arrange(desc(Num_Sales))