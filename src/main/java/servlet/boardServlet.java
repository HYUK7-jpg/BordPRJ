package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import dao.DBcon;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import pojo.BoardView;
import pojo.CommView;
import tools.jackson.databind.ObjectMapper;


@WebServlet("/boardServlet")
public class boardServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
      
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println(request.getParameter("bordno"));
		System.out.println("서블릿 연결");
		try {
			String param = request.getParameter("bordno");
			System.out.println(param);
			
			Connection con = DBcon.getConnection();
			
			String sql1 = "SELECT * FROM boards WHERE bordno=?";
			PreparedStatement pst1 = con.prepareStatement(sql1);
			pst1.setString(1, param);
			ResultSet rs1 = pst1.executeQuery();
			ArrayList<BoardView> bord = new ArrayList<>();
			
			while(rs1.next()) {
				BoardView bv = new BoardView();
				bv.setBordno(rs1.getString("bordno"));
				bv.setB_nick(rs1.getString("b_nick"));
				bv.setTitle(rs1.getString("title"));
				bv.setDates(rs1.getString("dates"));
				bv.setTexts(rs1.getString("texts"));
				System.out.println(bv.toString());
				bord.add(bv);
			}
			
			request.setAttribute("bord", bord);
			//====================================================
			String sql2 = "SELECT * FROM comments WHERE bordno=?";
			PreparedStatement pst2 = con.prepareStatement(sql2);
			pst2.setString(1, param);
			ResultSet rs2 = pst2.executeQuery();
			ArrayList<CommView> comm = new ArrayList<>();
			System.out.println("댓글창 불러오기");
			while (rs2.next()) {
				CommView cv = new CommView();
				cv.setC_no(rs2.getString("c_no"));
				cv.setBordno(rs2.getString("bordno"));
				cv.setComm(rs2.getString("comm"));
				cv.setC_nick(rs2.getString("c_nick"));
				System.out.println(cv.toString());
				comm.add(cv);
			}
			System.out.println("댓글창 불러오기");
			request.setAttribute("comm", comm);
			//======================================================
			System.out.println("jsp이동");
			request.getRequestDispatcher("board.jsp").forward(request, response);
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			System.out.println("DB-ERROR");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


		
	}

}
