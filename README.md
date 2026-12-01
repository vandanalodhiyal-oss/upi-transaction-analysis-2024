# UPI Transaction Success & Failure Analysis (2024)

## Project Overview
An end-to-end data analytics project analyzing **2.50 Lakh UPI transactions (₹32.79 Cr)** from 2024 to identify transaction failure bottlenecks, network-bank performance gaps, and fraud risk patterns. All core KPIs were cross-validated across **Python, PostgreSQL, and Power BI** to ensure 100% data accuracy.

## Tech Stack
- **Python (Pandas, Jupyter Notebook):** Data cleaning, feature engineering, EDA, and KPI reconciliation.
- **PostgreSQL:** Database setup, business queries, and cross-tool metric validation.
- **Power BI:** 4-page interactive fintech dashboard with custom JSON theme, DAX measures (Indian Lakh/Crore formatting), navigation sidebar, and filter reset button.

## Key Metrics (Validated Across Python, SQL & Power BI)
| Metric | Value |
| :--- | :--- |
| **Total Transactions** | 2,50,000 (2.50 L) |
| **Total Transaction Value** | ₹32.79 Cr |
| **Success Rate** | 95.05% |
| **Failure Rate** | 4.95% (12,376 Failed Txns) |
| **Highest Failure Network** | 3G |
| **Highest Failure Bank** | Yes Bank |
| **Total Fraud Transactions** | 480 (0.19% Fraud Rate) |
| **High-Risk Category** | Recharge |

## Dashboard Preview

### 1. Home Page
![Home Page](image/home.png.jpeg)

### 2. Executive Overview
![Executive Overview](image/overview.png.jpeg)

### 3. Failure & Technical Analysis
![Failure Analysis](image/failure.png.jpeg)

### 4. Fraud & Risk Insights
![Fraud Insights](image/fraud.pngj.jpeg)

## Key Business Insights & Recommendations
1. **Network Bottleneck:** 3G networks show the highest failure rate. Encouraging users on low-bandwidth networks to use lightweight UPI Lite flows can reduce failed attempts.
2. **Bank-Network Stress Points:** Yes Bank recorded the highest overall failure rate, with specific bank-network combinations highlighted in the heatmap requiring targeted gateway optimization.
3. **Fraud Concentration:** Overall fraud is low (0.19%), but **Recharge** and **Bill Payment** categories carry higher fraud rates—adding extra OTP/velocity checks on high-frequency recharges can curb risk.

