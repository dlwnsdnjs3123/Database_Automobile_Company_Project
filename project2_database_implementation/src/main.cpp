#include "database.h"

#include <cctype>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>

namespace {

const char* kQuery1YearGender = R"SQL(
WITH sales_trend_base AS (
  SELECT
    b.brand_name,
    YEAR(s.sale_date) AS sale_year,
    c.gender,
    s.sale_price
  FROM sale s
  JOIN vehicle v ON s.VIN = v.VIN
  JOIN model m ON v.model_id = m.model_id
  JOIN brand b ON m.brand_id = b.brand_id
  JOIN customer c ON s.customer_id = c.customer_id
  WHERE s.sale_date BETWEEN DATE_SUB(@as_of_date, INTERVAL 3 YEAR)
                        AND @as_of_date
)
SELECT
  brand_name,
  sale_year,
  gender,
  COUNT(*) AS units_sold,
  SUM(sale_price) AS total_revenue,
  AVG(sale_price) AS average_sale_price
FROM sales_trend_base
GROUP BY
  brand_name,
  sale_year,
  gender
ORDER BY
  brand_name,
  sale_year,
  gender
)SQL";

const char* kQuery1YearIncome = R"SQL(
WITH sales_trend_base AS (
  SELECT
    b.brand_name,
    YEAR(s.sale_date) AS sale_year,
    CASE
      WHEN c.annual_income < 50000 THEN '0-49,999'
      WHEN c.annual_income < 80000 THEN '50,000-79,999'
      WHEN c.annual_income < 120000 THEN '80,000-119,999'
      ELSE '120,000+'
    END AS income_range,
    s.sale_price
  FROM sale s
  JOIN vehicle v ON s.VIN = v.VIN
  JOIN model m ON v.model_id = m.model_id
  JOIN brand b ON m.brand_id = b.brand_id
  JOIN customer c ON s.customer_id = c.customer_id
  WHERE s.sale_date BETWEEN DATE_SUB(@as_of_date, INTERVAL 3 YEAR)
                        AND @as_of_date
)
SELECT
  brand_name,
  sale_year,
  income_range,
  COUNT(*) AS units_sold,
  SUM(sale_price) AS total_revenue,
  AVG(sale_price) AS average_sale_price
FROM sales_trend_base
GROUP BY
  brand_name,
  sale_year,
  income_range
ORDER BY
  brand_name,
  sale_year,
  income_range
)SQL";

const char* kQuery1MonthGender = R"SQL(
WITH sales_trend_base AS (
  SELECT
    b.brand_name,
    YEAR(s.sale_date) AS sale_year,
    MONTH(s.sale_date) AS sale_month,
    c.gender,
    s.sale_price
  FROM sale s
  JOIN vehicle v ON s.VIN = v.VIN
  JOIN model m ON v.model_id = m.model_id
  JOIN brand b ON m.brand_id = b.brand_id
  JOIN customer c ON s.customer_id = c.customer_id
  WHERE s.sale_date BETWEEN DATE_SUB(@as_of_date, INTERVAL 3 YEAR)
                        AND @as_of_date
)
SELECT
  brand_name,
  sale_year,
  sale_month,
  gender,
  COUNT(*) AS units_sold,
  SUM(sale_price) AS total_revenue,
  AVG(sale_price) AS average_sale_price
FROM sales_trend_base
GROUP BY
  brand_name,
  sale_year,
  sale_month,
  gender
ORDER BY
  brand_name,
  sale_year,
  sale_month,
  gender
)SQL";

