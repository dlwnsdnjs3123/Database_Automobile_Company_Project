#pragma once

#include <mysql.h>

#include <algorithm>
#include <iomanip>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

struct DbConfig {
    std::string host = "localhost";
    std::string user = "root";
    std::string password;
    std::string database = "auto_company_project2";
    unsigned int port = 3306;
};

class Database {
public:
    Database() = default;

    Database(const Database&) = delete;
    Database& operator=(const Database&) = delete;

    ~Database() {
        disconnect();
    }

    void connect(const DbConfig& config) {
        disconnect();

        conn_ = mysql_init(nullptr);
        if (conn_ == nullptr) {
            throw std::runtime_error("mysql_init failed.");
        }

        mysql_options(conn_, MYSQL_SET_CHARSET_NAME, "utf8mb4");

        if (mysql_real_connect(
                conn_,
                config.host.c_str(),
                config.user.c_str(),
                config.password.c_str(),
                config.database.c_str(),
                config.port,
                nullptr,
                0) == nullptr) {
            std::string message = mysql_error(conn_);
            disconnect();
            throw std::runtime_error("MySQL connection failed: " + message);
        }
    }

    void disconnect() {
        if (conn_ != nullptr) {
            mysql_close(conn_);
            conn_ = nullptr;
        }
    }

    bool isConnected() const {
        return conn_ != nullptr;
    }

    void executeNonQuery(const std::string& sql) {
        ensureConnected();
        if (mysql_query(conn_, sql.c_str()) != 0) {
            throw std::runtime_error(mysql_error(conn_));
        }

        MYSQL_RES* result = mysql_store_result(conn_);
        if (result != nullptr) {
            mysql_free_result(result);
        }
    }

    void setStringVariable(const std::string& variableName, const std::string& value) {
        setVariableWithStatement("SET @" + variableName + " = ?", value);
    }

    void setDateVariable(const std::string& variableName, const std::string& value) {
        setVariableWithStatement("SET @" + variableName + " = CAST(? AS DATE)", value);
    }

    void printQueryResult(const std::string& sql) {
        ensureConnected();

        if (mysql_query(conn_, sql.c_str()) != 0) {
            throw std::runtime_error(mysql_error(conn_));
        }

        MYSQL_RES* result = mysql_store_result(conn_);
        if (result == nullptr) {
            if (mysql_field_count(conn_) == 0) {
                std::cout << "Query OK, " << mysql_affected_rows(conn_) << " row(s) affected.\n";
                return;
            }
            throw std::runtime_error(mysql_error(conn_));
        }

        const unsigned int columnCount = mysql_num_fields(result);
        MYSQL_FIELD* fields = mysql_fetch_fields(result);
        std::vector<std::vector<std::string>> rows;
        std::vector<std::size_t> widths(columnCount, 0);

        for (unsigned int i = 0; i < columnCount; ++i) {
            widths[i] = std::string(fields[i].name).size();
        }

        MYSQL_ROW row;
        while ((row = mysql_fetch_row(result)) != nullptr) {
            unsigned long* lengths = mysql_fetch_lengths(result);
            std::vector<std::string> values;
            values.reserve(columnCount);

            for (unsigned int i = 0; i < columnCount; ++i) {
                std::string value = row[i] == nullptr ? "NULL" : std::string(row[i], lengths[i]);
                widths[i] = (std::max)(widths[i], displayValue(value).size());
                values.push_back(value);
            }

            rows.push_back(values);
        }

        for (std::size_t& width : widths) {
            width = (std::min)(width, kMaxColumnWidth);
        }

        printSeparator(widths);
        for (unsigned int i = 0; i < columnCount; ++i) {
            std::cout << "| " << std::left << std::setw(static_cast<int>(widths[i]))
                      << fitValue(fields[i].name, widths[i]) << ' ';
        }
        std::cout << "|\n";
        printSeparator(widths);

        for (const auto& values : rows) {
            for (unsigned int i = 0; i < columnCount; ++i) {
                std::cout << "| " << std::left << std::setw(static_cast<int>(widths[i]))
                          << fitValue(values[i], widths[i]) << ' ';
            }
            std::cout << "|\n";
        }

        printSeparator(widths);
        std::cout << rows.size() << " row(s) returned.\n";

        mysql_free_result(result);
    }

private:
    static constexpr std::size_t kMaxColumnWidth = 40;

    MYSQL* conn_ = nullptr;

    void ensureConnected() const {
        if (conn_ == nullptr) {
            throw std::runtime_error("Database is not connected.");
        }
    }

    void setVariableWithStatement(const std::string& sql, const std::string& value) {
        ensureConnected();

        MYSQL_STMT* stmt = mysql_stmt_init(conn_);
        if (stmt == nullptr) {
            throw std::runtime_error("mysql_stmt_init failed.");
        }

        if (mysql_stmt_prepare(stmt, sql.c_str(), static_cast<unsigned long>(sql.size())) != 0) {
            std::string message = mysql_stmt_error(stmt);
            mysql_stmt_close(stmt);
            throw std::runtime_error(message);
        }

        MYSQL_BIND bind[1];
        std::fill(std::begin(bind), std::end(bind), MYSQL_BIND{});

        unsigned long length = static_cast<unsigned long>(value.size());
        bool isNull = false;

        bind[0].buffer_type = MYSQL_TYPE_STRING;
        bind[0].buffer = const_cast<char*>(value.c_str());
        bind[0].buffer_length = length;
        bind[0].length = &length;
        bind[0].is_null = &isNull;

        if (mysql_stmt_bind_param(stmt, bind) != 0) {
            std::string message = mysql_stmt_error(stmt);
            mysql_stmt_close(stmt);
            throw std::runtime_error(message);
        }

        if (mysql_stmt_execute(stmt) != 0) {
            std::string message = mysql_stmt_error(stmt);
            mysql_stmt_close(stmt);
            throw std::runtime_error(message);
        }

        mysql_stmt_close(stmt);
    }

    static std::string displayValue(const std::string& value) {
        return value.size() > kMaxColumnWidth ? fitValue(value, kMaxColumnWidth) : value;
    }

    static std::string fitValue(const std::string& value, std::size_t width) {
        if (value.size() <= width) {
            return value;
        }
        if (width <= 3) {
            return value.substr(0, width);
        }
        return value.substr(0, width - 3) + "...";
    }

    static void printSeparator(const std::vector<std::size_t>& widths) {
        for (std::size_t width : widths) {
            std::cout << '+' << std::string(width + 2, '-');
        }
        std::cout << "+\n";
    }
};
