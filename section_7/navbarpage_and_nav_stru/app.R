library(shiny)

ui <- navbarPage(
  title = "Navbar Example",
  
  tabPanel("Home",
           h2("Welcome to the Home Page"),
           p("This is the home page content.")
  ),
  
  tabPanel("Data",
           h2("Data Tab"),
           p("You could include datasets or tables here."),
           tableOutput("dataTable")
  ),
  
  tabPanel("Plots",
           h2("Plots Tab"),
           p("Visualizations go here."),
           plotOutput("plot1")
  ),
  
  tabPanel("About",
           h2("About this App"),
           p("Instructions, help, or app description can be placed here.")
  )
)

server <- function(input, output, session) {
  output$dataTable <- renderTable({
    head(mtcars)
  })
  
  output$plot1 <- renderPlot({
    plot(mtcars$wt, mtcars$mpg, main = "Weight vs MPG", xlab = "Weight", ylab = "MPG")
  })
}

shinyApp(ui, server)