
-- DAY 02: INSERT 30 FICTIONAL BUSINESSES
-- This seed file is intended to be run once on a fresh database.

WITH business_data (business_name, city, industry, website) AS (
    VALUES
    -- TECHNOLOGY (5)
    ('CloudNest Solutions', 'Pune', 'Technology', 'https://cloudnest.example'),
    ('ByteBridge Systems', 'Pune', 'Technology', 'https://bytebridge.example'),
    ('PixelCraft Labs', 'Mumbai', 'Technology', 'https://pixelcraft.example'),
    ('DataSprout Technologies', 'Nashik', 'Technology', 'https://datasprout.example'),
    ('CodeHarbor Innovations', 'Nagpur', 'Technology', 'https://codeharbor.example'),

    -- HEALTHCARE (5)
    ('CareSpring Clinic', 'Pune', 'Healthcare', 'https://carespring.example'),
    ('WellPath Medical Center', 'Pune', 'Healthcare', 'https://wellpath.example'),
    ('LifeBloom Diagnostics', 'Mumbai', 'Healthcare', 'https://lifebloom.example'),
    ('HealthBridge Clinic', 'Nashik', 'Healthcare', NULL),
    ('Coastline Wellness Center', 'Panaji', 'Healthcare', 'https://coastline.example'),

    -- EDUCATION (5)
    ('BrightFuture Academy', 'Pune', 'Education', 'https://brightfuture.example'),
    ('LearnSphere Institute', 'Pune', 'Education', 'https://learnsphere.example'),
    ('KnowledgeTree School', 'Mumbai', 'Education', 'https://knowledgetree.example'),
    ('NextStep Learning Center', 'Nagpur', 'Education', 'https://nextstep.example'),
    ('OpenDoor Academy', 'Panaji', 'Education', 'https://opendoor.example'),

    -- FOOD AND BEVERAGE (5)
    ('GreenFork Kitchen', 'Pune', 'Food & Beverage', 'https://greenfork.example'),
    ('SpiceTrail Foods', 'Pune', 'Food & Beverage', 'https://spicetrail.example'),
    ('UrbanPlate Cafe', 'Mumbai', 'Food & Beverage', 'https://urbanplate.example'),
    ('HarvestBowl Foods', 'Nashik', 'Food & Beverage', 'https://harvestbowl.example'),
    ('FreshCrate Cafe', 'Nagpur', 'Food & Beverage', 'https://freshcrate.example'),

    -- RETAIL (5)
    ('DailyNest Stores', 'Pune', 'Retail', 'https://dailynest.example'),
    ('StyleSquare Boutique', 'Mumbai', 'Retail', 'https://stylesquare.example'),
    ('MarketMitra', 'Nashik', 'Retail', 'https://marketmitra.example'),
    ('CoastalCart Retail', 'Panaji', 'Retail', 'https://coastalcart.example'),
    ('ValueLane Stores', 'Nagpur', 'Retail', 'https://valuelane.example'),

    -- PROFESSIONAL SERVICES (5)
    ('ClearPath Consulting', 'Pune', 'Professional Services', 'https://clearpath.example'),
    ('NorthStar Advisors', 'Mumbai', 'Professional Services', 'https://northstar.example'),
    ('Nashik Business Partners', 'Nashik', 'Professional Services', 'https://nbpartners.example'),
    ('Coastline Creative Studio', 'Panaji', 'Professional Services', 'https://coastlinecreative.example'),
    ('CentralPoint Solutions', 'Nagpur', 'Professional Services', 'https://centralpoint.example')
),
inserted_businesses AS (
    INSERT INTO businesses (business_name, city, industry, website)
    SELECT business_name, city, industry, website
    FROM business_data
    RETURNING business_id
)
INSERT INTO source_observations (business_id, source_name, source_url)
SELECT
    business_id,
    'Synthetic Sample Dataset',
    'https://example.com/sample-business-record'
FROM inserted_businesses;
