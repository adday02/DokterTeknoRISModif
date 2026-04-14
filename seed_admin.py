from app import create_app, db
from app.models import User
from werkzeug.security import generate_password_hash

app = create_app()
with app.app_context():
    if not User.query.filter_by(username='admin').first():
        user = User(
            username='admin',
            email='admin@example.com',
            full_name='Admin User',
            role='admin',
            is_active=True
        )
        user.set_password('admin')
        db.session.add(user)
        db.session.commit()
        print("Admin user created successfully.")
    else:
        print("Admin user already exists.")
