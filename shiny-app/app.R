library(shiny)
library(dplyr)
library(ggplot2)

de_table    <- readRDS("data/de_table.rds")
gene_counts <- readRDS("data/gene_counts.rds")
samples     <- readRDS("data/samples.rds")

ui <- fluidPage(
  titlePanel("Airway explorer: what does dexamethasone do?"),
  sidebarLayout(
    sidebarPanel(
      sliderInput("padj_cut", "Adjusted p-value below",
                  min = 0.001, max = 0.1, value = 0.05),
      sliderInput("lfc_cut", "At least this |log2 fold change|",
                  min = 0, max = 3, value = 1, step = 0.5),
      textOutput("n_genes"),
      selectInput("gene", "Look at one gene", choices = head(de_table$symbol, 200)),
      downloadButton("download", "Download the table")
    ),
    mainPanel(
      tabsetPanel(
        tabPanel("Volcano",  plotOutput("volcano")),
        tabPanel("One gene", plotOutput("gene_plot")),
        tabPanel("Table",    DT::DTOutput("table"))
      )
    )
  )
)

server <- function(input, output) {
  significant <- reactive({
    de_table |>
      filter(padj < input$padj_cut, abs(log2FoldChange) >= input$lfc_cut)
  })

  output$n_genes <- renderText({
    paste(nrow(significant()), "genes pass the filters")
  })
  output$table <- DT::renderDT({
    DT::datatable(significant(), rownames = FALSE) |>
      DT::formatRound(c("baseMean", "log2FoldChange"), 2) |>
      DT::formatSignif("padj", 3)
  })
  output$volcano <- renderPlot({
    ggplot(de_table, aes(x = log2FoldChange, y = -log10(padj))) +
      geom_point(colour = "grey70", size = 0.6) +
      geom_point(data = significant(), colour = "firebrick", size = 0.8) +
      theme_minimal(base_size = 14)
  })
  output$gene_plot <- renderPlot({
    gene_id  <- de_table$gene_id[de_table$symbol == input$gene]
    one_gene <- data.frame(samples, count = gene_counts[gene_id, ])
    ggplot(one_gene, aes(x = dex, y = count, colour = cell)) +
      geom_point(size = 4) +
      scale_y_log10() +
      labs(title = input$gene, y = "normalised count (log scale)") +
      theme_minimal(base_size = 14)
  })
  output$download <- downloadHandler(
    filename = function() "significant_genes.csv",
    content  = function(file) write.csv(significant(), file, row.names = FALSE)
  )
}

shinyApp(ui, server)
