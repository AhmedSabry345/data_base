package Entities;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "reservation")
public class Reservation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "reservation_id")
    private int reservation_id;

    // DB column type is DATE -> LocalDate (a String would fail on PostgreSQL)
    @Column(name = "reservation_date", nullable = false)
    private LocalDate reservation_date;

    @Column(name = "expiry_date", nullable = false)
    private LocalDate expiry_date;

    // Pending, Active, Expired or Cancelled
    @Column(name = "status", nullable = false, length = 20)
    private String status;

    @ManyToOne
    @JoinColumn(name = "book_id", nullable = false)
    private Book book;

    @ManyToOne
    @JoinColumn(name = "member_id", nullable = false)
    private Member member;



    public Reservation(int reservation_id, LocalDate reservation_date, LocalDate expiry_date,
            String status, Book book, Member member) {
        this.reservation_id = reservation_id;
        this.reservation_date = reservation_date;
        this.expiry_date = expiry_date;
        this.status = status;
        this.book = book;
        this.member = member;
    }

    public int getReservation_id() {
        return reservation_id;
    }

    public void setReservation_id(int reservation_id) {
        this.reservation_id = reservation_id;
    }

    public LocalDate getReservation_date() {
        return reservation_date;
    }

    public void setReservation_date(LocalDate reservation_date) {
        this.reservation_date = reservation_date;
    }

    public LocalDate getExpiry_date() {
        return expiry_date;
    }

    public void setExpiry_date(LocalDate expiry_date) {
        this.expiry_date = expiry_date;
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

    public Member getMember() {
        return member;
    }

    public void setMember(Member member) {
        this.member = member;
    }
}
