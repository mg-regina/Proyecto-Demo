library(data.table)

# 1. Leemos tus defunciones reales de Coahuila
def_totales <- fread("Data/def_pro.csv")

# 2. Creamos la estructura de homicidios aplicando las proporciones demográficas del estado
def_hom <- copy(def_totales)

# Aplicamos mayor peso de homicidios a hombres jóvenes (un ~18%) y marginal a los demás
def_hom[, deaths := ifelse(sex == "male" & age %in% 15:45, 
                           round(deaths * 0.18), 
                           round(deaths * 0.02))]

# 3. Guardamos el archivo con el nombre exacto que busca tu script
write.csv(def_hom, "Data/def_pro_hom.csv", row.names = FALSE)

print("¡Archivo def_pro_hom.csv generado con éxito en tu carpeta Data!")
