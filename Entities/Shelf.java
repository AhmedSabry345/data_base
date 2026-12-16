package Entities;

import jakarta.persistence.*;

@Entity
@Table(name = "shelf")
public class Shelf {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "shelf_id")
    private Integer shelfId;

    @Column(name = "floor_number", nullable = false)
    private Integer floorNumber;

    @Column(name = "section", nullable = false, length = 50)
    private String section;

    @Column(name = "capacity", nullable = false)
    private Integer capacity;

    public Shelf() {
    }

    public Shelf(Integer floorNumber, String section, Integer capacity) {
        this.floorNumber = floorNumber;
        this.section = section;
        this.capacity = capacity;
    }

    public Integer getShelfId() { return shelfId; }
    public void setShelfId(Integer shelfId) { this.shelfId = shelfId; }

    public Integer getFloorNumber() { return floorNumber; }
    public void setFloorNumber(Integer floorNumber) { this.floorNumber = floorNumber; }

    public String getSection() { return section; }
    public void setSection(String section) { this.section = section; }

    public Integer getCapacity() { return capacity; }
    public void setCapacity(Integer capacity) { this.capacity = capacity; }
}
