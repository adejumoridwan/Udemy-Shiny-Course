# library(shiny)
# 
# ui <- fluidPage(
#   titlePanel("Using tabsetPanel() and tabPanel()"),
# 
#   # Tabset Panel
#   tabsetPanel(
#     tabPanel("Tab 1",
#              h3("Welcome to Tab 1"),
#              p("This is some introductory content for Tab 1.")
#     ),
#     tabPanel("Tab 2",
#              h3("Insights in Tab 2"),
#              p("This tab could include plots or tables."),
#              plotOutput("plot1")
#     ),
#     tabPanel("Tab 3",
#              h3("About"),
#              p("This tab might contain instructions or help information.")
#     )
#   )
# )
# 
# server <- function(input, output, session) {
#   output$plot1 <- renderPlot({
#     plot(cars, main = "Speed vs Stopping Distance")
#   })
# }
# 
# shinyApp(ui, server)

library(shiny)

ui <- fluidPage(
  titlePanel("Interactive Tabs with Inputs"),
  
  tabsetPanel(
    tabPanel("Data Summary",
             sidebarLayout(
               sidebarPanel(
                 selectInput("dataset", "Choose dataset:",
                             choices = c("mtcars", "iris"))
               ),
               mainPanel(
                 tableOutput("summary")
               )
             )
    ),
    tabPanel("Visualization",
             sidebarLayout(
               sidebarPanel(
                 selectInput("xvar", "X-axis variable:", choices = names(mtcars)),
                 selectInput("yvar", "Y-axis variable:", choices = names(mtcars))
               ),
               mainPanel(
                 plotOutput("scatterPlot")
               )
             )
    )
  )
)

server <- function(input, output, session) {
  output$summary <- renderTable({
    if(input$dataset == "mtcars") {
      summary(mtcars)
    } else {
      summary(iris)
    }
  })
  
  output$scatterPlot <- renderPlot({
    plot(mtcars[[input$xvar]], mtcars[[input$yvar]],
         xlab = input$xvar, ylab = input$yvar,
         main = paste("Scatter Plot of", input$xvar, "vs", input$yvar))
  })
}

shinyApp(ui, server)