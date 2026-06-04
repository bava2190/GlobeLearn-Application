DROP TABLE Favourites;

DROP TABLE CulturalTips;

CREATE TABLE Favourites (
    FavouriteId INT      IDENTITY(1,1) PRIMARY KEY,
    UserId      INT      NOT NULL,
    PostId      INT      NOT NULL,
    SavedAt     DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (PostId) REFERENCES ForumPosts(PostId)
);