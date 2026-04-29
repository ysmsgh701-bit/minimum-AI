# [Project Specification] GramPick: True Unit Price & AI Sizing Recommender

## 1. Project Overview
* **Goal**: Build a mobile application (Flutter) that calculates the exact unit price (per 10g/100ml) including shipping fees, and provides an AI-based recommendation on whether to buy in bulk or small quantities based on the user's household size.
* **Target Platforms**: iOS & Android (Flutter)
* **Architecture**: MVVM (Model-View-ViewModel)

## 2. Core Features & Logic

### Feature A: True Unit Price Calculator
* Input: Product Price, Shipping Fee (0 if free), Capacity per item (e.g., 500g), Quantity.
* Logic: `True Unit Price = (Product Price + Shipping Fee) / (Capacity * Quantity)`
* Output: Standardized price per 100g or 100ml.

### Feature B: AI Household Optimal Sizing Engine
* Input:
  - User's Household Size (number of people).
  - Product Category (Fresh Food / Daily Necessities).
  - Estimated Shelf Life (in days).
* Logic (Rule-based for MVP):
  1. Calculate `Estimated Consumption Rate` = Household Size * Category Base Consumption.
  2. Calculate `Max Usable Amount` = Estimated Consumption Rate * Shelf Life.
  3. If `Total Capacity (Capacity * Quantity) > Max Usable Amount`:
     - Flag as "High Waste Risk".
     - Recommend: Small size.
  4. If `Total Capacity <= Max Usable Amount` AND `True Unit Price of Bulk < True Unit Price of Small`:
     - Recommend: Bulk size.
* Output: A UI card recommending "Buy Small" or "Buy Bulk" with a brief logical explanation (e.g., "1인 가구는 유통기한 내 소비가 어려워 소용량이 유리합니다.").

### Feature C: Outlink to Shop
* Connect the calculated product to the actual shopping mall URL (External Link).

## 3. Data Models (Dart)
Please create the following data models:
1. `UserProfile`: householdSize(int).
2. `Product`: name(String), category(String), price(int), shippingFee(int), unitCapacity(double), unitType(String - g, ml, etc.), quantity(int), shelfLifeDays(int), productUrl(String).
3. `AnalysisResult`: trueUnitPrice(double), recommendationType(Enum: SMALL, BULK), recommendationReason(String).

## 4. Development Steps for Claude Code

* **Step 1**: Initialize the Flutter project and set up the folder structure (lib/models, lib/views, lib/viewmodels, lib/utils).
* **Step 2**: Implement the Data Models defined in section 3.
* **Step 3**: Implement the core business logic (`CalculatorService`) for Feature A and Feature B. Write unit tests for this logic to ensure accuracy.
* **Step 4**: Build the UI. 
  - A settings page for household size.
  - An input form for product details (Price, Shipping, Capacity, etc.).
  - A results screen showing the True Unit Price and the AI Recommendation Card.
* **Step 5**: Integrate the `url_launcher` package to handle Feature C (Outlink).

## 5. Instructions for AI Agent
* Start with Step 1 and Step 2. Generate the code and ask for my confirmation before moving to Step 3.
* Ensure all calculations handling money and weights use appropriate variable types to avoid precision errors.
* Keep the UI clean, modern, and intuitive.
