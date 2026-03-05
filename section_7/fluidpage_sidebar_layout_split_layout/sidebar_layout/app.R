# ============================================================
# LECTURE 32 - Part 3: sidebarLayout()
# The most common Shiny layout pattern.
# Consists of: sidebarPanel() + mainPanel()
# ============================================================

library(shiny)

ui <- fluidPage(
  titlePanel("sidebarLayout() Demo"),
  
  sidebarLayout(
    
    # --- LEFT SIDE: Inputs ---
    sidebarPanel(
      h4("Input Controls"),
      
      radioButtons("plot_type", "Choose Plot Type:",
                   choices = c("Histogram" = "hist",
                               "Boxplot"   = "box",
                               "Density"   = "density")),
      
      selectInput("variable", "Select Variable (mtcars):",
                  choices = names(mtcars)),
      
      sliderInput("bins", "Number of Bins (Histogram only):",
                  min = 5, max = 50, value = 20),
      
      checkboxInput("show_rug", "Show Rug Plot", value = FALSE),
      
      hr(),
      helpText("Data source: mtcars dataset (R built-in)")
    ),
    
    # --- RIGHT SIDE: Outputs ---
    mainPanel(
      h4("Visualization Output"),
      plotOutput("main_plot", height = "400px"),
      hr(),
      verbatimTextOutput("summary_stats")
    )
  )
)

server <- function(input, output) {
  
  output$main_plot <- renderPlot({
    x <- mtcars[[input$variable]]
    
    if (input$plot_type == "hist") {
      hist(x, 
           breaks = input$bins,
           main = paste("Histogram of", input$variable),
           xlab = input$variable,
           col = "#4C72B0", border = "white")
      if (input$show_rug) rug(x)
      
    } else if (input$plot_type == "box") {
      boxplot(x,
              main = paste("Boxplot of", input$variable),
              ylab = input$variable,
              col = "#55A868", border = "#333")
      if (input$show_rug) stripchart(x, vertical = TRUE, 
                                     method = "jitter", add = TRUE,
                                     pch = 21, col = "red")
      
    } else if (input$plot_type == "density") {
      plot(density(x),
           main = paste("Density Plot of", input$variable),
           xlab = input$variable,
           col = "#C44E52", lwd = 2)
      polygon(density(x), col = adjustcolor("#C44E52", alpha = 0.3))
      if (input$show_rug) rug(x)
    }
  })
  
  output$summary_stats <- renderPrint({
    cat("Summary Statistics for:", input$variable, "\n")
    cat(rep("-", 35), "\n", sep = "")
    print(summary(mtcars[[input$variable]]))
  })
}

shinyApp(ui, server)