const char* kQuery1MonthIncome = R"SQL(
WITH sales_trend_base AS (
  SELECT
    b.brand_name,
    YEAR(s.sale_date) AS sale_year,
    MONTH(s.sale_date) AS sale_month,
    CASE
      WHEN c.annual_income < 50000 THEN '0-49,999'
      WHEN c.annual_income < 80000 THEN '50,000-79,999'
      WHEN c.annual_income < 120000 THEN '80,000-119,999'
      ELSE '120,000+'
    END AS income_range,
    s.sale_price
  FROM sale s
  JOIN vehicle v ON s.VIN = v.VIN
  JOIN model m ON v.model_id = m.model_id
  JOIN brand b ON m.brand_id = b.brand_id
  JOIN customer c ON s.customer_id = c.customer_id
  WHERE s.sale_date BETWEEN DATE_SUB(@as_of_date, INTERVAL 3 YEAR)
                        AND @as_of_date
)
SELECT
  brand_name,
  sale_year,
  sale_month,
  income_range,
  COUNT(*) AS units_sold,
  SUM(sale_price) AS total_revenue,
  AVG(sale_price) AS average_sale_price
FROM sales_trend_base
GROUP BY
  brand_name,
  sale_year,
  sale_month,
  income_range
ORDER BY
  brand_name,
  sale_year,
  sale_month,
  income_range
)SQL";

const char* kQuery1WeekGender = R"SQL(
WITH sales_trend_base AS (
  SELECT
    b.brand_name,
    YEAR(s.sale_date) AS sale_year,
    WEEK(s.sale_date, 3) AS sale_week,
    c.gender,
    s.sale_price
  FROM sale s
  JOIN vehicle v ON s.VIN = v.VIN
  JOIN model m ON v.model_id = m.model_id
  JOIN brand b ON m.brand_id = b.brand_id
  JOIN customer c ON s.customer_id = c.customer_id
  WHERE s.sale_date BETWEEN DATE_SUB(@as_of_date, INTERVAL 3 YEAR)
                        AND @as_of_date
)
SELECT
  brand_name,
  sale_year,
  sale_week,
  gender,
  COUNT(*) AS units_sold,
  SUM(sale_price) AS total_revenue,
  AVG(sale_price) AS average_sale_price
FROM sales_trend_base
GROUP BY
  brand_name,
  sale_year,
  sale_week,
  gender
ORDER BY
  brand_name,
  sale_year,
  sale_week,
  gender
)SQL";

const char* kQuery1WeekIncome = R"SQL(
WITH sales_trend_base AS (
  SELECT
    b.brand_name,
    YEAR(s.sale_date) AS sale_year,
    WEEK(s.sale_date, 3) AS sale_week,
    CASE
      WHEN c.annual_income < 50000 THEN '0-49,999'
      WHEN c.annual_income < 80000 THEN '50,000-79,999'
      WHEN c.annual_income < 120000 THEN '80,000-119,999'
      ELSE '120,000+'
    END AS income_range,
    s.sale_price
  FROM sale s
  JOIN vehicle v ON s.VIN = v.VIN
  JOIN model m ON v.model_id = m.model_id
  JOIN brand b ON m.brand_id = b.brand_id
  JOIN customer c ON s.customer_id = c.customer_id
  WHERE s.sale_date BETWEEN DATE_SUB(@as_of_date, INTERVAL 3 YEAR)
                        AND @as_of_date
)
SELECT
  brand_name,
  sale_year,
  sale_week,
  income_range,
  COUNT(*) AS units_sold,
  SUM(sale_price) AS total_revenue,
  AVG(sale_price) AS average_sale_price
FROM sales_trend_base
GROUP BY
  brand_name,
  sale_year,
  sale_week,
  income_range
ORDER BY
  brand_name,
  sale_year,
  sale_week,
  income_range
)SQL";

const char* kQuery2 = R"SQL(
SELECT DISTINCT
  v.VIN,
  b.brand_name,
  m.model_name,
  p.part_type,
  p.part_name,
  pi.part_instance_id,
  pi.production_date,
  pi.lot_no,
  sup.supplier_name,
  sp.supplier_plant_name,
  s.sale_id,
  s.sale_date,
  CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
  c.gender,
  c.annual_income,
  d.dealer_name
