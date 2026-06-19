import sqlite3
import random
from datetime import datetime, timedelta
import csv

random.seed(42)

conn = sqlite3.connect('/home/claude/retail_sql_project/retail.db')
cur = conn.cursor()

cur.executescript("""
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT,
    region TEXT,
    signup_date TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    unit_price REAL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date TEXT,
    region TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
""")

cities_regions = [
    ("Mumbai", "West"), ("Delhi", "North"), ("Bengaluru", "South"),
    ("Chennai", "South"), ("Pune", "West"), ("Hyderabad", "South"),
    ("Kolkata", "East"), ("Ahmedabad", "West"), ("Jaipur", "North"),
    ("Lucknow", "North")
]

first_names = ["Aarav","Vivaan","Aditya","Vihaan","Arjun","Sai","Reyansh","Ayaan",
               "Krishna","Ishaan","Ananya","Diya","Aadhya","Saanvi","Myra","Anika",
               "Navya","Riya","Siya","Kiara"]
last_names = ["Sharma","Verma","Gupta","Patel","Reddy","Iyer","Singh","Mehta",
              "Joshi","Nair","Kapoor","Chopra","Malhotra","Rao","Bose"]

customers = []
for i in range(1, 201):
    name = f"{random.choice(first_names)} {random.choice(last_names)}"
    city, region = random.choice(cities_regions)
    signup = datetime(2024,1,1) + timedelta(days=random.randint(0, 700))
    customers.append((i, name, city, region, signup.strftime("%Y-%m-%d")))

cur.executemany("INSERT INTO customers VALUES (?,?,?,?,?)", customers)

categories = {
    "Electronics": ["Wireless Earbuds","Bluetooth Speaker","Power Bank","Smart Watch","USB-C Cable","Laptop Stand"],
    "Home & Kitchen": ["Non-stick Pan","Electric Kettle","Storage Containers","Table Lamp","Cushion Cover"],
    "Apparel": ["Cotton T-Shirt","Denim Jeans","Running Shoes","Hoodie","Formal Shirt"],
    "Beauty": ["Face Wash","Sunscreen SPF50","Lip Balm","Hair Serum"],
    "Stationery": ["Notebook Set","Gel Pens Pack","Desk Organizer","Sticky Notes"]
}

products = []
pid = 1
for cat, items in categories.items():
    for item in items:
        price = round(random.uniform(150, 4500), 2)
        products.append((pid, item, cat, price))
        pid += 1

cur.executemany("INSERT INTO products VALUES (?,?,?,?)", products)

orders = []
order_items = []
oid = 1
item_id = 1
start_date = datetime(2024,1,1)

for day in range(540):
    current_date = start_date + timedelta(days=day)
    num_orders_today = random.randint(0, 6)
    for _ in range(num_orders_today):
        cust = random.choice(customers)
        orders.append((oid, cust[0], current_date.strftime("%Y-%m-%d"), cust[3]))

        num_items = random.randint(1, 4)
        chosen_products = random.sample(products, num_items)
        for prod in chosen_products:
            qty = random.randint(1, 5)
            order_items.append((item_id, oid, prod[0], qty))
            item_id += 1
        oid += 1

cur.executemany("INSERT INTO orders VALUES (?,?,?,?)", orders)
cur.executemany("INSERT INTO order_items VALUES (?,?,?,?)", order_items)

conn.commit()

# Export to CSV too, for portfolio visibility / Excel-Power BI use
def export_csv(table, filename):
    cur.execute(f"SELECT * FROM {table}")
    cols = [d[0] for d in cur.description]
    rows = cur.fetchall()
    with open(f"/home/claude/retail_sql_project/{filename}", "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(cols)
        writer.writerows(rows)

export_csv("customers", "customers.csv")
export_csv("products", "products.csv")
export_csv("orders", "orders.csv")
export_csv("order_items", "order_items.csv")

print(f"Customers: {len(customers)}")
print(f"Products: {len(products)}")
print(f"Orders: {len(orders)}")
print(f"Order items: {len(order_items)}")

conn.close()
