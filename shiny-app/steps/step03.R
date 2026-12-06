library(shiny)
library(ggplot2)

samples       <- readRDS("data/samples.rds")
library_sizes <- readRDS("data/library_sizes.rds")

ui <- fluidPage(
  titlePanel("Airway dashboard: what does dexamethasone do to cells?"),
  tabsetPanel(
    tabPanel("About",
      p("Airway smooth muscle cells from 4 donors, untreated or treated with dexamethasone."),
      p("RNA-seq data: Himes et al. 2014, Bioconductor package airway.")
    ),
    tabPanel("Samples", tableOutput("samples_table")),
    tabPanel("Quality", plotOutput("library_plot"))
  )
)

server <- function(input, output) {
  output$samples_table <- renderTable(samples)

  output$library_plot <- renderPlot({
    ggplot(library_sizes, aes(x = sample, y = million_reads, fill = dex)) +
      geom_col() +
      labs(x = NULL, y = "million reads") +
      theme_minimal(base_size = 14)
  })
}

shinyApp(ui, server)
