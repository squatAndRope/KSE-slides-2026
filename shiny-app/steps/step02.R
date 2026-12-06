library(shiny)

samples       <- readRDS("data/samples.rds")

ui <- fluidPage(
  titlePanel("Airway dashboard: what does dexamethasone do to cells?"),
  tabsetPanel(
    tabPanel("About",
      p("Airway smooth muscle cells from 4 donors, untreated or treated with dexamethasone."),
      p("RNA-seq data: Himes et al. 2014, Bioconductor package airway.")
    ),
    tabPanel("Samples", tableOutput("samples_table"))
  )
)

server <- function(input, output) {
  output$samples_table <- renderTable(samples)
}

shinyApp(ui, server)
