package Entities;
import javax.persistence.*;
@Entity
@Table(name = "shelf")
public class Shelf {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long shelfId;
    @Column(name = "floor_number", nullable = false)
    private Integer floorNumber;
    @Column(nullable = false)
    private String section;
    @Column(nullable = false)
    private Integer capacity;
    public Shelf() {
      
    }
    public Shelf(Integer floorNumber, String section, Integer capacity) {
        this.floorNumber = floorNumber;
        this.section = section;
        this.capacity = capacity;
    }
    public Long getShelfId() {
      return shelfId;
    }
    public Integer getFloorNumber() {
      return floorNumber; 
    }
    public String getSection() {
      return section;
    }
    public Integer getCapacity() { 
      return capacity; 
    }

    public void setFloorNumber(Integer floorNumber) {
      this.floorNumber = floorNumber; 
    }
    public void setSection(String section) { 
      this.section = section; 
    }
    public void setCapacity(Integer capacity) {
      this.capacity = capacity;
    }
}
