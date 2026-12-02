library(shiny)
library(bslib)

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
  navset_hidden(
    id = "zawartosc_zakladek",

    # "Panel glowny"
    nav_panel_hidden(
      value = "widok_panel",
      h3("Podsumowanie"),

      # podstawowa analiza danych
      textOutput(outputId = "laczny_czas")
    ),

    nav_panel_hidden(
      value = "widok_przedmioty",
      h2("tu widok przedmiotow")
    ),

    nav_panel_hidden(
      value = "widok_tabela",
      h2("tu widok tabeli"),

      # tabela podgladu
      tableOutput(outputId = "tabela")
    )
  )
)

server <- function(input, output, session) {

   # przelaczanie sie miedzy zakladkami
  observeEvent(input$menu_boczne, {
    nav_select(id = "zawartosc_zakladek", selected = input$menu_boczne)
  })

  # reaktywne wczytanie danych po wybraniu pliku CSV
  dane <- reactive({
    req(input$plik_dane)
    read.csv(input$plik_dane$datapath)
  })
  
  # renderowanie tabeli podgladu
  output$tabela <- renderTable({
    df <- dane()
    
    head(df, 10)
  })

  output$laczny_czas <- renderText({
    df <- dane()
    minuty <- sum(df$duration_min)
    godziny <- round(minuty / 60, digits = 2)

    paste("Łączny czas nauki: ", godziny, "h.")
  })
}

shinyApp(ui, server)