UPDATE Countries
SET
    Description = 'An island nation in East Asia known for its unique blend of ancient traditions and cutting-edge technology. From the historic temples of Kyoto to the bustling streets of Tokyo, Japan offers a fascinating mix of old and new.',
    Etiquette   = 'Bow when greeting — the deeper the bow, the more respectful. Remove shoes before entering homes and many traditional restaurants. Avoid talking loudly on public transport. Tipping is considered rude. Always use both hands when giving or receiving items or business cards.'
WHERE Name = 'Japan';

UPDATE Countries
SET
    Description = 'A Western European country celebrated for its art, cuisine, fashion, and culture. Home to iconic landmarks such as the Eiffel Tower, the Louvre, and the Palace of Versailles, France is one of the world''s most visited destinations.',
    Etiquette   = 'Greet with a light kiss on both cheeks (la bise) among friends and family. Say "Bonjour" before any conversation — skipping it is considered impolite. Dress elegantly, especially in Paris. Meals are social events; rushing is frowned upon. Wait for the host to say "Bon appétit" before eating.'
WHERE Name = 'France';

UPDATE Countries
SET
    Description = 'The largest country in South America, Brazil is famous for its vibrant Carnival festival, the vast Amazon rainforest, and passionate football culture. It is a land of incredible biodiversity and warm, welcoming people.',
    Etiquette   = 'Brazilians are warm and physical — expect hugs and cheek kisses when greeting. Punctuality is relaxed; arriving slightly late to social events is normal. Avoid discussing Argentina or comparing Brazil unfavourably to other countries. Dress is generally casual and colourful. Always accept food or drink when offered as a sign of hospitality.'
WHERE Name = 'Brazil';