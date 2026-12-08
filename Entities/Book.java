package Entities;
import jakarta.persistence.*;
@Entity
@Table(name = "book")

public class Book{
  @Id
@GeneratedValue(strategy = GenerationType.IDENTITY)

    private int book_id;
    private String title;
    private String editon;
    private String ISBN;
    private String language;
    private int publication_year;
    private int total_copies;
    private int borrowed_copies;
   @ManyToOne
    @JoinColumn(name = "publisher_id")
    private publisher publisher;

    @ManyToOne
    @JoinColumn(name = "category_id")
    private category category;

    public Book(int book_id, String title, String editon, String iSBN, String language, int publication_year,
            int total_copies, int borrowed_copies, Entities.publisher publisher, Entities.category category) {
        this.book_id = book_id;
        this.title = title;
        this.editon = editon;
        ISBN = iSBN;
        this.language = language;
        this.publication_year = publication_year;
        this.total_copies = total_copies;
        this.borrowed_copies = borrowed_copies;
        this.publisher = publisher;
        this.category = category;
    }

    public int getBook_id() {
        return book_id;
    }

    public void setBook_id(int book_id) {
        this.book_id = book_id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getEditon() {
        return editon;
    }

    public void setEditon(String editon) {
        this.editon = editon;
    }

    public String getISBN() {
        return ISBN;
    }

    public void setISBN(String iSBN) {
        ISBN = iSBN;
    }

    public String getLanguage() {
        return language;
    }

    public void setLanguage(String language) {
        this.language = language;
    }

    public int getPublication_year() {
        return publication_year;
    }

    public void setPublication_year(int publication_year) {
        this.publication_year = publication_year;
    }

    public int getTotal_copies() {
        return total_copies;
    }

    public void setTotal_copies(int total_copies) {
        this.total_copies = total_copies;
    }

    public int getBorrowed_copies() {
        return borrowed_copies;
    }

    public void setBorrowed_copies(int borrowed_copies) {
        this.borrowed_copies = borrowed_copies;
    }

    public publisher getPublisher() {
        return publisher;
    }

    public void setPublisher(publisher publisher) {
        this.publisher = publisher;
    }

    public category getCategory() {
        return category;
    }

    public void setCategory(category category) {
        this.category = category;
    }

}
