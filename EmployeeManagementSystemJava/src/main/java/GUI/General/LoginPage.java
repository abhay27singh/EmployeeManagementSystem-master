package GUI.General;

import GUI.NonHR.NonHREmployeeInfo;
import GUI.HR.HREmployeeInfoSearch;
import Database.DBRequests;
import Employee.HR;
import Employee.NonHR;
import SystemAndGeneral.SystemInfo;
import javax.swing.*;

/**
 * This class <b>LoginPage</b> holds all the components, styling and logic for
 * the login page.
 */
public class LoginPage {

    private static JPanel login;
    private JTextField username;
    private JPasswordField password;
    private JButton sendLogin;
    private JLabel returnMessage, info;
    private String text;

    /**
     * Instantiates the code for the LoginPage.
     */
    public LoginPage() {

        // Panels
        login = new JPanel();
        login.setLayout(null);

        // Text fields
        username = new JTextField("Username", 15);
        password = new JPasswordField("Password", 15);

        // Buttons
        sendLogin = new JButton("Login");

        // Labels
        returnMessage = new JLabel("", SwingConstants.CENTER);
        info = new JLabel();

        // Modern centered header
        text = "<html>"
                + "<div style='text-align:center; font-family:Arial, sans-serif;'>"
                + "<h2 style='color:#2c3e50; margin-bottom:8px;'>Employee Management System</h2>"
                + "<p style='font-size:13px; color:#555;'>"
                + "Welcome! Please log in using your Employee ID and Password."
                + "</p>"
                + "</div>"
                + "</html>";
        info.setText(text);

        // Center positioning
        int centerX = 400; // Adjust this if needed based on your window width
        int fieldWidth = 180;
        int fieldHeight = 30;

        info.setBounds(centerX - 200, 80, 400, 80);
        login.add(info);

        username.setBounds(centerX - (fieldWidth / 2), 200, fieldWidth, fieldHeight);
        login.add(username);

        password.setBounds(centerX - (fieldWidth / 2), 240, fieldWidth, fieldHeight);
        login.add(password);

        sendLogin.setBounds(centerX - 45, 285, 90, 30);
        login.add(sendLogin);

        returnMessage.setBounds(centerX - 125, 330, 250, 27);
        login.add(returnMessage);

        // Action Listeners
        sendLogin.addActionListener(listener -> {
            String userName;
            String password;
            int id;
            try {
                userName = username.getText();
                password = this.password.getText();
                id = Integer.parseInt(userName);
                String accountType = DBRequests.isEmployee(id);
                try {
                    if (accountType.equals("1") && password.equals(DBRequests.getPassword(id))) {
                        SystemInfo.setUser(new HR(id, DBRequests.getFirstName(id), DBRequests.getLastName(id), DBRequests.getAddress(id), Integer.parseInt(DBRequests.getAge(id)), DBRequests.getGender(id), Integer.parseInt(DBRequests.getSalary(id))));
                        GUIInfo.getCL().show(GUIInfo.getCont(), "HRMenu");
                        NonHREmployeeInfo.NonHRrefresh();
                        HREmployeeInfoSearch.HRrefresh();
                    } else if (accountType.equals("0") && password.equals(DBRequests.getPassword(id))) {
                        SystemInfo.setUser(new NonHR(id, DBRequests.getFirstName(id), DBRequests.getLastName(id), DBRequests.getAddress(id), Integer.parseInt(DBRequests.getAge(id)), DBRequests.getGender(id), Integer.parseInt(DBRequests.getSalary(id))));
                        GUIInfo.getCL().show(GUIInfo.getCont(), "NonHRMenu");
                        NonHREmployeeInfo.NonHRrefresh();
                        HREmployeeInfoSearch.HRrefresh();
                    } else if (accountType.equals("User does not exist")) {
                        returnMessage.setText(accountType);
                    } else {
                        returnMessage.setText("Incorrect password");
                    }
                } catch (Exception e) {}
            } catch (Exception e) {
                returnMessage.setText("A valid ID does not include letters");
            }
        });
    }

    /**
     * Returns the LoginPage JPanel.
     */
    public static JPanel getPage() {
        return login;
    }
}
