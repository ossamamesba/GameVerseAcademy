package ma.ac.esi.gameverseacademy.service;

import java.sql.SQLException;
import ma.ac.esi.gameverseacademy.repository.UserRepository;

public class UserService {
    
    private final UserRepository userRepository;
    
    public UserService() {
        this.userRepository = new UserRepository();
    }

    /**
     * Méthode pour authentifier l'utilisateur
     */
    public boolean authenticate(String login, String password) {
        try {
            // On appelle la méthode du repository qui vérifie en base de données
            return userRepository.userExists(login, password);
        } catch (SQLException e) {
            // On affiche l'erreur dans la console pour le débogage
            e.printStackTrace();
            return false;
        }
    }

    // Vous pouvez garder celle-ci si elle est utilisée ailleurs, 
    // mais authenticate() est plus propre pour le Controller.
    public boolean finUserByCredentials(String login, String password) throws SQLException {
        return userRepository.userExists(login, password);
    }
}
