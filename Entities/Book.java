package Entities;
import java.util.List;
import java.util.ArrayList;
/**
 *
 * @author Malak mohamed
 */
public class Book {
//    (One side)
    private int book_id;
    private String title;
    private String isbn;
    private int publication_year;
    private int total_copies;
    private int borrowed_copies;
    private String language;
    private int edition;
    private int category_id;
    private int shelf_id;
    private int publisher_id;
    private int author_id;
    
    private List<Book_Copy> bookCopies=new ArrayList<>();
    
    public List<Book_Copy>getBookCopies() { return bookCopies; }
}
