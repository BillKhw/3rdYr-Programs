import java.awt.event.ActionListener;
import java.awt.event.ActionEvent;
import javax.swing.JFrame;
import javax.swing.JButton;
import java.sql.*;
import javax.swing.JTextField;
import javax.swing.JLabel;
import javax.swing.JOptionPane;

public class ButtonLabelTextFieldDemo {

	private JFrame frame;
	private JTextField patientIDTF;
	private JTextField patientNameTF;
	private JTextField dateOfBirthTF;

	public ButtonLabelTextFieldDemo() { initialize(); }

	private void initialize() {
		frame = new JFrame();
		frame.setVisible(true);
		frame.setBounds(100, 100, 267, 333);
		frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
		frame.getContentPane().setLayout(null);
		
		createAddPatientButton(); // Creates the Add Patient button
		createPatientIDLBL(); // Creates the Patient ID Label
		createPatientIDTF(); // Creates the Patient ID Text Field
		createPatientNameLBL(); // Creates the Patient Name Label
		createPatientNameTF(); // Creates the Patient Name Text Field
		createDateOfBirthLBL(); // Creates the Date of Birth Label
		createDateOfBirthTF(); // Creates the Date of Birth Text Field
	}
	
	// Creates the Add Patient button
	public void createAddPatientButton() {
		JButton addPatientButton = new JButton("Add Patient");
		addPatientButton.setBounds(83, 238, 117, 29);
		frame.getContentPane().add(addPatientButton);
		addPatientButton.addActionListener(new ActionListener() {
			public void actionPerformed(ActionEvent e) {
				// Put code here that you want to run when this button is clicked
				addCustomPatient(); // Adds the new patient to the database when the button is clicked
			}
		});
	}
	
	// Creates Patient ID label
	public void createPatientIDLBL() {
		JLabel patientIDLBL = new JLabel("PatientID");
		patientIDLBL.setBounds(108, 36, 61, 16);
		frame.getContentPane().add(patientIDLBL);
	}
	
	// Creates Patient ID text field
	public void createPatientIDTF() {
		patientIDTF = new JTextField();
		patientIDTF.setBounds(53, 58, 174, 38);
		frame.getContentPane().add(patientIDTF);
		patientIDTF.setColumns(10);
	}
	
	// Creates Patient Name label
	public void createPatientNameLBL() {
		JLabel patientNameLBL = new JLabel("Patient Name");
		patientNameLBL.setBounds(95, 98, 92, 16);
		frame.getContentPane().add(patientNameLBL);
	}
	
	// Creates Patient Name text field
	public void createPatientNameTF() {
		patientNameTF = new JTextField();
		patientNameTF.setColumns(10);
		patientNameTF.setBounds(54, 116, 174, 38);
		frame.getContentPane().add(patientNameTF);
	}
	
	// Creates Date of Birth label
	public void createDateOfBirthLBL() {
		JLabel dateOfBirthLBL = new JLabel("Date of Birth");
		dateOfBirthLBL.setBounds(95, 166, 92, 16);
		frame.getContentPane().add(dateOfBirthLBL);
	}
	
	// Creates Date of Birth text field
	public void createDateOfBirthTF() {
		dateOfBirthTF = new JTextField();
		dateOfBirthTF.setColumns(10);
		dateOfBirthTF.setBounds(54, 179, 174, 38);
		frame.getContentPane().add(dateOfBirthTF);
	}
	
	// Adds a new patient to the 'Patients' table that has values specified by the user (using the text fields)
	public void addCustomPatient() {
		try {
			String query = "INSERT INTO Patients VALUES (?, ?, ?)";
			PreparedStatement stm = Database.connection.prepareStatement(query);
			
			// 'Integer.parseInt(Insert String Here)' turns the 'String' between the parenthesis into an 'int' (unless there are letters inside of the String, then it will crash)
			stm.setInt(1, Integer.parseInt(patientIDTF.getText())); // patientIDTF.getText() gets the text that is inside of the patient id text field
			stm.setString(2, patientNameTF.getText()); // patientNameTF.getText() gets the text that is inside of the patient name text field
			stm.setString(3, dateOfBirthTF.getText()); // dateOfBirthTF.getText() gets the text that is inside of the dateOfBirth text field
			stm.executeUpdate();
			// The line below is ran if the query executes successfully. It shows a JOptionPane (an alert) telling the user that the patient has been added to the database.
			JOptionPane.showMessageDialog(null, "The new patient was added to the database!", "Patient Added!", JOptionPane.DEFAULT_OPTION);
		} catch (Exception e) {
			System.out.println(e);
		}
	}
	
}