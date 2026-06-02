package basicPackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet implementation class BasicServlet
 */
@WebServlet("/BasicServlet")
public class BasicServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private String[] jokes = { "Why do Java developers wear glasses? Because they don't C#!",
			"I told my computer I needed a break, and now it won't stop sending me Kit Kat bars.",
			"Why don't programmers like nature? It has too many bugs.",
			"How many programmers does it take to change a light bulb? None, it's a hardware problem.",
			// Add more jokes here
	};

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public BasicServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		String val1 = request.getParameter("num1");
		String val2 = request.getParameter("num2");
		String val3 = request.getParameter("btn");

		// Type Casting
		int num1 = Integer.parseInt(val1);
		int num2 = Integer.parseInt(val2);
		int ans = 0;

		if (val3.equals("1"))
			ans = num1 + num2;
		else if (val3.equals("2"))
			ans = num1 - num2;
		else if (val3.equals("3"))
			ans = num1 * num2;
		else if (val3.equals("4"))
			ans = num1 / num2;
		else
			ans = 0;

		int randomIndex = (int) (Math.random() * jokes.length);
		String randomJoke = jokes[randomIndex];

		response.sendRedirect("Answer.jsp?ans=" + ans + "&joke=" + randomJoke);

//		response.getWriter().append("Ans: " + ans);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
