--
-- SQL Statement to Create the 'Offers' Table
--
-- This table will store roofing offers, including a unique ID, the city
-- where the offer is valid, a detailed description, and an expiration date.
--

CREATE TABLE Offers (
    offer_id SERIAL PRIMARY KEY, -- Use SERIAL PRIMARY KEY for PostgreSQL
    city VARCHAR(100) NOT NULL,
    offer_detail TEXT NOT NULL,
    offer_end_date DATE NOT NULL
);

--
-- SQL Statement to Insert 12 Records into the 'Offers' Table
--
-- This populates the table with 12 sample offers for a roofing company.
-- - 3 offers for San Diego
-- - 3 offers for Stockholm
-- - 6 offers for other various cities
-- Note: To insert a single quote (') within a string, it is escaped by doubling it ('').
--

INSERT INTO Offers (city, offer_detail, offer_end_date) VALUES
-- Offers for San Diego (3 records)
('San Diego', '15% off full roof replacement for coastal homes. Protect against sun and sea salt damage.', '2025-09-30'),
('San Diego', 'Free solar vent installation with any new tile roof installation. Stay cool this summer!', '2025-10-31'),
('San Diego', 'Emergency leak repair inspection for only $99. Offer valid for all of San Diego county.', '2024-08-15'),

-- Offers for Stockholm (3 records)
('Stockholm', '20% off snow and ice dam removal services. Prepare your roof for the winter.', '2025-11-30'),
('Stockholm', 'Free gutter cleaning with any metal roof repair. Keep your drainage clear from autumn leaves.', '2025-10-15'),
('Stockholm', 'Special discount on traditional Swedish tile roofing to preserve your home''s classic look.', '2025-01-31'),

-- Offers for other cities (6 records)
('Phoenix', 'Upgrade to high-reflectivity cool roofing and get $500 off. Lower your energy bills!', '2025-09-15'),
('Denver', 'Free upgrade to Class 4 impact-resistant shingles. Protect your home from hail damage!', '2025-08-31'),
('Miami', 'Hurricane-ready roofing package: Includes reinforced underlayment and strapping for 10% off.', '2025-11-01'),
('Austin', 'Get a free, no-obligation roof inspection before the storm season begins.', '2024-07-31'),
('London', 'Special pricing on slate roof repairs for historic and listed buildings.', '2025-03-01'),
('Seattle', '10% off all flat roof waterproofing and moss removal services. Beat the rain!', '2024-12-20');
