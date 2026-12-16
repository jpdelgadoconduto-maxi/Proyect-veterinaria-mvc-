package modelo;

public class Internamiento {
    private int idInternamiento;
    private String cubiculo;
    private String nombreMascota;
    private String tipoMascota;
    private String motivoEstadia;
    private String duenoNombre;
    private String duenoTelefono;
    private String fechaIngreso;
    private String observaciones;
    private String estado;

    public Internamiento() {
    }

    public int getIdInternamiento() {
        return idInternamiento;
    }

    public void setIdInternamiento(int idInternamiento) {
        this.idInternamiento = idInternamiento;
    }

    public String getCubiculo() {
        return cubiculo;
    }

    public void setCubiculo(String cubiculo) {
        this.cubiculo = cubiculo;
    }

    public String getNombreMascota() {
        return nombreMascota;
    }

    public void setNombreMascota(String nombreMascota) {
        this.nombreMascota = nombreMascota;
    }

    public String getTipoMascota() {
        return tipoMascota;
    }

    public void setTipoMascota(String tipoMascota) {
        this.tipoMascota = tipoMascota;
    }

    public String getMotivoEstadia() {
        return motivoEstadia;
    }

    public void setMotivoEstadia(String motivoEstadia) {
        this.motivoEstadia = motivoEstadia;
    }

    public String getDuenoNombre() {
        return duenoNombre;
    }

    public void setDuenoNombre(String duenoNombre) {
        this.duenoNombre = duenoNombre;
    }

    public String getDuenoTelefono() {
        return duenoTelefono;
    }

    public void setDuenoTelefono(String duenoTelefono) {
        this.duenoTelefono = duenoTelefono;
    }

    public String getFechaIngreso() {
        return fechaIngreso;
    }

    public void setFechaIngreso(String fechaIngreso) {
        this.fechaIngreso = fechaIngreso;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }
}
