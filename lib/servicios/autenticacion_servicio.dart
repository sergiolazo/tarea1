import '../modelos/usuario.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AutenticacionServicio {
  // Inicio de sesión clásico
  Future<Usuario> ingresar(String correo, String contrasena) async {
    if (correo == 'sergio@gmail.com' && contrasena == '12345') {
      return Usuario(correo: correo, token: 'token-sergio');
    }
    throw Exception('Correo o contraseña incorrectos');
  }

  // Registro clásico
  Future<Usuario> registrar(String correo, String contrasena) async {
    if (correo == 'sergio@gmail.com' && contrasena == '12345') {
      return Usuario(correo: correo, token: 'token-sergio');
    }
    throw Exception('Solo se permite el usuario sergio@gmail.com');
  }

  // Inicio de sesión con Google/Gmail
  Future<Usuario?> ingresarConGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn();
    final GoogleSignInAccount? cuenta = await googleSignIn.signIn();
    if (cuenta == null) return null; // usuario canceló

    // Puedes usar cuenta.email y cuenta.id para tu lógica propia
    // Generamos un token ficticio para el ejemplo:
    return Usuario(correo: cuenta.email, token: cuenta.id);
  }
}



/*

import '../modelos/usuario.dart';

class AutenticacionServicio {
  // Solo permite el usuario fijo
  Future<Usuario> ingresar(String correo, String contrasena) async {
    if (correo == 'sergio@gmail.com' && contrasena == '12345') {
      return Usuario(correo: correo, token: 'token-sergio');
    }
    throw Exception('Correo o contraseña incorrectos');
  }

  Future<Usuario> registrar(String correo, String contrasena) async {
    if (correo == 'sergio@gmail.com' && contrasena == '12345') {
      return Usuario(correo: correo, token: 'token-sergio');
    }
    throw Exception('Solo se permite el usuario sergio@gmail.com');
  }
}
*/