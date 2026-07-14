automobile_dataset <- read.csv("C:/Users/HP/Downloads/Telegram Desktop/automobile_dataset.csv")

colSums(is.na(automobile_dataset))

automobile_dataset$Fuel_Type[is.na(automobile_dataset$Fuel_Type)] <- "unknown"

automobile_dataset <- unique(automobile_dataset)

automobile_dataset$Make <- tolower(trimws(automobile_dataset$Make))
automobile_dataset$Model <- tolower(trimws(automobile_dataset$Model))
automobile_dataset$Fuel_Type <- tolower(trimws(automobile_dataset$Fuel_Type))
automobile_dataset$Transmission <- tolower(trimws(automobile_dataset$Transmission))
automobile_dataset$Color <- tolower(trimws(automobile_dataset$Color))
automobile_dataset$Body_Type <- tolower(trimws(automobile_dataset$Body_Type))
automobile_dataset$Location <- tolower(trimws(automobile_dataset$Location))

automobile_dataset$Year <- as.integer(automobile_dataset$Year)
automobile_dataset$Engine_Size <- as.numeric(automobile_dataset$Engine_Size)
automobile_dataset$Mileage <- as.numeric(automobile_dataset$Mileage)
automobile_dataset$Horsepower <- as.numeric(automobile_dataset$Horsepower)
automobile_dataset$Torque <- as.numeric(automobile_dataset$Torque)
automobile_dataset$Owners <- as.integer(automobile_dataset$Owners)
automobile_dataset$Fuel_Efficiency <- as.numeric(automobile_dataset$Fuel_Efficiency)
automobile_dataset$Selling_Price <- as.numeric(automobile_dataset$Selling_Price)

write.csv(automobile_dataset, "cleaned_automobile_dataset.csv", row.names = FALSE)
