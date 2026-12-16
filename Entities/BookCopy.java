package Entities;


import jakarta.persistence.*;
import org.hibernate.annotations.Check;
import java.time.LocalDate;

@Entity
@Table(name = "book_copy", schema = "public")
@Check(constraints = "status IN ('Available', 'Borrowed', 'Lost', 'Damaged')")
public class BookCopy {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int copy_id;

    @Column(nullable = false)
    private LocalDate acquisition_date;

    @Column(nullable = false, length = 20)
    private String status;


    @ManyToOne
    @JoinColumn(name = "book_id", nullable = false)
    private Book book;

    
    @ManyToOne
    @JoinColumn(name = "shelf_id", nullable = false)
    private Shelf shelf;

    // Parameterized Constructor
    public BookCopy(int copy_id, LocalDate acquisition_date, String status,
                     Book book, Shelf shelf) {
        this.copy_id = copy_id;
        this.acquisition_date = acquisition_date;
        this.status = status;
        this.book = book;
        this.shelf = shelf;
    }

    // Getters and Setters
    public int getCopy_id() {
        return copy_id;
    }

    public void setCopy_id(int copy_id) {
        this.copy_id = copy_id;
    }

    public LocalDate getAcquisition_date() {
        return acquisition_date;
    }

    public void setAcquisition_date(LocalDate acquisition_date) {
        this.acquisition_date = acquisition_date;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Book getBook() {
        return book;
    }

    public void setBook(Book book) {
        this.book = book;
    }

    public Shelf getShelf() {
        return shelf;
    }

    public void setShelf(Shelf shelf) {
        this.shelf = shelf;
    }
}
