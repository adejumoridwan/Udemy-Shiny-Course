# library(shiny)
# library(shinythemes)
# 
# ui <- fluidPage(
#   theme = shinytheme("cerulean"),  # Applying a pre-built theme
#   
#   titlePanel("Shiny Themes Example"),
#   
#   sidebarLayout(
#     sidebarPanel(
#       sliderInput("obs", "Number of Observations:", 1, 100, 50)
#     ),
#     mainPanel(
#       plotOutput("histPlot")
#     )
#   )
# )
# 
# server <- function(input, output, session) {
#   output$histPlot <- renderPlot({
#     hist(rnorm(input$obs), col = "steelblue", main = "Histogram of Random Numbers")
#   })
# }
# 
# shinyApp(ui, server)
# library(shiny)
# library(shinythemes)
# 
# ui <- fluidPage(
#   titlePanel("Interactive Theme Selector"),
#   
#   sidebarLayout(
#     sidebarPanel(
#       selectInput("themeChoice", "Choose a theme:",
#                   choices = c("cerulean", "cosmo", "flatly", "journal", "darkly", "slate"))
#     ),
#     mainPanel(
#       uiOutput("dynamicTheme"),
#       plotOutput("histPlot")
#     )
#   )
# )
# 
# server <- function(input, output, session) {
#   
#   # Dynamically change theme
#   output$dynamicTheme <- renderUI({
#     fluidPage(theme = shinytheme(input$themeChoice))
#   })
#   
#   output$histPlot <- renderPlot({
#     hist(rnorm(50), col = "tomato", main = paste("Current Theme:", input$themeChoice))
#   })
# }
# 
# shinyApp(ui, server)
# 
# library(shiny)
# library(shinythemes)
# 
# ui <- fluidPage(
#   titlePanel("Interactive Theme Selector"),
#   
#   sidebarLayout(
#     sidebarPanel(
#       selectInput("themeChoice", "Choose a theme:",
#                   choices = c("cerulean", "cosmo", "flatly", "journal", "darkly", "slate"))
#     ),
#     mainPanel(
#       uiOutput("dynamicTheme"),
#       plotOutput("histPlot")
#     )
#   )
# )
# 
# server <- function(input, output, session) {
#   
#   # Dynamically change theme
#   output$dynamicTheme <- renderUI({
#     fluidPage(theme = shinytheme(input$themeChoice))
#   })
#   
#   output$histPlot <- renderPlot({
#     hist(rnorm(50), col = "tomato", main = paste("Current Theme:", input$themeChoice))
#   })
# }
# 
# shinyApp(ui, server)

