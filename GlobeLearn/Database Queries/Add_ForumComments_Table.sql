CREATE TABLE ForumComments (
    CommentId INT PRIMARY KEY IDENTITY(1,1),
    PostId INT NOT NULL,
    UserId INT NOT NULL,
    CommentText NVARCHAR(MAX) NOT NULL,
    Timestamp DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (PostId) REFERENCES ForumPosts(PostId),
    FOREIGN KEY (UserId) REFERENCES Users(UserId)
);