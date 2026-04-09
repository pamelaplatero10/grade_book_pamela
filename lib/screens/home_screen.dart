import 'package:flutter/material.dart';
import 'package:grade_book_pamela/model/student_bk.dart';
import 'package:grade_book_pamela/screens/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Student> _estudiantes = [
    Student(id: '1', nombre: 'María López', nota: 9.2),
    Student(id: '2', nombre: 'Carlos Hernández', nota: 7.5),
    Student(id: '3', nombre: 'Ana Martínez', nota: 5.8),
    Student(id: '4', nombre: 'José Rivera', nota: 8.1),
    Student(id: '5', nombre: 'Cristian Portillo', nota: 6.1),
  ];

  void _handleLogout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  // 💗 ahora usa tonos del tema (más consistente)
  Color _getColorForNota(double nota, BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (nota >= 9.0) return colors.primary; // rosa fuerte 💗
    if (nota >= 7.0) return colors.secondary;
    if (nota >= 6.0) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('GradeBook Pamela 💗'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Cerrar Sesión',
            onPressed: _handleLogout,
          )
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mis Estudiantes',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_estudiantes.length} estudiantes registrados',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      Icons.analytics_outlined,
                      color: colors.primary,
                      size: 32,
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Promedio General',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                        ),
                        Text(
                          (_estudiantes.fold<double>(
                                    0.0,
                                    (suma, est) => suma + est.nota,
                                  ) /
                                  _estudiantes.length)
                              .toStringAsFixed(1),
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors.primary,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _estudiantes.length,
              itemBuilder: (context, index) {
                final estudiante = _estudiantes[index];
                return _StudentCard(
                  estudiante: estudiante,
                  colorNota: _getColorForNota(estudiante.nota, context),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Próximamente: Agregar estudiante'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        icon: const Icon(Icons.person_add_rounded),
        label: const Text('Agregar'),
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  final Student estudiante;
  final Color colorNota;

  const _StudentCard({
    required this.estudiante,
    required this.colorNota,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        leading: CircleAvatar(
          backgroundColor: colors.primaryContainer,
          child: Text(
            estudiante.nombre[0],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: colors.onPrimaryContainer,
            ),
          ),
        ),

        title: Text(
          estudiante.nombre,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),

        subtitle: Text(
          estudiante.estadoNota,
          style: TextStyle(color: colorNota),
        ),

        trailing: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: colorNota.withOpacity(0.1), // 🔥 FIX
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            estudiante.notaFormateada,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: colorNota,
            ),
          ),
        ),
      ),
    );
  }
}