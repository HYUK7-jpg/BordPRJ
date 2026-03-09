package pojo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BoardView {
    private String bordno;
    private String b_nick; 
    private String title;
    private String texts;
    private String dates;
    
    public BoardView () {}
}
