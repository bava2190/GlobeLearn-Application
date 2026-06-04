CREATE TABLE Users (
    UserId       INT          IDENTITY(1,1) PRIMARY KEY,
    Name         VARCHAR(100) NOT NULL,
    Email        VARCHAR(150) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Role         VARCHAR(20)  NOT NULL DEFAULT 'Member',
    CreatedAt    DATETIME     NOT NULL DEFAULT GETDATE(),
    LastLogin    DATETIME
);

CREATE TABLE Countries (
    CountryId    INT          IDENTITY(1,1) PRIMARY KEY,
    Name         VARCHAR(100) NOT NULL,
    Region       VARCHAR(100),
    FlagImageURL VARCHAR(255),
    Language     VARCHAR(100),
    Currency     VARCHAR(50),
    Etiquette    TEXT,
    Description  TEXT,
    CreatedAt    DATETIME     NOT NULL DEFAULT GETDATE()
);

CREATE TABLE QuizQuestions (
    QuestionId   INT  IDENTITY(1,1) PRIMARY KEY,
    CountryId    INT  NOT NULL,
    QuestionText TEXT NOT NULL,
    Difficulty   VARCHAR(20),
    CreatedAt    DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (CountryId) REFERENCES Countries(CountryId)
);

CREATE TABLE QuizOptions (
    OptionId   INT          IDENTITY(1,1) PRIMARY KEY,
    QuestionId INT          NOT NULL,
    OptionText VARCHAR(255) NOT NULL,
    IsCorrect  BIT          NOT NULL DEFAULT 0,
    FOREIGN KEY (QuestionId) REFERENCES QuizQuestions(QuestionId)
);

CREATE TABLE ForumPosts (
    PostId    INT      IDENTITY(1,1) PRIMARY KEY,
    UserId    INT      NOT NULL,
    CountryId INT      NOT NULL,
    Message   TEXT     NOT NULL,
    Timestamp DATETIME NOT NULL DEFAULT GETDATE(),
    EditedAt  DATETIME,
    FOREIGN KEY (UserId)    REFERENCES Users(UserId),
    FOREIGN KEY (CountryId) REFERENCES Countries(CountryId)
);

CREATE TABLE Reviews (
    ReviewId  INT      IDENTITY(1,1) PRIMARY KEY,
    UserId    INT      NOT NULL,
    CountryId INT      NOT NULL,
    Rating    INT      NOT NULL,
    Comment   TEXT,
    Timestamp DATETIME NOT NULL DEFAULT GETDATE(),
    EditedAt  DATETIME,
    FOREIGN KEY (UserId)    REFERENCES Users(UserId),
    FOREIGN KEY (CountryId) REFERENCES Countries(CountryId)
);

CREATE TABLE CulturalTips (
    TipId     INT      IDENTITY(1,1) PRIMARY KEY,
    CountryId INT      NOT NULL,
    UserId    INT      NOT NULL,
    Category  VARCHAR(50),
    TipText   TEXT     NOT NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (CountryId) REFERENCES Countries(CountryId),
    FOREIGN KEY (UserId)    REFERENCES Users(UserId)
);

CREATE TABLE Progress (
    ProgressId     INT         IDENTITY(1,1) PRIMARY KEY,
    UserId         INT         NOT NULL,
    CountryId      INT         NOT NULL,
    QuizScore      INT,
    TotalQuestions INT,
    Status         VARCHAR(20) NOT NULL DEFAULT 'In Progress',
    LastUpdated    DATETIME,
    FOREIGN KEY (UserId)    REFERENCES Users(UserId),
    FOREIGN KEY (CountryId) REFERENCES Countries(CountryId)
);

CREATE TABLE Favourites (
    FavouriteId INT      IDENTITY(1,1) PRIMARY KEY,
    UserId      INT      NOT NULL,
    TipId       INT      NOT NULL,
    SavedAt     DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (TipId)  REFERENCES CulturalTips(TipId)
);

INSERT INTO Users (Name, Email, PasswordHash, Role)
VALUES (
    'Admin',
    'admin@globelearn.com',
    '0A041B9462CAA4A31BAC3567E0B6E6FD9100787DB2AB433D96F6D178CABFCE90',
    'Admin'
);

INSERT INTO Countries (Name, Region, Language, Currency, Description)
VALUES
    ('Japan',  'East Asia',      'Japanese',   'Yen (JPY)',  'An island nation known for its blend of ancient traditions and cutting-edge technology.'),
    ('France', 'Western Europe', 'French',     'Euro (EUR)', 'A country celebrated for its art, cuisine, culture, and the iconic Eiffel Tower.'),
    ('Brazil', 'South America',  'Portuguese', 'Real (BRL)', 'The largest country in South America, famous for its carnival and Amazon rainforest.');

INSERT INTO QuizQuestions (CountryId, QuestionText, Difficulty)
VALUES (1, 'What is the traditional Japanese art of paper folding called?', 'Easy');

INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES
    (1, 'Origami', 1),
    (1, 'Ikebana', 0),
    (1, 'Kabuki',  0),
    (1, 'Bonsai',  0);