FROM supplier sup
JOIN supplier_plant sp ON sup.supplier_id = sp.supplier_id
JOIN part_instance pi ON sp.supplier_plant_id = pi.supplier_plant_id
JOIN part p ON pi.part_id = p.part_id
JOIN vehicle_contains_part_instance vcpi ON pi.part_instance_id = vcpi.part_instance_id
JOIN vehicle v ON vcpi.VIN = v.VIN
JOIN model m ON v.model_id = m.model_id
JOIN brand b ON m.brand_id = b.brand_id
JOIN sale s ON v.VIN = s.VIN
JOIN customer c ON s.customer_id = c.customer_id
JOIN dealer d ON s.dealer_id = d.dealer_id
WHERE sup.supplier_name = @defective_supplier_name
  AND p.part_type = @defective_part_type
  AND pi.production_date BETWEEN @defective_start_date
                             AND @defective_end_date
ORDER BY
  pi.production_date,
  v.VIN
)SQL";

const char* kQuery3 = R"SQL(
SELECT
  b.brand_name,
  COUNT(*) AS units_sold,
  SUM(s.sale_price) AS total_revenue
FROM sale s
JOIN vehicle v ON s.VIN = v.VIN
JOIN model m ON v.model_id = m.model_id
JOIN brand b ON m.brand_id = b.brand_id
WHERE s.sale_date BETWEEN DATE_SUB(@as_of_date, INTERVAL 1 YEAR)
                      AND @as_of_date
GROUP BY
  b.brand_id,
  b.brand_name
ORDER BY
  total_revenue DESC,
  units_sold DESC,
  b.brand_name
LIMIT 2
)SQL";

const char* kQuery4 = R"SQL(
SELECT
  b.brand_name,
  COUNT(*) AS units_sold,
  SUM(s.sale_price) AS total_revenue
FROM sale s
JOIN vehicle v ON s.VIN = v.VIN
JOIN model m ON v.model_id = m.model_id
JOIN brand b ON m.brand_id = b.brand_id
WHERE s.sale_date BETWEEN DATE_SUB(@as_of_date, INTERVAL 1 YEAR)
                      AND @as_of_date
GROUP BY
  b.brand_id,
  b.brand_name
ORDER BY
  units_sold DESC,
  total_revenue DESC,
  b.brand_name
LIMIT 2
)SQL";

const char* kQuery5 = R"SQL(
WITH monthly_body_style_sales AS (
  SELECT
    MONTH(s.sale_date) AS sale_month,
    MONTHNAME(MIN(s.sale_date)) AS month_name,
    COUNT(*) AS units_sold,
    SUM(s.sale_price) AS total_revenue
  FROM sale s
  JOIN vehicle v ON s.VIN = v.VIN
  JOIN model m ON v.model_id = m.model_id
  WHERE m.body_type = @target_body_type
  GROUP BY
    MONTH(s.sale_date)
),
ranked_body_style_sales AS (
  SELECT
    sale_month,
    month_name,
    units_sold,
    total_revenue,
    DENSE_RANK() OVER (
      ORDER BY units_sold DESC
    ) AS sales_rank
  FROM monthly_body_style_sales
)
SELECT
  @target_body_type AS body_type,
  sale_month,
  month_name,
  units_sold,
  total_revenue
FROM ranked_body_style_sales
WHERE sales_rank = 1
ORDER BY
  sale_month
)SQL";

const char* kQuery6 = R"SQL(
WITH dealer_inventory_days AS (
  SELECT
    d.dealer_id,
    d.dealer_name,
    ir.inventory_record_id,
    ir.VIN,
    ir.arrival_date,
    ir.departure_date,
    DATEDIFF(COALESCE(ir.departure_date, @as_of_date), ir.arrival_date)
      AS inventory_days
  FROM inventory_record ir
  JOIN dealer d ON ir.dealer_id = d.dealer_id
),
dealer_average_inventory AS (
  SELECT
    dealer_id,
    dealer_name,
    COUNT(*) AS vehicles_counted,
    AVG(inventory_days) AS average_inventory_days,
    MAX(inventory_days) AS longest_single_vehicle_days
  FROM dealer_inventory_days
  GROUP BY
    dealer_id,
    dealer_name
),
ranked_dealer_inventory AS (
  SELECT
    dealer_id,
    dealer_name,
    vehicles_counted,
    average_inventory_days,
    longest_single_vehicle_days,
    DENSE_RANK() OVER (
      ORDER BY average_inventory_days DESC
    ) AS inventory_rank
  FROM dealer_average_inventory
)
SELECT
  dealer_name,
  vehicles_counted,
  ROUND(average_inventory_days, 2) AS average_inventory_days,
  longest_single_vehicle_days
