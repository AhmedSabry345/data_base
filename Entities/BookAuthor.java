package Entities;


import jakarta.persistence.*;

@Entity
@Table(name = "book_author", uniqueConstraints = {
@UniqueConstraint(columnNames = {"author_id", "book_id"})
})
public class BookAuthor {


    @ManyToOne
    @JoinColumn(name = "author_id", nullable = false)
    private Author author;


    @ManyToOne
    @JoinColumn(name = "book_id", nullable = false)   
    private Book book;

    // Parameterized Constructor
    public BookAuthor(Author author, Book book) {
        this.author = author;
        this.book = book;
    }

    // Getters and Setter
    public Author getAuthor() {
        return author;
    }

    public void setAuthor(Author author) {
        this.author = author;
    }

    public Book getBook() {
        return book;
    }

    public void setBook(Book book) {
        this.book = book;
    }
}
