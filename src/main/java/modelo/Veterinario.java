package modelo;

public class Veterinario {
	 private int idVeterinario;
	    private String nombres;
	    private String apellidos;
	    private String especialidad;
		public Veterinario() {
			super();
		}
		public int getIdVeterinario() {
			return idVeterinario;
		}
		public void setIdVeterinario(int idVeterinario) {
			this.idVeterinario = idVeterinario;
		}
		public String getNombres() {
			return nombres;
		}
		public void setNombres(String nombres) {
			this.nombres = nombres;
		}
		public String getApellidos() {
			return apellidos;
		}
		public void setApellidos(String apellidos) {
			this.apellidos = apellidos;
		}
		public String getEspecialidad() {
			return especialidad;
		}
		public void setEspecialidad(String especialidad) {
			this.especialidad = especialidad;
		}
	    

}
