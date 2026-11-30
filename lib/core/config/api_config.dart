class ApiConfig {
  static const String renderUrl = 'https://cold2hot-backend.onrender.com/api/v1';
  static const String webLocalUrl = 'http://localhost:8080/api/v1';
  static const String androidEmulatorUrl = 'http://10.0.2.2:8080/api/v1';

  /// Por defecto, el backend desplegado en Render (también al correr la versión web en localhost).
  /// El backend local se elige en el login o en Perfil.
  static String get defaultBaseUrl => renderUrl;
}
