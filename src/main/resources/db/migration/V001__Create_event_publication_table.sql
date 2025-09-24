-- Create event_publication table for Spring Modulith
CREATE TABLE event_publication (
    id UUID NOT NULL,
    completion_date TIMESTAMP,
    event_type VARCHAR(512) NOT NULL,
    listener_id VARCHAR(512) NOT NULL,
    publication_date TIMESTAMP NOT NULL,
    serialized_event TEXT NOT NULL,
    PRIMARY KEY (id)
);

-- Create index on completion_date for efficient queries
CREATE INDEX idx_event_publication_completion_date ON event_publication (completion_date);

-- Create index on publication_date for efficient queries  
CREATE INDEX idx_event_publication_publication_date ON event_publication (publication_date);

-- Create index on event_type for efficient queries
CREATE INDEX idx_event_publication_event_type ON event_publication (event_type);
