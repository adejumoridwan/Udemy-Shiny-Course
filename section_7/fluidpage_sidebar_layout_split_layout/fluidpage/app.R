# ============================================================
# LECTURE 32 - Part 1: fluidPage()
# fluidPage() creates a fluid grid layout that scales to fill
# the browser window automatically.
# ============================================================

library(shiny)

# --- Example 1: Basic fluidPage with a title and text ---
ui <- fluidPage(
  titlePanel("My First fluidPage App"),
  
  h3("Welcome to Shiny Layout Design"),
  p("This page uses fluidPage() which adapts to the browser window size."),
  
  # fluidRow() divides the page into rows
  fluidRow(
    # column() divides a row into Bootstrap 12-column grid
    column(4, 
           wellPanel(
             h4("Column 1 (width = 4)"),
             p("This is the first column.")
           )
    ),
    column(4, 
           wellPanel(
             h4("Column 2 (width = 4)"),
             p("This is the second column.")
           )
    ),
    column(4, 
           wellPanel(
             h4("Column 3 (width = 4)"),
             p("This is the third column.")
           )
    )
  )
)

server <- function(input, output) {}

shinyApp(ui, server)