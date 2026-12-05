#MAKING BASIC SHINY APP 
install.packages("shiny")
library(shiny)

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
  
  sliderInput("slider", "Campaign ID", value = 1, min = 1, max = 120),
  
  selectInput("variable","select a variable",
              choices = c("Spend", "Impressions",
                          "Clicks", "Conversions",
                          "Conversion_Rate")),
  
  verbatimTextOutput("summary"),
  tableOutput("table")
  
)


# - server portion 
server <- function(input,output,session){
  output$summary <- renderPrint({
    summary(marketing[[input$variable]])
    })

output$table <- renderTable({
  head(marketing)
})
}  

shinyApp(ui, server)
# !!! to run the shiny app, run command above!!!
  


