# ============================================================
# LECTURE 32 - Part 2: fluidPage + fluidRow + column
# The Bootstrap 12-column grid system allows flexible layouts.
# Column widths must sum to 12 per row.
# ============================================================

library(shiny)
library(ggplot2)

ui <- fluidPage(
  titlePanel("fluidPage Grid System Demo"),
  
  # Row 1: Controls
  fluidRow(
    column(3,
           wellPanel(
             h4("Controls"),
             selectInput("dataset", "Choose Dataset:",
                         choices = c("mtcars", "iris", "pressure")),
             sliderInput("obs", "Number of Observations:",
                         min = 5, max = 50, value = 20)
           )
    ),
    column(9,
           h4("Data Table"),
           tableOutput("table")
    )
  ),
  
  hr(), # horizontal rule separator
  
  # Row 2: Plots side by side
  fluidRow(
    column(6,
           h4("Plot 1: Histogram"),
           plotOutput("hist")
    ),
    column(6,
           h4("Plot 2: Scatter Plot"),
           plotOutput("scatter")
    )
  )
)

server <- function(input, output) {
  
  # Reactive dataset selection
  selected_data <- reactive({
    switch(input$dataset,
           "mtcars" = mtcars,
           "iris"   = iris,
           "pressure" = pressure)
  })
  
  output$table <- renderTable({
    head(selected_data(), input$obs)
  })
  
  output$hist <- renderPlot({
    df <- selected_data()
    num_col <- df[[1]]  # first numeric column
    hist(num_col, 
         main = paste("Histogram of", names(df)[1]),
         col = "steelblue", border = "white",
         xlab = names(df)[1])
  })
  
  output$scatter <- renderPlot({
    df <- selected_data()
    if (ncol(df) >= 2) {
      plot(df[[1]], df[[2]],
           main = paste(names(df)[1], "vs", names(df)[2]),
           xlab = names(df)[1], ylab = names(df)[2],
           col = "tomato", pch = 19)
    }
  })
}

shinyApp(ui, server)