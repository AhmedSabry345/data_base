package Entities;
import jakarta.persistence.*;

@Entity
@Table(name = "borrowing")

public class Borrowing {
    
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)

    private int borrowin_id;
    private String borrowing_date;
    private String due_date;
    private String return_date;
    private String status;
     @ManyToOne
@JoinColumn(name = "member_id")
private members member;

@ManyToOne
@JoinColumn(name = "copy_id")
private book_copy copy;

@ManyToOne
@JoinColumn(name = "employee_id")
private employee employee;
    
       public Borrowing(int borrowin_id, String borrowing_date, String due_date, String return_date, String status,
        members member, book_copy copy, Entities.employee employee) {
    this.borrowin_id = borrowin_id;
    this.borrowing_date = borrowing_date;
    this.due_date = due_date;
    this.return_date = return_date;
    this.status = status;
    this.member = member;
    this.copy = copy;
    this.employee = employee;
}

       public int getBorrowin_id() {
           return borrowin_id;
       }

       public void setBorrowin_id(int borrowin_id) {
           this.borrowin_id = borrowin_id;
       }

       public String getBorrowing_date() {
           return borrowing_date;
       }

       public void setBorrowing_date(String borrowing_date) {
           this.borrowing_date = borrowing_date;
       }

       public String getDue_date() {
           return due_date;
       }

       public void setDue_date(String due_date) {
           this.due_date = due_date;
       }

       public String getReturn_date() {
           return return_date;
       }

       public void setReturn_date(String return_date) {
           this.return_date = return_date;
       }

       public String getStatus() {
           return status;
       }

       public void setStatus(String status) {
           this.status = status;
       }

       public members getMember() {
           return member;
       }

       public void setMember(members member) {
           this.member = member;
       }

       public book_copy getCopy() {
           return copy;
       }

       public void setCopy(book_copy copy) {
           this.copy = copy;
       }

       public employee getEmployee() {
           return employee;
       }

       public void setEmployee(employee employee) {
           this.employee = employee;
       }

}