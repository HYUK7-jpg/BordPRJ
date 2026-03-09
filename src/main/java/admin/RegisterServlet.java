package admin;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import dao.DBcon;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import pojo.RegView;
import tools.jackson.databind.ObjectMapper;


@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("그만~~~");
		try {
			Connection con = DBcon.getConnection();
			String sql = "SELECT id, nick  FROM registers";
			Statement st = con.createStatement();
			ResultSet rs = st.executeQuery(sql);
			
			ArrayList<RegView> list = new ArrayList<>();
			while(rs.next()) {
				RegView rv = new RegView();
				rv.setId(rs.getString("id"));
				rv.setNick(rs.getString("nick"));
				list.add(rv);
			}
			
			ObjectMapper mapper = new ObjectMapper();
			PrintWriter out = response.getWriter();
			response.setContentType("application/json; charset=UTF-8");
			mapper.writeValue(out, list);
			
			
			
			
			
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("연결문제");
		}
		
		
		
		
		
	}

}
