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
  
  sliderInput("slider", "amount of Campaign IDs to display", value = 1, min = 1, max = 120),
  
  selectInput("variable","select y-axis variable for box plot and summary",
              choices = c("Spend", "Impressions",
                          "Clicks", "Conversions",
                          "Conversion_Rate")),
  
  verbatimTextOutput("summary"),
  tableOutput("table"),
  plotOutput("boxplot"),
  plotOutput("barplot")
  
  
)


# - server portion 
server <- function(input,output,session){
  output$summary <- renderPrint({
    summary(marketing[[input$variable]])
    })

#displays rows up to chosen Campaign ID
output$table <- renderTable({
  marketing[1:input$slider, ]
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

}  

shinyApp(ui, server)
# !!! to run the shiny app, run command above!!!
  


