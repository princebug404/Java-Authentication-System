package com.zilch.loginProject.dao;

import com.zilch.loginProject.model.User;
import com.zilch.loginProject.utilities.DBConnection;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDao {

    public UserDao() {

    }

    public RegistrationStatus registerUser(User user) {


        try {
            Connection connection = DBConnection.getConnection();
            String query = "insert into users values (?, ?, ?, ?)";
            PreparedStatement preparedStatement = connection.prepareStatement(query);

            preparedStatement.setString(1, user.getFullName());
            preparedStatement.setString(2, user.getUsername());
            preparedStatement.setString(3, user.getEmail());
            preparedStatement.setString(4, user.getPassword());

            preparedStatement.executeUpdate();

            preparedStatement.close();
            connection.close();

        } catch (SQLException e) {
            if (e.getErrorCode() == 1062) {
                String message = e.getMessage();

                if (message.contains("PRIMARY")) {
                    return RegistrationStatus.USERNAME_EXISTS;
                } else if (message.contains("email")) {
                    return RegistrationStatus.EMAIL_EXISTS;
                } else {
                    return RegistrationStatus.DATABASE_ERROR;
                }
            }
        }

        return RegistrationStatus.SUCCESS;
    }

    public User loginUser(User user) throws SQLException {


        String query = """
                        select * 
                        from users
                        where ((username = ?) or (email = ?)) 
                        and password = ?
                """;


        try (
                Connection connection = DBConnection.getConnection();
                PreparedStatement preparedStatement = connection.prepareStatement(query)
        ) {
            preparedStatement.setString(1, user.getUsername());
            preparedStatement.setString(2, user.getEmail());
            preparedStatement.setString(3, user.getPassword());

            ResultSet resultSet = preparedStatement.executeQuery();

            if (resultSet.next()) {
                user.setFullName(resultSet.getString("fullName"));
                user.setUsername(resultSet.getString("username"));
                user.setEmail(resultSet.getString("email"));
                user.setPassword(null);

                resultSet.close();
                return user;
            }

            resultSet.close();
            return null;


        } catch (SQLException e) {
            return null;
        }


    }

    public Boolean rememberUser(User user) {

        String query = """
                insert into cookies (username, expiryDate, token)
                values (?, ?, ?)
                on duplicate key update 
                expiryDate = values(expiryDate),
                token = values(token)
                """;
        try (
                Connection connection = DBConnection.getConnection();
                PreparedStatement preparedStatement = connection.prepareStatement(query)
        ) {

            preparedStatement.setString(1, user.getUsername());
            preparedStatement.setString(2, user.getRememberDate());
            preparedStatement.setString(3, user.getRandomToken());

            preparedStatement.executeUpdate();

            return true;

        } catch (SQLException e) {
            return false;
        }

    }

    public User findUserByRememberToken(String token) {


        String query = "select * from cookies where token = ?";
        String query2 = "select * from users where username = ?";

        try (
                Connection connection = DBConnection.getConnection();
                PreparedStatement preparedStatement = connection.prepareStatement(query);
                PreparedStatement preparedStatement1 = connection.prepareStatement(query2);
                ) {

            preparedStatement.setString(1, token);
            ResultSet resultSet = preparedStatement.executeQuery();


            if (resultSet.next()) {
                if (resultSet.getString("token").equals(token)) {
                    preparedStatement1.setString(1, resultSet.getString("username"));
                    ResultSet resultSet2 = preparedStatement1.executeQuery();

                    if (resultSet2.next()) {
                    User user = new User();

                    user.setFullName(resultSet2.getString(1));
                    user.setUsername(resultSet2.getString(2));
                    user.setEmail(resultSet2.getString(3));

                    resultSet.close();
                    resultSet2.close();

                    return user;
                    }
                }

            }

        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
        return null;
    }
}
