# ============================================================
# LECTURE 32 - Part 4: sidebarLayout position argument
# By default, sidebar is on the LEFT.
# Use position = "right" to flip it.
# ============================================================

library(shiny)

ui <- fluidPage(
  titlePanel("Sidebar on the RIGHT"),
  
  sidebarLayout(
    position = "right",   # <--- sidebar moves to the right!
    
    sidebarPanel(
      h4("Right-Side Panel"),
      numericInput("n", "Sample Size:", value = 100, min = 10, max = 500),
      selectInput("dist", "Distribution:",
                  choices = c("Normal" = "norm",
                              "Uniform" = "unif",
                              "Exponential" = "exp")),
      actionButton("generate", "Generate Data", class = "btn-primary")
    ),
    
    mainPanel(
      plotOutput("dist_plot"),
      verbatimTextOutput("dist_summary")
    )
  )
)

server <- function(input, output) {
  
  data <- eventReactive(input$generate, {
    switch(input$dist,
           "norm" = rnorm(input$n),
           "unif" = runif(input$n),
           "exp"  = rexp(input$n))
  })
  
  output$dist_plot <- renderPlot({
    req(data())
    hist(data(), 
         col = "mediumpurple",
         border = "white",
         main = paste("Sample from", input$dist, "distribution (n =", input$n, ")"),
         xlab = "Value")
  })
  
  output$dist_summary <- renderPrint({
    req(data())
    summary(data())
  })
}

shinyApp(ui, server)