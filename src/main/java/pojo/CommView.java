package pojo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class CommView {
	private String bordno;
	private String comm;
	private String c_nick;
	
	public CommView() {}
}
