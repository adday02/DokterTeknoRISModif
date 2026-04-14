
import sys
import os
from sqlalchemy import create_engine, inspect

# Add current directory to path
sys.path.append(os.getcwd())
from config import Config

def inspect_db():
    db_url = "postgresql://postgres:password_db_dummy@localhost:5432/dokterteknoris"
    engine = create_engine(db_url)
    inspector = inspect(engine)
    columns = inspector.get_columns('users')
    print("Columns in 'users' table:")
    found = False
    for column in columns:
        print(f"- {column['name']} ({column['type']})")
        if column['name'] == 'menu_permissions':
            found = True
            
    if found:
        print("\nColumn 'menu_permissions' EXISTS in the database.")
    else:
        print("\nColumn 'menu_permissions' DOES NOT EXIST in the database.")

if __name__ == "__main__":
    inspect_db()
