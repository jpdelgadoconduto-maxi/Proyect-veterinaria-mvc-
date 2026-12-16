package interfaces;

import modelo.Usuario;

public interface UsuarioInterface {
	public Usuario validarLogin(String username, String password);

}
