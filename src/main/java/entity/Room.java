package entity;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor 
public class Room {
    private int roomId;
    private int hotelId;
    private String roomType;
    private double pricePerNight;
    private boolean availability;
    private String hotelName;
}