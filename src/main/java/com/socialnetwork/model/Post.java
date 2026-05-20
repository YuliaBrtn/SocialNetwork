package com.socialnetwork.model;

import java.time.LocalDateTime;
import java.util.List;

public class Post {
    private int id;
    private int userId;
    private String content;
    private LocalDateTime createdAt;
    private String authorName;
    private List<Comment> comments;
    private int commentCount;

    public Post() {}

    public Post(int userId, String content) {
        this.userId = userId;
        this.content = content;
    }

    // Геттеры и сеттеры
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public String getAuthorName() { return authorName; }
    public void setAuthorName(String authorName) { this.authorName = authorName; }

    public List<Comment> getComments() { return comments; }
    public void setComments(List<Comment> comments) { this.comments = comments; }

    public int getCommentCount() { return commentCount; }
    public void setCommentCount(int commentCount) { this.commentCount = commentCount; }
}