library(shiny)
library(ggplot2)
library(dplyr)

samples       <- readRDS("data/samples.rds")
library_sizes <- readRDS("data/library_sizes.rds")
pca           <- readRDS("data/pca.rds")
de_table      <- readRDS("data/de_table.rds")
gene_counts   <- readRDS("data/gene_counts.rds")
go_terms      <- readRDS("data/go_terms.rds")

ui <- fluidPage(
  titlePanel("Airway dashboard: what does dexamethasone do to cells?"),
  tabsetPanel(
    tabPanel("About",
      p("Airway smooth muscle cells from 4 donors, untreated or treated with dexamethasone."),
      p("RNA-seq data: Himes et al. 2014, Bioconductor package airway.")
    ),
    tabPanel("Samples", tableOutput("samples_table")),
    tabPanel("Quality", plotOutput("library_plot")),
    tabPanel("PCA",
      radioButtons("colour_by", "Colour by", choices = c("dex", "cell"), inline = TRUE),
      plotOutput("pca_plot")
    ),
    tabPanel("Volcano",
      sliderInput("padj_cut", "Adjusted p-value below",
                  min = 0.001, max = 0.1, value = 0.05),
      sliderInput("lfc_cut", "At least this |log2 fold change|",
                  min = 0, max = 3, value = 1, step = 0.5),
      textOutput("n_genes"),
      plotOutput("volcano")
    ),
    tabPanel("Table",
      downloadButton("download", "Download these genes"),
      DT::DTOutput("table")
    ),
    tabPanel("One gene",
      selectInput("gene", "Gene", choices = head(de_table$symbol, 200)),
      plotOutput("gene_plot")
    ),
    tabPanel("Functions",
      radioButtons("direction", "Genes that went", choices = c("up", "down"), inline = TRUE),
      plotOutput("go_plot")
    )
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

  output$pca_plot <- renderPlot({
    ggplot(pca, aes(x = PC1, y = PC2, colour = .data[[input$colour_by]])) +
      geom_point(size = 5) +
      theme_minimal(base_size = 14)
  })

  significant <- reactive({
    de_table |>
      filter(padj < input$padj_cut, abs(log2FoldChange) >= input$lfc_cut)
  })

  output$n_genes <- renderText({
    paste(nrow(significant()), "genes pass the filters")
  })

  output$volcano <- renderPlot({
    ggplot(de_table, aes(x = log2FoldChange, y = -log10(padj))) +
      geom_point(colour = "grey70", size = 0.6) +
      geom_point(data = significant(), colour = "firebrick", size = 0.8) +
      theme_minimal(base_size = 14)
  })

  output$table <- DT::renderDT({
    DT::datatable(significant(), rownames = FALSE) |>
      DT::formatRound(c("baseMean", "log2FoldChange"), 2) |>
      DT::formatSignif("padj", 3)
  })

  output$download <- downloadHandler(
    filename = function() "significant_genes.csv",
    content  = function(file) write.csv(significant(), file, row.names = FALSE)
  )

  output$gene_plot <- renderPlot({
    gene_id  <- de_table$gene_id[de_table$symbol == input$gene]
    one_gene <- data.frame(samples, count = gene_counts[gene_id, ])
    ggplot(one_gene, aes(x = dex, y = count, colour = cell)) +
      geom_point(size = 4) +
      scale_y_log10() +
      labs(title = input$gene, y = "normalised count (log scale)") +
      theme_minimal(base_size = 14)
  })

  output$go_plot <- renderPlot({
    top_terms <- go_terms |>
      filter(direction == input$direction) |>
      head(10)
    ggplot(top_terms, aes(x = Count, y = reorder(Description, Count))) +
      geom_col(fill = "steelblue") +
      labs(x = "number of genes", y = NULL) +
      theme_minimal(base_size = 14)
  })
}

shinyApp(ui, server)