FROM ranked_dealer_inventory
WHERE inventory_rank = 1
ORDER BY
  dealer_name
)SQL";

const char* kQuery7 = R"SQL(
WITH supplier_model_coverage AS (
  SELECT
    sup.supplier_id,
    sup.supplier_name,
    COUNT(DISTINCT mrp.model_id) AS distinct_model_count,
    COUNT(DISTINCT m.brand_id) AS distinct_brand_count,
    COUNT(DISTINCT ssp.part_id) AS supplied_part_type_count
  FROM supplier sup
  JOIN supplier_supplies_part ssp ON sup.supplier_id = ssp.supplier_id
  JOIN model_requires_part mrp ON ssp.part_id = mrp.part_id
  JOIN model m ON mrp.model_id = m.model_id
  GROUP BY
    sup.supplier_id,
    sup.supplier_name
),
ranked_supplier_coverage AS (
  SELECT
    supplier_id,
    supplier_name,
    distinct_model_count,
    distinct_brand_count,
    supplied_part_type_count,
    DENSE_RANK() OVER (
      ORDER BY distinct_model_count DESC
    ) AS coverage_rank
  FROM supplier_model_coverage
)
SELECT
  supplier_name,
  distinct_model_count,
  distinct_brand_count,
  supplied_part_type_count
FROM ranked_supplier_coverage
WHERE coverage_rank = 1
ORDER BY
  supplier_name
)SQL";

std::string readLine(const std::string& prompt, const std::string& defaultValue = "") {
    std::cout << prompt;
    if (!defaultValue.empty()) {
        std::cout << " [" << defaultValue << "]";
    }
    std::cout << ": ";

    std::string value;
    std::getline(std::cin, value);
    return value.empty() ? defaultValue : value;
}

int readMenuChoice() {
    while (true) {
        std::cout << "\nSelect query number (0 to exit): ";
        std::string line;
        std::getline(std::cin, line);

        try {
            std::size_t consumed = 0;
            int value = std::stoi(line, &consumed);
            if (consumed == line.size() && value >= 0 && value <= 7) {
                return value;
            }
        } catch (...) {
        }

        std::cout << "Please enter a number between 0 and 7.\n";
    }
}

bool isValidDateLiteral(const std::string& value) {
    if (value.size() != 10) {
        return false;
    }
    for (std::size_t i = 0; i < value.size(); ++i) {
        if (i == 4 || i == 7) {
            if (value[i] != '-') {
                return false;
            }
        } else if (!std::isdigit(static_cast<unsigned char>(value[i]))) {
            return false;
        }
    }
    return true;
}

std::string readDate(const std::string& prompt, const std::string& defaultValue) {
    while (true) {
        std::string value = readLine(prompt, defaultValue);
        if (isValidDateLiteral(value)) {
            return value;
        }
        std::cout << "Use YYYY-MM-DD format.\n";
    }
}

unsigned int readPort() {
    while (true) {
        std::string value = readLine("Port", "3306");
        try {
            unsigned long port = std::stoul(value);
            if (port <= 65535) {
                return static_cast<unsigned int>(port);
            }
        } catch (...) {
        }
        std::cout << "Use a valid port number.\n";
    }
}

void displayMenu() {
    std::cout << "\n";
    std::cout << "================ Automobile Company Query Menu ================\n";
    std::cout << "1. Sales trends over the past 3 years\n";
    std::cout << "2. Defective part tracking\n";
    std::cout << "3. Top 2 brands by revenue in the past year\n";
    std::cout << "4. Top 2 brands by unit sales in the past year\n";
    std::cout << "5. Best-selling month(s) for a body style\n";
    std::cout << "6. Dealer(s) with longest average inventory time\n";
    std::cout << "7. Supplier(s) with widest model coverage\n";
    std::cout << "0. Exit\n";
    std::cout << "================================================================\n";
}

