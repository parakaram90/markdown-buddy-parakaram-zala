# AI Assistance Declaration:
# I used ChatGPT (GPT-6) on December 13, 2026,
# for project planning, documentation suggestions, and code drafting.
# Prompts used included requests for an R sales analysis example,
# README structure, and R Markdown documentation.
# I will independently verify the code and calculations.
# I am responsible for the accuracy and originality of my final work.
# BDA400 Assignment 1 - Markdown Buddy
# Student: Parakaram Zala
# Purpose: Demonstrate a basic sales analysis workflow.

# Create a synthetic sales dataset
sales_data <- data.frame(
  Region = c("East", "West", "East", "North", "West", "North"),
  Product = c("Laptop", "Tablet", "Phone", "Laptop", "Phone", "Tablet"),
  Units_Sold = c(10, 15, 12, 8, 20, 14),
  Unit_Price = c(900, 300, 600, 900, 600, 300)
)

# Calculate total sales for each record
sales_data$Total_Sales <- sales_data$Units_Sold *
  sales_data$Unit_Price

# Display the dataset
print("Sales Dataset:")
print(sales_data)

# Calculate total sales by region
sales_by_region <- aggregate(
  Total_Sales ~ Region,
  data = sales_data,
  FUN = sum
)

print("Total Sales by Region:")
print(sales_by_region)

# Calculate total sales by product
sales_by_product <- aggregate(
  Total_Sales ~ Product,
  data = sales_data,
  FUN = sum
)

print("Total Sales by Product:")
print(sales_by_product)

# Calculate overall sales
overall_sales <- sum(sales_data$Total_Sales)

print("Overall Sales:")
print(overall_sales)

# End of script
