COMMENT ON TABLE person_discounts IS 'Personal discount table for customers and pizzerias';
COMMENT ON COLUMN person_discounts.id IS 'Primary key for discounts records';
COMMENT ON COLUMN person_discounts.person_id IS 'Identifier person';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Identifier pizzeria';
COMMENT ON COLUMN person_discounts.discount IS 'Discount percentage';