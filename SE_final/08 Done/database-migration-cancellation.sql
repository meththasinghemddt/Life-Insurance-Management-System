-- Database Migration: Add Policy Cancellation Fields
-- Run this script to add cancellation tracking to existing policies table

USE v1_16_thuli_life_insurance;

-- Add cancellation_date column
ALTER TABLE policies 
ADD COLUMN cancellation_date DATE NULL AFTER policy_status;

-- Add cancellation_reason column
ALTER TABLE policies 
ADD COLUMN cancellation_reason VARCHAR(500) NULL AFTER cancellation_date;

-- Verify the changes
DESCRIBE policies;

-- Display success message
SELECT 'Migration completed successfully! New columns added to policies table.' AS Status;

