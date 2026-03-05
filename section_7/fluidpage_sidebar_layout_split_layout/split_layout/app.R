# ============================================================
# LECTURE 32 - Part 5: splitLayout()
# Splits output into equal-width columns.
# Great for comparing multiple plots/outputs side by side.
# ============================================================

library(shiny)

ui <- fluidPage(
  titlePanel("splitLayout() Demo"),
  
  sidebarLayout(
    sidebarPanel(
      h4("Shared Controls"),
      sliderInput("n_points", "Number of Points:",
                  min = 20, max = 300, value = 100),
      selectInput("color1", "Plot 1 Color:",
                  choices = c("steelblue", "tomato", "seagreen", "purple")),
      selectInput("color2", "Plot 2 Color:",
                  choices = c("tomato", "steelblue", "seagreen", "purple"),
                  selected = "tomato"),
      selectInput("color3", "Plot 3 Color:",
                  choices = c("seagreen", "steelblue", "tomato", "purple"),
                  selected = "seagreen")
    ),
    
    mainPanel(
      h4("Three Plots in splitLayout()"),
      
      # splitLayout divides the space equally among its children
      splitLayout(
        cellWidths = c("33%", "33%", "34%"),   # custom widths
        
        plotOutput("plot1", height = "250px"),
        plotOutput("plot2", height = "250px"),
        plotOutput("plot3", height = "250px")
      ),
      
      hr(),
      h5("Note: splitLayout vs fluidRow+column"),
      p("splitLayout is simpler but less flexible than fluidRow + column.")
    )
  )
)

server <- function(input, output) {
  
  # Shared reactive data
  x_data <- reactive(rnorm(input$n_points))
  y_data <- reactive(rnorm(input$n_points))
  
  output$plot1 <- renderPlot({
    hist(x_data(), 
         col = input$color1, border = "white",
         main = "Histogram", xlab = "x")
  })
  
  output$plot2 <- renderPlot({
    plot(x_data(), y_data(),
         col = input$color2, pch = 19,
         main = "Scatter Plot", xlab = "x", ylab = "y")
  })
  
  output$plot3 <- renderPlot({
    plot(density(x_data()),
         col = input$color3, lwd = 2,
         main = "Density Plot", xlab = "x")
    polygon(density(x_data()), 
            col = adjustcolor(input$color3, alpha = 0.3))
  })
}

shinyApp(ui, server)