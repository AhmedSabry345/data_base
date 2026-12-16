package Entities;

import jakarta.persistence.*;

@Entity
@Table(name = "book_publisher", uniqueConstraints = {
@UniqueConstraint(columnNames = {"book_id", "publisher_id"})
})
public class BookPublisher {


    @ManyToOne
    @JoinColumn(name = "book_id", nullable = false)
    private Book book;


    @ManyToOne
    @JoinColumn(name = "publisher_id", nullable = false)
    private Publisher publisher;

    // Parameterized Constructor
    public BookPublisher(Book book, Publisher publisher) {
        this.book = book;
        this.publisher = publisher;
    }

    // Getters and Setters
    public Book getBook() {
        return book;
    }

    public void setBook(Book book) {
        this.book = book;
    }

    public Publisher getPublisher() {
        return publisher;
    }

    public void setPublisher(Publisher publisher) {
        this.publisher = publisher;
    }
}
