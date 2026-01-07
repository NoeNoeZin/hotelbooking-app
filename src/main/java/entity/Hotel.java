package entity;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import java.math.BigDecimal;

@Getter
@Setter
@NoArgsConstructor 
@AllArgsConstructor 
public class Hotel {
    private int hotelId;
    private String hotelName;
    private String location;
    private String description;
    private double rating;
    private String imageUrl;


    
    }
