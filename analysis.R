#wczytanie danych
file_path <- "C:/Users/Nitro/Desktop/BIEZACE/CS/API_EN.ATM.CO2E.PC_DS2_en_csv_v2_9908938.csv"
df <- read.csv(file_path, skip = 4)

#Wybór danych dla Algierii
alg <- df[df$Country.Name == "Algeria", ]

#info o danych
str(alg)
summary(alg)
colSums(is.na(alg))

alg

#kolumny reprezentujace lata 
year_cols <- names(alg)[grepl("^X[0-9]{4}$", names(alg))]

#wybieranie lat bez NA
valid_years <- year_cols[colSums(is.na(alg[year_cols])) == 0]

#konwersja lat i wartości emisji
years <- as.numeric(sub("X", "", valid_years))
emisja <- as.numeric(alg[valid_years])

#tworzenie tabelę rok–emisja
eda_df <- data.frame(
  Rok = years,
  Emisja = emisja
)
head(eda_df)

#EDA 
hist(eda_df$Emisja,
     main = "Histogram emisji CO2 – Algeria (1960–2014)",
     xlab = "Emisja CO2 per capita",
     ylab = "Częstość",
     col = "lightblue",
     border = "white")

boxplot(eda_df$Emisja,
        main = "Boxplot emisji CO2 – Algeria",
        ylab = "Emisja CO2 per capita",
        col = "lightgreen",
        horizontal = TRUE)

points(eda_df$Emisja, rep(1, length(eda_df$Emisja)), 
       col = "darkgreen", pch = 19)

plot(eda_df$Rok, eda_df$Emisja,
     type = "l",
     main = "Trend emisji CO2 – Algeria (1960–2014)",
     xlab = "Rok",
     ylab = "Emisja CO2 per capita",
     col = "blue",
     lwd = 2)

plot(density(eda_df$Emisja),
     main = "Rozkład emisji CO2 – Algeria (1960–2014)",
     xlab = "Emisja CO2 per capita",
     col = "red",
     lwd = 2)

#sprawdzenie outlierow metoda 1.5 * IQR
Q1 <- quantile(eda_df$Emisja, 0.25)
Q3 <- quantile(eda_df$Emisja, 0.75)
IQR_val <- IQR(eda_df$Emisja)

dolna_granica <- Q1 - 1.5 * IQR_val
gorna_granica <- Q3 + 1.5 * IQR_val

dolna_granica
gorna_granica
#wypisanie outlierow
outliers <- eda_df$Emisja[eda_df$Emisja < dolna_granica | eda_df$Emisja > gorna_granica]
outliers #brak outlierow

#korelacja rok-emisja
cor(eda_df$Rok, eda_df$Emisja, method = "pearson")
plot(eda_df$Rok, eda_df$Emisja,
     pch = 19,
     col = "darkblue",
     main = "Korelacja rok–emisja CO2 – Algeria",
     xlab = "Rok",
     ylab = "Emisja CO2 per capita")

abline(lm(Emisja ~ Rok, data = eda_df), col = "red", lwd = 2)

#preprocessing
#brak outlierow
#nie wykonujemy transformacji
#usuwamy NA usuwając metodą row delection
#usuwając dane od 2014 wzwyż


#podzial danych na train/test
train <- eda_df[eda_df$Rok <= 2010, ]
test  <- eda_df[eda_df$Rok > 2010, ]

train
test
#zgodnie z wymaganiami projektu oraz zasadami analizy szeregów czasowych, 
#zbior treningowy obejmuje lata 1960-2010
#zbior testowy obejmuje lata 2011-2014
#zbior testowy słuzy do oceny jakosci predykcji modeli regresyjnych i czasowych.

#Model I - Regresja liniowa
m1 <- lm(Emisja ~ Rok, data = train)
summary(m1)

#dopasowanie modelu
plot(train$Rok, train$Emisja,
     main = "Dopasowanie regresji liniowej",
     xlab = "Rok", ylab = "Emisja CO₂", pch = 19, col = "blue")

lines(train$Rok, m1$fitted.values, col = "red", lwd = 2)
legend("topleft", legend = c("Dane", "Model"),
       col = c("blue", "red"), pch = c(19, NA), lty = c(NA, 1))

#diagnostyka reszt
hist(m1$residuals,
     main = "Histogram reszt modelu M1",
     xlab = "Reszty")

acf(m1$residuals, main = "ACF reszt – M1")
pacf(m1$residuals, main = "PACF reszt – M1")

plot(m1$fitted.values, m1$residuals,
     main = "Reszty vs dopasowane – M1",
     xlab = "Dopasowane", ylab = "Reszty", pch = 19)
abline(h = 0, col = "red", lwd = 2)

pred_m1 <- predict(m1, newdata = test)

#metryki na zbiorze testowym
library(MLmetrics)

MAPE_m1 <- MAPE(pred_m1, test$Emisja)
RMSE_m1 <- RMSE(pred_m1, test$Emisja)
MAE_m1  <- MAE(pred_m1,  test$Emisja)

AIC_m1 <- AIC(m1)
BIC_m1 <- BIC(m1)

cat("=== PODSUMOWANIE MODEL 1 ===\n")
cat("MAPE:", MAPE_m1, "\n")
cat("RMSE:", RMSE_m1, "\n")
cat("MAE:", MAE_m1, "\n")
cat("AIC:", AIC_m1, "\n")
cat("BIC:", BIC_m1, "\n")


#Model 2 - ARIMA
#dane czasowe z treningu
library(forecast)

ts_train <- ts(train$Emisja, start = min(train$Rok), end = max(train$Rok), frequency = 1)
ts_test <- test$Emisja

#dopasowanie ARIMA (auto)
model_arima <- auto.arima(ts_train)
model_arima   #pokazuje model, rzędy ARIMA(p,d,q)

#diagnostyka reszt
checkresiduals(model_arima)  

#diagnostyka reszt
acf(model_arima$residuals, main = "ACF reszt — ARIMA")
pacf(model_arima$residuals, main = "PACF reszt — ARIMA")
hist(model_arima$residuals,
     main = "Histogram reszt — ARIMA", xlab = "Reszty"  )

#prognoza 4 lata
forecast_arima <- forecast(model_arima, h = 4)
forecast_arima

#wykres
plot(forecast_arima,
     main = "Prognoza ARIMA — 4 lata",
     ylab = "Emisja CO2 per capita", xlab = "Rok")

pred_arima <- as.numeric(forecast_arima$mean)
MAPE_arima <- MAPE(pred_arima, ts_test)
RMSE_arima <- RMSE(pred_arima, ts_test)
MAE_arima  <- MAE(pred_arima,  ts_test)

AIC_arima <- AIC(model_arima)
BIC_arima <- BIC(model_arima)


cat("=== PODSUMOWANIE ARIMA ===\n")
cat("MAPE:", MAPE_arima, "\n")
cat("RMSE:", RMSE_arima, "\n")
cat("MAE:", MAE_arima, "\n")
cat("AIC:", AIC_arima, "\n")
cat("BIC:", BIC_arima, "\n")
cat("Model ARIMA:\n")
print(model_arima)


#tabelka porownawcza
comparison <- data.frame(
  Metryka = c("MAPE", "RMSE", "MAE", "AIC", "BIC"),
  Regresja_Liniowa = c(MAPE_m1, RMSE_m1, MAE_m1, AIC_m1, BIC_m1),
  ARIMA = c(MAPE_arima, RMSE_arima, MAE_arima, AIC_arima, BIC_arima)
)

print(comparison)
