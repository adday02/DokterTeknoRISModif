"""Add hospital_settings table for watermark configuration

Revision ID: a1b2c3d4e5f6
Revises: 0f047634d9c4
Create Date: 2026-01-10

"""
from alembic import op
import sqlalchemy as sa
from datetime import datetime


# revision identifiers, used by Alembic.
revision = 'a1b2c3d4e5f6'
down_revision = '683049a2548f'
branch_labels = None
depends_on = None


def upgrade():
    # Create hospital_settings table
    op.create_table(
        'hospital_settings',
        sa.Column('id', sa.Integer(), nullable=False),
        sa.Column('setting_key', sa.String(length=100), nullable=False),
        sa.Column('setting_value', sa.Text(), nullable=True),
        sa.Column('created_at', sa.DateTime(), nullable=True),
        sa.Column('updated_at', sa.DateTime(), nullable=True),
        sa.PrimaryKeyConstraint('id')
    )
    
    # Create index on setting_key
    op.create_index(
        op.f('ix_hospital_settings_setting_key'),
        'hospital_settings',
        ['setting_key'],
        unique=True
    )
    
    # Insert default settings
    op.execute("""
        INSERT INTO hospital_settings (setting_key, setting_value, created_at, updated_at)
        VALUES 
            ('watermark_enabled', 'false', NOW(), NOW()),
            ('hospital_name', 'Rumah Sakit Griya Saras', NOW(), NOW()),
            ('hospital_logo_filename', 'hospital_logo.png', NOW(), NOW())
    """)


def downgrade():
    op.drop_index(op.f('ix_hospital_settings_setting_key'), table_name='hospital_settings')
    op.drop_table('hospital_settings')
