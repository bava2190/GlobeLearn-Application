IF NOT EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('Progress') AND name = 'QuizAttempts')
BEGIN
    ALTER TABLE Progress ADD QuizAttempts INT NOT NULL DEFAULT 1;
END