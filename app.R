#MAKING BASIC SHINY APP 
install.packages("shiny")
library(shiny)
library(ggplot2)


# importing dataset
marketing<- read.csv("Group4_Marketing_Campaigns.csv")


# - creating User Interface (UI) 
ui<- fluidPage(
  titlePanel("Marketing Campaign Analysis"),
  
  h3("Business Question"),
  p("Which marketing channels generate the most conversions for the money spent?"),
  
  h3("Dataset Description"),
  
  p("This dataset contains marketing campaign infomation,
    including marketing channels, audience types, spending,
    impressions, clicks, conversions, and conversion rates."),
  
  sliderInput("slider", "Choose what single Campaign ID to display", value = 1, min = 1, max = 120),
  tableOutput("table"),
  
  selectInput("variable","Select y-axis variable for box plot and summary statistics",
              choices = c("Spend", "Impressions",
                          "Clicks", "Conversions",
                          "Conversion_Rate")),
  
  h3("Summary Statistics for variable"),
  verbatimTextOutput("summary"),
  
  plotOutput("boxplot"),
  plotOutput("barplot")
  
  
)


# - server portion 
server <- function(input,output,session){
  output$summary <- renderPrint({
    summary(marketing[[input$variable]])
    })

#displays the single chosen Campaign ID
output$table <- renderTable({
  marketing[input$slider, ]
})


#generates bar plot with Spend on y-axis and Channel on x-axis
output$barplot <- renderPlot({
  ggplot(marketing, aes(x = Channel, y = Spend, fill = Channel)) +
    geom_col() + 
    labs(
      title = paste("Total", "Spend", "by Marketing Channel"),
      x = "Marketing Channel",
      y = "Spend"
    )
})
#Finding 1: The email marketing channel spent the most amount of money because
#this marketing channel had the largest bar in amount spent when compared to the
#other bars


#generates a box plot of selected variable by channel
output$boxplot <- renderPlot({
  ggplot(marketing, aes(x = Channel, y = .data[[input$variable]], fill = Channel)) +
    geom_boxplot() +
    labs(
      title = paste("Distribution of", input$variable, "by Marketing Channel"),
      x = "Marketing Channel",
      y = input$variable
    )
})
#Finding 2: The social marketing channel had the highest mean conversion rate 
#because the social box plot had the highest mean line compared to the other box
#plots

#Business Recommendation: This business should spend more money on their social
#marketing channels because this marketing channel generates the most
#conversions for the amount spent; this is the decision that would drive the
#highest amount of revenue for the least investment.

}  

shinyApp(ui, server)
# !!! to run the shiny app, run command above!!!
  