void setReferenceDate(Database& db) {
    std::string asOfDate = readDate("Reference date for time-window queries", "2026-06-03");
    db.setDateVariable("as_of_date", asOfDate);
}

void printResultTitle(const std::string& title) {
    std::cout << "\n--- " << title << " ---\n";
}

void runQuery1(Database& db) {
    setReferenceDate(db);
    printResultTitle("Query 1-1. Yearly sales by gender");
    db.printQueryResult(kQuery1YearGender);
    printResultTitle("Query 1-2. Yearly sales by income range");
    db.printQueryResult(kQuery1YearIncome);
    printResultTitle("Query 1-3. Monthly sales by gender");
    db.printQueryResult(kQuery1MonthGender);
    printResultTitle("Query 1-4. Monthly sales by income range");
    db.printQueryResult(kQuery1MonthIncome);
    printResultTitle("Query 1-5. Weekly sales by gender");
    db.printQueryResult(kQuery1WeekGender);
    printResultTitle("Query 1-6. Weekly sales by income range");
    db.printQueryResult(kQuery1WeekIncome);
}

void runQuery2(Database& db) {
    std::string supplierName = readLine(
        "Defective part supplier name",
        "Precision Transmission Group");
    std::string partType = readLine("Defective part type", "transmission");
    std::string startDate = readDate("Defective production start date", "2025-02-01");
    std::string endDate = readDate("Defective production end date", "2025-02-28");

    db.setStringVariable("defective_supplier_name", supplierName);
    db.setStringVariable("defective_part_type", partType);
    db.setDateVariable("defective_start_date", startDate);
    db.setDateVariable("defective_end_date", endDate);
    db.printQueryResult(kQuery2);
}

void runQuery3(Database& db) {
    setReferenceDate(db);
    db.printQueryResult(kQuery3);
}

void runQuery4(Database& db) {
    setReferenceDate(db);
    db.printQueryResult(kQuery4);
}

void runQuery5(Database& db) {
    std::string bodyType = readLine("Body type", "convertible");
    db.setStringVariable("target_body_type", bodyType);
    db.printQueryResult(kQuery5);
}

void runQuery6(Database& db) {
    setReferenceDate(db);
    db.printQueryResult(kQuery6);
}

void runQuery7(Database& db) {
    db.printQueryResult(kQuery7);
}

DbConfig readDbConfig() {
    DbConfig config;
    std::cout << "Enter MySQL connection information. Press Enter to use defaults.\n";
    config.host = readLine("Host", config.host);
    config.user = readLine("User", config.user);
    config.password = readLine("Password");
    config.database = readLine("Database", config.database);
    config.port = readPort();
    return config;
}

}  // namespace

int main() {
    if (mysql_library_init(0, nullptr, nullptr) != 0) {
        std::cerr << "Failed to initialize MySQL client library.\n";
        return EXIT_FAILURE;
    }

    try {
        DbConfig config = readDbConfig();
        Database db;
        db.connect(config);

        std::cout << "\nConnected to MySQL database '" << config.database << "'.\n";

        while (true) {
            displayMenu();
            int choice = readMenuChoice();

            if (choice == 0) {
                std::cout << "Goodbye.\n";
                break;
            }

            try {
                switch (choice) {
                    case 1:
                        runQuery1(db);
                        break;
                    case 2:
                        runQuery2(db);
                        break;
                    case 3:
                        runQuery3(db);
                        break;
                    case 4:
                        runQuery4(db);
                        break;
                    case 5:
                        runQuery5(db);
                        break;
                    case 6:
                        runQuery6(db);
                        break;
                    case 7:
                        runQuery7(db);
                        break;
                    default:
                        break;
                }
            } catch (const std::exception& ex) {
                std::cerr << "Query failed: " << ex.what() << "\n";
            }
        }
    } catch (const std::exception& ex) {
        std::cerr << "Error: " << ex.what() << "\n";
        mysql_library_end();
        return EXIT_FAILURE;
    }

    mysql_library_end();
    return EXIT_SUCCESS;
}
