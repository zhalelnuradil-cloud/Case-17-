#include <iostream>
#include <vector>
#include <fstream>
#include <string>

using namespace std;

// Тауарларды сипаттайтын Product класы
class Product {
public:
    string name;
    int price;
    string rating;
    string description;

    Product(string n, int p, string r, string d) {
        name = n;
        price = p;
        rating = r;
        description = d;
    }
};

int main() {
    // Жобаға енгізілген тауарлар тізімі
    vector<Product> products;
    products.push_back(Product("Ноутбук", 250000, "☆☆☆☆", "Жылдам, қуатты ноутбук"));
    products.push_back(Product("Телефон", 150000, "☆☆☆☆☆", "Жаңа модель смартфон"));
    products.push_back(Product("Құлаққап", 20000, "☆☆☆☆", "Сапалы дыбыс"));

    // HTML файлды құру (презентациядағы үлгі бойынша)
    ofstream file("index.html");

    if (file.is_open()) {
        file << "<!DOCTYPE html>\n<html lang=\"kk\">\n<head>\n";
        file << "    <meta charset=\"UTF-8\">\n";
        file << "    <title>My Pro Shop</title>\n";
        file << "    <style>\n";
        file << "        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f4f4f4; }\n";
        file << "        .product-card { background: white; padding: 15px; margin-bottom: 10px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }\n";
        file << "        .btn { background-color: #28a745; color: white; border: none; padding: 8px 15px; cursor: pointer; border-radius: 4px; }\n";
        file << "        .btn:hover { background-color: #218838; }\n";
        file << "        .cart-section { background: #fff; padding: 20px; margin-top: 20px; border-radius: 8px; border: 1px solid #ddd; }\n";
        file << "    </style>\n</head>\n<body>\n";
        
        file << "    <h1>My Pro Shop</h1>\n<hr>\n";

        // Тауарларды HTML-ге шығару
        for (const auto& prod : products) {
            file << "    <div class=\"product-card\">\n";
            file << "        <h3>" << prod.name << "</h3>\n";
            file << "        <p><b>" << prod.price << " тг</b></p>\n";
            file << "        <p style=\"color: gold;\">" << prod.rating << "</p>\n";
            file << "        <p>" << prod.description << "</p>\n";
            file << "        <button class=\"btn\" onclick=\"add('" << prod.name << "', " << prod.price << ")\">Себетке қосу</button>\n";
            file << "    </div>\n";
        }

        // Себет пен JavaScript логикасы (Презентацияның 5-бетіндегі код негізінде)
        file << "\n    <div class=\"cart-section\">\n";
        file << "        <h3>Себет</h3>\n";
        file << "        <div id=\"cartItems\"></div>\n";
        file << "        <hr>\n";
        file << "        <b id=\"total\">Жалпы: 0 тг</b>\n";
        file << "    </div>\n";

        file << "\n    <script>\n";
        file << "        let cart = [];\n";
        file << "        function add(name, price) {\n";
        file << "            cart.push({name, price});\n";
        file << "            updateCart();\n";
        file << "        }\n";
        file << "        function updateCart() {\n";
        file << "            let html = '';\n";
        file << "            let total = 0;\n";
        file << "            for (let i = 0; i < cart.length; i++) {\n";
        file << "                html += cart[i].name + \" - \" + cart[i].price + \" тг<br>\";\n";
        file << "                total += cart[i].price;\n";
        file << "            }\n";
        file << "            document.getElementById(\"cartItems\").innerHTML = html;\n";
        file << "            document.getElementById(\"total\").innerHTML = \"Жалпы: \" + total + \" тг\";\n";
        file << "        }\n";
        file << "    </script>\n";

        file << "</body>\n</html>";
        
        file.close();
        cout << "Файл жасалды: index.html" << endl;
        cout << "Оны браузермен ашыныз." << endl;
    } else {
        cout << "Файлды ашу кезінде қате кетті!" << endl;
    }

    return 0;
}