
DELETE FROM QuizOptions;
DELETE FROM QuizQuestions;


DBCC CHECKIDENT ('QuizQuestions', RESEED, 0);
DBCC CHECKIDENT ('QuizOptions', RESEED, 0);

-- ===================================================================
-- 1. JAPAN (CountryId = 1) -> Generates QuestionId 1 to 6
-- ===================================================================
INSERT INTO QuizQuestions (CountryId, QuestionText, Difficulty) VALUES 
('1', 'What traditional Japanese art of paper folding is celebrated as a cultural custom?', 'Easy'),
('1', 'Which mountain standing at 3,776 metres is Japan''s tallest and most iconic symbol?', 'Easy'),
('1', 'Which sport holds the title of Japan''s official national sport?', 'Medium'),
('1', 'What are the high-speed bullet trains in Japan locally called?', 'Medium'),
('1', 'What does the literal translation of the city name "Tokyo" mean?', 'Hard'),
('1', 'What is widely considered the world''s first novel, written by Lady Murasaki Shikibu during the Heian period?', 'Hard');

-- Options for Japan Q1 (Origami)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(1, 'Ikebana', 0), (1, 'Origami', 1), (1, 'Kabuki', 0), (1, 'Bonsai', 0);
-- Options for Japan Q2 (Mount Fuji)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(2, 'Mount Fuji', 1), (2, 'Mount Kita', 0), (2, 'Mount Aso', 0), (2, 'Mount Tate', 0);
-- Options for Japan Q3 (Sumo)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(3, 'Kendo', 0), (3, 'Karate', 0), (3, 'Sumo', 1), (3, 'Judo', 0);
-- Options for Japan Q4 (Shinkansen)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(4, 'Shinkansen', 1), (4, 'Maglev', 0), (4, 'Subway', 0), (4, 'Express', 0);
-- Options for Japan Q5 (Tokyo Meaning)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(5, 'Central Harbor', 0), (5, 'Rising Sun', 0), (5, 'Imperial City', 0), (5, 'Eastern Capital', 1);
-- Options for Japan Q6 (The Tale of Genji)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(6, 'The Tale of Genji', 1), (6, 'The Kojiki', 0), (6, 'The Pillow Book', 0), (6, 'Kokinstu', 0);


-- ===================================================================
-- 2. FRANCE (CountryId = 2) -> Generates QuestionId 7 to 12
-- ===================================================================
INSERT INTO QuizQuestions (CountryId, QuestionText, Difficulty) VALUES 
('2', 'In what year was the historic Eiffel Tower completed for the World''s Fair?', 'Easy'),
('2', 'Which French monument is celebrated as the world''s largest art museum?', 'Easy'),
('2', 'Which artistic movement counts French painter Claude Monet as a primary pioneer?', 'Medium'),
('2', 'What luxurious palace was built outside of Paris by King Louis XIV, the Sun King?', 'Medium'),
('2', 'In what historical year did the French Revolution officially begin?', 'Hard'),
('2', 'Who rose to power following the French Revolution, conquering much of Europe in the early 19th century?', 'Hard');

-- Options for France Q7 (1889)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(7, '1789', 0), (7, '1901', 0), (7, '1889', 1), (7, '1945', 0);
-- Options for France Q8 (The Louvre)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(8, 'The Louvre', 1), (8, 'Palace of Versailles', 0), (8, 'Musée d''Orsay', 0), (8, 'Centre Pompidou', 0);
-- Options for France Q9 (Impressionism)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(9, 'Cubism', 0), (9, 'Impressionism', 1), (9, 'Surrealism', 0), (9, 'Baroque', 0);
-- Options for France Q10 (Versailles)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(10, 'Palace of Versailles', 1), (10, 'Château de Chambord', 0), (10, 'The Louvre', 0), (10, 'Château de Fontainebleau', 0);
-- Options for France Q11 (1789)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(11, '1799', 0), (11, '1804', 0), (11, '1815', 0), (11, '1789', 1);
-- Options for France Q12 (Napoleon)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(12, 'Napoleon Bonaparte', 1), (12, 'Louis XIV', 0), (12, 'Robespierre', 0), (12, 'Charlemagne', 0);


-- ===================================================================
-- 3. BRAZIL (CountryId = 3) -> Generates QuestionId 13 to 18
-- ===================================================================
INSERT INTO QuizQuestions (CountryId, QuestionText, Difficulty) VALUES 
('3', 'Brazil gained its official independence from which European country in 1822?', 'Easy'),
('3', 'Which iconic statue stands tall on Corcovado mountain overlooking Rio de Janeiro?', 'Easy'),
('3', 'What is the national dish of Brazil, made of a hearty black bean and pork stew?', 'Medium'),
('3', 'Which massive tropical forest covers roughly 60% of Brazil''s total land area?', 'Medium'),
('3', 'How many times has the Brazil national football team won the FIFA World Cup?', 'Hard'),
('3', 'Which legendary Brazilian footballer is widely regarded as the greatest player of all time?', 'Hard');

