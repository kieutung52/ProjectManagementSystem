-- SQL Script for Project Management System Database
-- Database Type: PostgreSQL

-- Kích hoạt extension để sử dụng UUID làm khóa chính, nếu chưa có.
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

--==============================================================
-- Table: Users
-- Description: Stores user account information for the entire system.
--==============================================================
CREATE TABLE Users (
    user_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    avatar_url VARCHAR(255),
    role VARCHAR(20) NOT NULL DEFAULT 'USER' CHECK (role IN ('USER', 'ADMIN')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

--==============================================================
-- Table: Projects
-- Description: Stores information about individual projects.
--==============================================================
CREATE TABLE Projects (
    project_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    project_title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id UUID NOT NULL REFERENCES Users(user_id),
    status VARCHAR(20) NOT NULL DEFAULT 'IN_PROGRESS' CHECK (status IN ('IN_PROGRESS', 'COMPLETED', 'ARCHIVED')),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

--==============================================================
-- Table: TeamMembers
-- Description: Junction table to manage user roles within specific projects.
--==============================================================
CREATE TABLE TeamMembers (
    project_id UUID NOT NULL REFERENCES Projects(project_id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES Users(user_id) ON DELETE CASCADE,
    role VARCHAR(20) NOT NULL CHECK (role IN ('LEADER', 'MEMBER', 'SUPERVISOR')),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

--==============================================================
-- Table: Tasks
-- Description: Stores tasks and sub-tasks for projects.
--==============================================================
CREATE TABLE Tasks (
    task_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    project_id UUID NOT NULL REFERENCES Projects(project_id) ON DELETE CASCADE,
    parent_task_id UUID REFERENCES Tasks(task_id) ON DELETE SET NULL, -- Self-reference for sub-tasks
    assignee_id UUID REFERENCES Users(user_id) ON DELETE SET NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'IN_PROGRESS', 'DONE', 'CANCELLED')),
    priority VARCHAR(20) DEFAULT 'MEDIUM' CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH')),
    date_start TIMESTAMP WITH TIME ZONE,
    date_end TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

--==============================================================
-- Table: Threads
-- Description: Stores discussion threads related to projects or tasks.
--==============================================================
CREATE TABLE Threads (
    thread_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    project_id UUID NOT NULL REFERENCES Projects(project_id) ON DELETE CASCADE,
    task_id UUID REFERENCES Tasks(task_id) ON DELETE CASCADE, -- Can be NULL for project-level discussions
    creator_id UUID NOT NULL REFERENCES Users(user_id),
    title VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

--==============================================================
-- Table: Comments
-- Description: Stores comments within a discussion thread.
--==============================================================
CREATE TABLE Comments (
    comment_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    thread_id UUID NOT NULL REFERENCES Threads(thread_id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES Users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

--==============================================================
-- Table: Attachments
-- Description: Stores information about uploaded files.
--==============================================================
CREATE TABLE Attachments (
    attachment_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    file_name VARCHAR(255) NOT NULL,
    file_url VARCHAR(255) NOT NULL,
    file_type VARCHAR(50),
    uploaded_by_id UUID NOT NULL REFERENCES Users(user_id),
    task_id UUID REFERENCES Tasks(task_id) ON DELETE CASCADE, -- Attached to a task
    comment_id UUID REFERENCES Comments(comment_id) ON DELETE CASCADE, -- Attached to a comment
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

--==============================================================
-- Add Indexes for performance
--==============================================================
CREATE INDEX idx_tasks_project_id ON Tasks(project_id);
CREATE INDEX idx_tasks_assignee_id ON Tasks(assignee_id);
CREATE INDEX idx_teammembers_user_id ON TeamMembers(user_id);

-- Ghi chú: Có thể thêm các trigger để tự động cập nhật trường `updated_at` nếu cần.
-- Ví dụ cho bảng Users:
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_users_updated_at
BEFORE UPDATE ON Users
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();
-- (Làm tương tự cho các bảng Projects, Tasks, Comments)