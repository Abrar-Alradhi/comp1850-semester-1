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
        SELECT r.name, COUNT(o.order_id) 
        FROM restaurants r 
        JOIN orders o ON r.restaurant_id = o.restaurant_id 
        GROUP BY r.restaurant_id, r.name
        ORDER BY COUNT(o.order_id) DESC 
        LIMIT 5;
    """

    rows = conn.execute(query).fetchall()

    if not rows:
        print("No order found")
        return
    
    print("The 5 busiest restaurants:")

    for name, num_of_orders in rows:
        print(f"{name} : {num_of_orders} orders")
    
    #print("Not written yet.")


def orders_waiting_for_a_driver(conn):
    """List the orders that don't have a driver yet.

    Shows the order ID, the restaurant's name and the order time, oldest
    first, so the longest-waiting orders are at the top.
    """
    query = """
        SELECT o.order_id, r.name, o.order_time
        FROM orders o
        LEFT JOIN restaurants r ON  o.restaurant_id = r.restaurant_id 
        WHERE o.driver_id IS NULL
        ORDER BY o.order_time DESC;
        """
    rows = conn.execute(query).fetchall()
    if not rows:
        print("There is no orders with unassigened drivers")
        return
    print("The orders with unassigened driver yet:")
    
    for order_id, name, order_time in rows:
        print(f"{order_id} : {name}, {order_time} ")


    #print("Not written yet.")


def assign_driver(conn):
    """Assign a driver to an order.

    Asks for an order ID and a driver ID, updates the order and saves the
    change. Confirms it worked. If the order or driver doesn't exist, tells
    the user instead of crashing.
    """
    order_id = ask_int("Enter an order id:")
    driver_id = ask_int("enter a driver id:")

    query = """
        UPDATE orders
        SET driver_id = ?
        WHERE order_id = ?; 
    """ 
    try:
        cursor = conn.execute(query, (driver_id, order_id))
        if cursor.rowcount == 0:
            print("Order not found")
        else:
            conn.commit()
            print("driver assigned succesfully.")
    except sqlite3.IntegrityError:
        conn.rollback()
        print("Driver not found.")


    #print("Not written yet.")


def mark_delivered(conn):
    """Set an order's status to delivered.

    Asks for an order ID, updates it and saves the change. If no order has
    that ID, tells the user nothing was changed.
    """
    order_id = ask_int("enter an order id:")
    query = """
    UPDATE orders SET status = delivered
    WHERE order_id = ?
    """
    try:
        cursor = conn.execute(query, (order_id))
        if cursor.rowcount == 0:
            print("Order not found")
        else:
            conn.commit()
            print("status set to delivered succesfully.")
    except sqlite3.IntegrityError:
            conn.rollback()
            print("order not found.")
    #print("Not written yet.")


def add_menu_item(conn):
    """Add a new dish to a restaurant's menu.

    Asks for the restaurant ID, the dish name, the price and whether it's
    vegetarian. Adds the dish, saves it and shows its new item ID. If the
    restaurant doesn't exist or the price isn't above 0, tells the user.
    """
    print("Not written yet.")


MENU = [
    ("Restaurants with no orders", restaurants_with_no_orders),
    ("Busiest restaurants", busiest_restaurants),
    ("Orders waiting for a driver", orders_waiting_for_a_driver),
    ("Assign a driver to an order", assign_driver),
    ("Mark an order as delivered", mark_delivered),
    ("Add a menu item", add_menu_item),
]
