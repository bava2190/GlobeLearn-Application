UPDATE Countries
SET
    FamousAttraction = 'Mount Fuji, Senso-ji Temple (Tokyo), Fushimi Inari Shrine (Kyoto), Hiroshima Peace Memorial, and the Arashiyama Bamboo Grove',
    Description      = CONCAT(Description, ' Japanese cuisine is world-renowned: sushi (raw fish on seasoned rice), ramen (noodle soup), tempura (battered and fried seafood and vegetables), and miso soup are among its most iconic dishes. Matcha (powdered green tea) is central to Japanese culture, used in both the traditional tea ceremony and modern desserts.')
WHERE Name = 'Japan';

UPDATE Countries
SET
    FamousAttraction = 'The Eiffel Tower, the Louvre Museum, Palace of Versailles, Mont Saint-Michel, and the French Riviera',
    Description      = CONCAT(Description, ' French cuisine is considered one of the finest in the world and has heavily influenced global cooking. Iconic foods include the baguette, croissants, crêpes, French onion soup, coq au vin, ratatouille, and macarons. France is also the world''s largest wine producer and is famous for its cheeses, of which there are over 1,000 varieties.')
WHERE Name = 'France';

UPDATE Countries
SET
    FamousAttraction = 'Christ the Redeemer, Iguazu Falls, the Amazon Rainforest, Copacabana Beach, and the Pantanal wetlands',
    Description      = CONCAT(Description, ' Brazilian cuisine reflects its diverse cultural heritage. The national dish is feijoada — a hearty black bean and pork stew traditionally served with rice, farofa, and orange slices. Other staples include churrasco (Brazilian barbecue), pão de queijo (cheese bread), açaí bowls, and brigadeiro (a popular chocolate truffle sweet).')
WHERE Name = 'Brazil';

UPDATE Countries
SET
    FamousAttraction = 'The Acropolis and Parthenon (Athens), Santorini, the ancient site of Olympia, Delphi, and Meteora monasteries',
    Description      = CONCAT(Description, ' Greek cuisine is a cornerstone of the Mediterranean diet. Famous dishes include moussaka (layered aubergine and minced meat bake), souvlaki (grilled meat skewers), spanakopita (spinach and feta pastry), tzatziki (yoghurt and cucumber dip), and baklava (a sweet pastry made with honey and nuts). Olive oil, feta cheese, and fresh seafood are staples of everyday Greek cooking.')
WHERE Name = 'Greece';

UPDATE Countries
SET
    FamousAttraction = 'The Pyramids of Giza, the Great Sphinx, the Valley of the Kings (Luxor), the Egyptian Museum (Cairo), and Abu Simbel temples',
    Description      = CONCAT(Description, ' Egyptian cuisine is hearty and flavourful. The national dish is koshari — a popular street food made from lentils, rice, pasta, and tomato sauce topped with crispy onions. Other staples include ful medames (slow-cooked fava beans), falafel (fried chickpea patties, known locally as ta''meya), shawarma, and kofta (spiced minced meat skewers). Egyptian flatbread (aish baladi) is eaten with almost every meal.')
WHERE Name = 'Egypt';