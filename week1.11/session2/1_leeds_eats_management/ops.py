"""Operations: keeping orders moving between restaurants, drivers and customers.

Main tables: orders, restaurants, drivers, menu_items.
"""

# You can use this in the form: ask_int("Please enter the customer id: ") and it will gather the user input safely for you
from db import ask_int


def restaurants_with_no_orders(conn):
    """List every restaurant that has never received an order.

    Shows each restaurant's ID and name, sorted by name. If there are none,
    says so instead of printing an empty list.

    FINISHED: use this as a model for the others.
    """
    query = """
        SELECT r.restaurant_id, r.name
        FROM restaurants r
        LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id
        WHERE o.order_id IS NULL
        ORDER BY r.name;
    """
    rows = conn.execute(query).fetchall()

    if not rows:
        print("Every restaurant has had at least one order.")
        return

    print(f"{len(rows)} restaurant(s) with no orders:")
    for restaurant_id, name in rows:
        print(f"  {restaurant_id:>4}  {name}") # :>4 is a formatter which makes sure the id is always padded to 4 wide - useful for displaying IDs :)


def busiest_restaurants(conn):
    """Show the 5 restaurants with the most orders.

    Shows each restaurant's name and number of orders, busiest first.
    """
    query = """
        SELECT r.name AS restaurant_name,
               COUNT(o.order_id) AS total_orders
        FROM restaurants r
        LEFT JOIN orders o
          ON r.restaurant_id = o.restaurant_id
        GROUP BY r.restaurant_id, r.name
        ORDER BY total_orders DESC, r.name ASC
        LIMIT 5;
    """
    rows = conn.execute(query).fetchall()

    print(f"The {len(rows)} busiest restaurant(s):")
    for name, total_orders in rows:
        print(f"  {name:<30} {total_orders} order(s)")


def orders_waiting_for_a_driver(conn):
    """List the orders that don't have a driver yet.

    Shows the order ID, the restaurant's name and the order time, oldest
    first, so the longest-waiting orders are at the top.
    """
    query = """
        SELECT o.order_id, r.name AS restaurant_name, o.order_time
        FROM orders o
        JOIN restaurants r ON r.restaurant_id = o.restaurant_id
        WHERE o.driver_id IS NULL
        ORDER BY o.order_time ASC;
    """
    rows = conn.execute(query).fetchall()

    if not rows:
        print("No orders are waiting for a driver.")
        return

    print(f"{len(rows)} order(s) without a driver yet:")
    for order_id, name, order_time in rows:
        print(f"  {order_id:>4}  {name}  {order_time}")


def assign_driver(conn):
    """Assign a driver to an order.

    Asks for an order ID and a driver ID, updates the order and saves the
    change. Confirms it worked. If the order or driver doesn't exist, tells
    the user instead of crashing.
    """
    order_id = ask_int("Enter an order ID: ")
    driver_id = ask_int("Enter a driver ID: ")

    order = conn.execute(
        "SELECT 1 FROM orders WHERE order_id = ?", (order_id,)
    ).fetchone()
    driver = conn.execute(
        "SELECT 1 FROM drivers WHERE driver_id = ?", (driver_id,)
    ).fetchone()

    if order is None or driver is None:
        print("The order or driver doesn't exist.")
        return

    conn.execute(
        "UPDATE orders SET driver_id = ? WHERE order_id = ?",
        (driver_id, order_id),
    )
    conn.commit()
    print(f"Driver {driver_id} assigned to order {order_id}.")


def mark_delivered(conn):
    """Set an order's status to delivered.

    Asks for an order ID, updates it and saves the change. If no order has
    that ID, tells the user nothing was changed.
    """
    order_id = ask_int("Enter an order ID: ")
    result = conn.execute(
        "UPDATE orders SET status = 'delivered' WHERE order_id = ?",
        (order_id,),
    )

    if result.rowcount == 0:
        print("No order had that ID; nothing was changed.")
        return

    conn.commit()
    print(f"Order {order_id} marked as delivered.")


def add_menu_item(conn):
    """Add a new dish to a restaurant's menu.

    Asks for the restaurant ID, the dish name, the price and whether it's
    vegetarian. Adds the dish, saves it and shows its new item ID. If the
    restaurant doesn't exist or the price isn't above 0, tells the user.
    """
    restaurant_id = ask_int("Enter a restaurant ID: ")
    dish_name = input("Enter the dish name: ").strip()

    try:
        price = float(input("Enter the dish price: ").strip())
    except ValueError:
        print("The price must be above 0.")
        return

    vegetarian_answer = input("Is it vegetarian? (yes/no): ").strip().lower()

    if conn.execute(
        "SELECT 1 FROM restaurants WHERE restaurant_id = ?",
        (restaurant_id,),
    ).fetchone() is None:
        print("That restaurant doesn't exist.")
        return

    if price <= 0:
        print("The price must be above 0.")
        return

    if not dish_name:
        print("The dish name cannot be empty.")
        return

    is_vegetarian = vegetarian_answer in ("y", "yes", "true", "1")
    cursor = conn.execute(
        "INSERT INTO menu_items (restaurant_id, name, price, vegetarian) VALUES (?, ?, ?, ?)",
        (restaurant_id, dish_name, price, is_vegetarian),
    )
    conn.commit()
    print(f"Menu item added with item ID {cursor.lastrowid}.")


MENU = [
    ("Restaurants with no orders", restaurants_with_no_orders),
    ("Busiest restaurants", busiest_restaurants),
    ("Orders waiting for a driver", orders_waiting_for_a_driver),
    ("Assign a driver to an order", assign_driver),
    ("Mark an order as delivered", mark_delivered),
    ("Add a menu item", add_menu_item),
]
