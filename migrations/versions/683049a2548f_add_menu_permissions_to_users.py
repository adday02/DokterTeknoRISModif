"""Add menu_permissions to users

Revision ID: 683049a2548f
Revises: 0f047634d9c4
Create Date: 2026-01-06 21:40:47.638753

"""
from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision = '683049a2548f'
down_revision = '0f047634d9c4'
branch_labels = None
depends_on = None


def upgrade():
    # Use inspector to check if column exists first to avoid error on local DB
    conn = op.get_bind()
    inspector = sa.inspect(conn)
    columns = [c['name'] for c in inspector.get_columns('users')]
    
    if 'menu_permissions' not in columns:
        op.add_column('users', sa.Column('menu_permissions', sa.JSON(), nullable=True))


def downgrade():
    # Use inspector to check if column exists first
    conn = op.get_bind()
    inspector = sa.inspect(conn)
    columns = [c['name'] for c in inspector.get_columns('users')]
    
    if 'menu_permissions' in columns:
        op.drop_column('users', 'menu_permissions')
