package entity;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor 
@AllArgsConstructor
public class Payment {
    private int bookingId;
    private String username;
    private String hotelName;
    private String roomType;
    private java.util.Date payDate;
    private double total_amount; 
}