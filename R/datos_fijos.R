library(shiny)
library(ggplot2)

# -------------------------------
# DATOS YA DEFINIDOS
# -------------------------------
datos_fijos <- data.frame(
  Ciudad = c("Quito", "Loja", "Cuenca", "Quito", "Loja", "Cuenca"),
  Sexo = c("Hombre", "Hombre", "Hombre", "Mujer", "Mujer", "Mujer"),
  Masculinidad = c(80, 75, 85, 60, 55, 65)
)

# -------------------------------
# INTERFAZ
# -------------------------------
ui <- fluidPage(
  titlePanel("Gráfico con datos ya definidos (Ciudad, Sexo, Masculinidad)"),

  sidebarLayout(
    sidebarPanel(
      h4("Selecciona tus variables:"),

      selectInput("ciudad", "Variable: Ciudad",
                  choices = names(datos_fijos), selected = "Ciudad"),

      selectInput("sexo", "Variable: Sexo",
                  choices = names(datos_fijos), selected = "Sexo"),

      selectInput("masc", "Variable: Masculinidad",
                  choices = names(datos_fijos), selected = "Masculinidad"),

      selectInput("color", "Color del gráfico:",
                  choices = c("red", "blue", "green", "purple", "orange"))
    ),

    mainPanel(
      tableOutput("tabla"),
      plotOutput("grafico")
    )
  )
)

# -------------------------------
# SERVIDOR
# -------------------------------
server <- function(input, output) {

  # Mostrar tabla
  output$tabla <- renderTable({
    datos_fijos
  })

  # Graficar
  output$grafico <- renderPlot({

    ggplot(datos_fijos, aes_string(
      x = input$ciudad,
      y = input$masc
    )) +
      geom_point(aes_string(color = input$sexo), size = 4) +
      geom_line(aes_string(group = input$sexo, color = input$sexo), size = 1) +
      theme_minimal() +
      labs(
        title = "Relación entre Ciudad, Sexo y Masculinidad",
        x = input$ciudad,
        y = input$masc,
        color = input$sexo
      ) +
      scale_color_manual(values = c(
        Hombre = input$color,
        Mujer = input$color
      ))
  })
}

# -------------------------------
# EJECUTAR APP
# -------------------------------
shinyApp(ui,server)

