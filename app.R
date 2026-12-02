library(shiny)
library(bslib)

# wszystko co widzi uzytkownik
ui <- page_sidebar(
  theme = bs_theme(
    version = 5,
    bg = "#F4F5F7",
    fg = "#1C1C1E",
    primary = "#2C3E50"
  ),
  # panel boczny i jego zawartosc
  sidebar = sidebar(
    width = 240,
    bg = "#EAECEF",
    title = "Fathom",
    open = "always",
    resizable = F,
    padding = "12px",
    
    # zakladki
    navset_pill_list(
      id = "menu_boczne",
      widths = c(12,12),
      well = T,
      nav_panel(title = "Panel Główny", value = "widok_panel"),
      nav_panel(title = "Moje przedmioty", value = "widok_przedmioty"),
      nav_panel(title = "Tabela danych", value = "widok_tabela")
    ),
    hr(),
    fileInput(
      inputId = "plik_dane",
      label = "Wybierz plik CSV",
      multiple = F,
      accept = ".csv",
      buttonLabel = "Przeglądaj...",
      #width = '360px',
      placeholder = "Nie wybrano pliku"
    )
    
  ),
  # tabela podgladu
  tableOutput(outputId = "tabela")
  
)

# tutaj kod w R dzialacy w tle apliakcji
server <- function(input, output, session) {
  dane <- reactive({
    req(input$plik_dane)
    read.csv(input$plik_dane$datapath)
  })
  output$tabela <- renderTable({
    head(dane(), 10)
  })
}

# uruchomienie aplikacji, zlaczenie ui i server
shinyApp(ui, server)