-- Options for Brazil Q13 (Portugal)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(13, 'Spain', 0), (13, 'Portugal', 1), (13, 'France', 0), (13, 'England', 0);
-- Options for Brazil Q14 (Christ the Redeemer)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(14, 'Christ the Redeemer', 1), (14, 'Sugarloaf Guardian', 0), (14, 'The Beacon of Rio', 0), (14, 'Our Lady of Aparecida', 0);
-- Options for Brazil Q15 (Feijoada)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(15, 'Churrasco', 0), (15, 'Pão de queijo', 0), (15, 'Feijoada', 1), (15, 'Coxinha', 0);
-- Options for Brazil Q16 (Amazon)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(16, 'The Amazon Rainforest', 1), (16, 'The Pantanal', 0), (16, 'The Cerrado', 0), (16, 'The Atlantic Forest', 0);
-- Options for Brazil Q17 (5 Times)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(17, 'Three times', 0), (17, 'Four times', 0), (17, 'Six times', 0), (17, 'Five times', 1);
-- Options for Brazil Q18 (Pele)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(18, 'Pelé', 1), (18, 'Ronaldo', 0), (18, 'Neymar', 0), (18, 'Ronaldinho', 0);


-- ===================================================================
-- 4. GREECE (CountryId = 4) -> Generates QuestionId 19 to 24
-- ===================================================================
INSERT INTO QuizQuestions (CountryId, QuestionText, Difficulty) VALUES 
('4', 'Which world-famous archaeological landmark crowns the city skyline of Athens?', 'Easy'),
('4', 'How many Spartan soldiers made a heroic, historic stand at the Battle of Thermopylae in 480 BC?', 'Easy'),
('4', 'In classical ancient Athens, which philosopher stood as the direct teacher of Plato?', 'Medium'),
('4', 'Which letter of the Greek alphabet mathematically defines the ratio of a circle''s circumference?', 'Medium'),
('4', 'In what calendar year were the very first modern Olympic Games celebrated in Athens?', 'Hard'),
('4', 'Which historic statesman introduced democracy to ancient Athens around 507 BC?', 'Hard');

-- Options for Greece Q19 (Acropolis)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(19, 'Delphi', 0), (19, 'The Acropolis', 1), (19, 'Knossos', 0), (19, 'Meteora', 0);
-- Options for Greece Q20 (300)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(20, '300', 1), (20, '1,000', 0), (20, '500', 0), (20, '10,000', 0);
-- Options for Greece Q21 (Socrates)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(21, 'Aristotle', 0), (21, 'Socrates', 1), (21, 'Pythagoras', 0), (21, 'Epicurus', 0);
-- Options for Greece Q22 (Pi)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(22, 'Pi (π)', 1), (22, 'Alpha (α)', 0), (22, 'Omega (ω)', 0), (22, 'Sigma (σ)', 0);
-- Options for Greece Q23 (1896)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(23, '1904', 0), (23, '1850', 0), (23, '1920', 0), (23, '1896', 1);
-- Options for Greece Q24 (Cleisthenes)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(24, 'Cleisthenes', 1), (24, 'Pericles', 0), (24, 'Solon', 0), (24, 'Alexander', 0);


-- ===================================================================
-- 5. EGYPT (CountryId = 5) -> Generates QuestionId 25 to 30
-- ===================================================================
INSERT INTO QuizQuestions (CountryId, QuestionText, Difficulty) VALUES 
('5', '<div style=''margin-bottom:12px; font-weight:600;''>Identify this remaining Wonder of the Ancient World located near Cairo:</div><img src=''Images/Countries/Egypt_flag.jpg'' style=''max-width:100%; height:110px; border-radius:6px; margin-bottom:10px; box-shadow:0 2px 5px rgba(0,0,0,0.15); display:block;'' onerror=''this.style.display=""none"";'' />', 'Easy'),
('5', 'Whose virtually intact pharaonic tomb was discovered by Howard Carter in 1922?', 'Easy'),
('5', 'Which global shipping route opened in 1869 to link the Mediterranean and Red Seas?', 'Medium'),
('5', 'What signature street food of rice, lentils, and pasta stands as Egypt''s national dish?', 'Medium'),
('5', 'Which historical pharaoh was the final active ruler of the Ptolemaic Kingdom?', 'Hard'),
('55', 'Which ancient Egyptian sun god was considered one of the most important deities, often depicted with a falcon head?', 'Hard');

-- Options for Egypt Q25 (Pyramids)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(25, 'The Valley of the Kings', 0), (25, 'The Pyramids of Giza and the Great Sphinx', 1), (25, 'Abu Simbel temples', 0), (25, 'The Egyptian Museum', 0);
-- Options for Egypt Q26 (Tutankhamun) - FIXED INSERT STATEMENT TYPO HERE
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(26, 'Tutankhamun', 1), (26, 'Ramesses II', 0), (26, 'Khufu', 0), (26, 'Akhenaten', 0);
-- Options for Egypt Q27 (Suez Canal)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(27, 'The Panama Canal', 0), (27, 'The Nile Passage', 0), (27, 'The Suez Canal', 1), (27, 'The Red Strait', 0);
-- Options for Egypt Q28 (Koshari)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(28, 'Koshari', 1), (28, 'Ful Medames', 0), (28, 'Falafel', 0), (28, 'Shawarma', 0);
-- Options for Egypt Q29 (Cleopatra)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(29, 'Nefertiti', 0), (29, 'Hatshepsut', 0), (29, 'Sobekneferu', 0), (29, 'Queen Cleopatra VII', 1);
-- Options for Egypt Q30 (Ra)
INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES 
(30, 'Ra', 1), (30, 'Anubis', 0), (30, 'Osiris', 0), (30, 'Horus', 0);