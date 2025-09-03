library(readxl)
Blood <- read_excel("Blood.xlsx")
# This code makes R recognize the variable Blood_Type as 
# Qualitative/Categorical
Blood$Blood_Type <- as.factor(Blood$Blood_Type)
# Getting a Frequency Table for Blood$Blood_Type
t=table(Blood$Blood_Type)
# To see the Frequency Table
t
t_proportions<-t/sum(t)
t_proportions
#Create percentages after I have created my frequency table
t_percent <- 100*t/sum(t)
t_percent
# Create the table to format percentages
t_percent2<-paste0(round(t_percent,2), "%")
# Print table with variable name
names(t_percent2)<-names(t_percent)
t_percent2
# Creating a Pie Chart with slice labels and percentages
format_with_percent=format(t_percent,digits=3)
lbl=paste(c("A","AB","B","O"), format_with_percent,"%",sep=" ")
pie(t_percent, label = lbl,main = "Distribution of Blood Type for Sample of 50 Patients")
# Creating a Frequency Bar Graph with Main Title and x and y labels
barplot(t,main = "Distribution of Blood Type for Sample of 50",xlab = "Blood Type",ylab = "Number of
People")

