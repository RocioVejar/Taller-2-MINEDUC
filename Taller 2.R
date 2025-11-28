# Utilizar las siguientes librerias
install.packages(c(
  "shiny",
  "shinydashboard",
  "shinydashboardPlus",
  "ggplot2",
  "dplyr",
  "DT",
  "plotly"

))
library(shiny)
library(shinydashboard)
library(shinydashboardPlus)  
library(ggplot2)
library(dplyr)
library(DT)
library(plotly)


basemineduc<-readRDS("mineduc_paes.rds")
names(basemineduc)
set.seed(123)
mineduccorta <- basemineduc %>% 
  slice_sample(n = 3000)


ui <- dashboardPage(
  dashboardHeader(title = "Hackaton"),
  dashboardSidebar(
    sidebarMenu(
      menuItem("Pestaña 1 - Dash Board Principales", tabName = "Boxes", icon = icon("chart-bar")),
      menuItem("Pestaña 2 - Tabla Completa", tabName = "Tabla de base PAES", icon = icon("table")), 
      menuItem("Pestaña 3 - Código del proyecto", tabName = "Codigo utilizado", icon = icon("code"))
    )),
tabItems(
  tabItem(tabName="Boxes",
          fluidRow(
            box(title="Lenguaje vs historia", 
            status = "primary", 
            solidHeader = TRUE,
            width = 6,
            boxSidebar(
              id= "caja_humanista",
              width = 40, 
              startOpen = FALSE,
              sliderInput(        
                inputId = "alpha_puntos",
                label   = "Transparencia:",
                min     = 0,
                max     = 1,
                value   = 0.7,
                step    = 0.05
              ),
              selectInput(
                inputId = "color",
                label = "color de box:",
                choices = c("blue","yellow","pink","orange","red","green"),
                selected = "orange"
              ),
              checkboxInput(
                inputId = "mostrar_lm",
                label = "Ver regresión",
                value = TRUE
              )
              ),
            
            plotlyOutput("plot_hum")
            
            ), 
            
            box(title="matemática1 vs matemática2", 
                   status = "primary", 
                   solidHeader = TRUE,
                   width = 6,
                   boxSidebar(
                     id= "caja_mat1",
                     width = 40, 
                     startOpen = FALSE,
                     sliderInput(        
                       inputId = "alpha_mat",
                       label   = "Transparencia:",
                       min     = 0,
                       max     = 1,
                       value   = 0.7,
                       step    = 0.05
                     ),
                     selectInput(
                       inputId = "color_mat",
                       label = "color de box:",
                       choices = c("blue","yellow","pink","orange","red","green"),
                       selected = "pink"
                     ),
                     checkboxInput(
                       inputId = "mostrar_linea",
                       label = "Ver regresión",
                       value = TRUE
                     )
                   ),
                   
                   plotlyOutput("plot_math")
            ), 
            box(
              title = "Tabla_grupal",
              status = "info",
              solidHeader = TRUE,
              width = 12,
              collapsible = TRUE,
              DTOutput("tabla_grupal")
            )
            
            )
            
            ),
  tabItem(
    tabName = "Tabla de base PAES",
    fluidRow(
      box(
        title = "Datos completos PAES (limpios)",
        status = "primary",
        solidHeader = TRUE,
        width = 12,
        
        DTOutput("Tabla de base PAES")
    
      )
    )
  ),
  
  tabItem(
    tabName = "Codigo utilizado",
  fluidRow(
    box(title = "codigo_APP"),
    width=12, 
    solidHeader=TRUE,
    verbatimTextOutput("codigo_shiny")
  ))
  )
  )
      
server<-function(input,output,session) {}
shinyApp(ui,server)

  









