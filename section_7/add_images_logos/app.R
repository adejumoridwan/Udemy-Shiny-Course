# library(shiny)
# 
# ui <- fluidPage(
#   # App title
#   titlePanel("Images and Logos"),
#   
#   # Adding a logo at the top
#   tags$img(src = "logo.png", height = "100px"),
#   
#   br(), br(),
#   
#   # Main content
#   h2("Welcome to Our Shiny App"),
#   p("We can include images, logos, and style them using CSS."),
#   
#   # Image in the main content
#   tags$img(src = "example_image.jpg", width = "400px")
# )
# 
# server <- function(input, output, session) {
#   # Nothing dynamic for now
# }
# 
# shinyApp(ui, server)

# library(shiny)
# 
# ui <- fluidPage(
#   # Include custom CSS
#   tags$head(
#     tags$style(HTML("
#       body {
#         background-color: #f0f8ff;
#         font-family: Arial, sans-serif;
#       }
#       h2 {
#         color: #2e8b57;
#       }
#       .highlight {
#         background-color: #ffebcd;
#         padding: 10px;
#         border-radius: 5px;
#       }
#     "))
#   ),
#   
#   titlePanel("Shiny App with Custom Styling"),
#   
#   h2("Stylish Section"),
#   div(class = "highlight",
#       p("This section is highlighted using custom CSS.")
#   ),
#   
#   tags$img(src = "logo.png", height = "80px")
# )
# 
# server <- function(input, output, session) {}
# 
# shinyApp(ui, server)

library(shiny)

ui <- navbarPage(
  title = div(tags$img(src = "logo.png", height = "50px"), "My App"),
  theme = shinythemes::shinytheme("cerulean"),
  
  tabPanel("Home",
           h2("Welcome!"),
           p("This is the home page with a logo and styled background.")
  ),
  
  tabPanel("Gallery",
           tags$img(src = "example_image.jpg", width = "300px"),
           div(class = "highlight", p("CSS can make this section pop!"))
  )
)

server <- function(input, output, session) {}

shinyApp(ui, server)