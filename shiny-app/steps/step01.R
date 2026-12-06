library(shiny)

ui <- fluidPage(
  titlePanel("Airway dashboard: what does dexamethasone do to cells?"),
  tabsetPanel(
    tabPanel("About",
      p("Airway smooth muscle cells from 4 donors, untreated or treated with dexamethasone."),
      p("RNA-seq data: Himes et al. 2014, Bioconductor package airway.")
    )
  )
)

server <- function(input, output) {
}

shinyApp(ui, server)
