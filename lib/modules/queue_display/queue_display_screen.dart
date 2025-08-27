import 'package:flutter/material.dart';
import 'package:display/core/index.dart';
import 'package:display/shared/index.dart';

class QueueDisplayScreen extends StatefulWidget {
  const QueueDisplayScreen({super.key});

  @override
  State<QueueDisplayScreen> createState() => _QueueDisplayScreenState();
}

class _QueueDisplayScreenState extends State<QueueDisplayScreen>
    with TickerProviderStateMixin {
  final ConnectionManager _connectionManager = ConnectionManager();
  final ScenarioManager _scenarioManager = ScenarioManager();

  // Controladores de animación para llamadas visuales
  late AnimationController _callAnimationController;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // Turno que está siendo llamado
  TicketModel? _calledTicket;
  bool _isCalling = false;

  @override
  void initState() {
    super.initState();
    _connectionManager.startTransmission();

    // Inicializar controladores de animación
    _callAnimationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Escuchar cambios en los turnos para detectar llamadas
    _setupTicketListener();
  }

  void _setupTicketListener() {
    _connectionManager.ticketsStream.listen((tickets) {
      final inProgressTickets = tickets.where((t) => t.isInProgress).toList();

      // Detectar si hay un nuevo turno siendo atendido
      if (inProgressTickets.isNotEmpty) {
        final latestTicket = inProgressTickets.first;
        if (_calledTicket?.id != latestTicket.id) {
          _calledTicket = latestTicket;
          _triggerCallAnimation();
        }
      }
    });
  }

  void _triggerCallAnimation() {
    setState(() {
      _isCalling = true;
    });

    // Iniciar animación de llamada
    _callAnimationController.forward().then((_) {
      _callAnimationController.reverse();
    });

    // Iniciar animación de pulso
    _pulseController.repeat(reverse: true);

    // Detener la llamada después de 5 segundos
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _isCalling = false;
        });
        _pulseController.stop();
        _pulseController.reset();
      }
    });
  }

  @override
  void dispose() {
    _callAnimationController.dispose();
    _pulseController.dispose();
    _connectionManager.stopTransmission();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutralLight,
      body: SafeArea(
        child: Column(
          children: [
            // Header con información del sistema
            _buildHeader(),
            // Contenido principal - Turnos en espera
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: _buildQueueContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDarkTransparent,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.queue, color: Colors.white, size: 32),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              'Sistema de Turnos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          // Indicador de estado
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Activo',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQueueContent() {
    return StreamBuilder<List<TicketModel>>(
      stream: _connectionManager.ticketsStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildErrorState();
        }

        if (!snapshot.hasData) {
          return _buildLoadingState();
        }

        final tickets = snapshot.data!;
        final waitingTickets = tickets.where((t) => t.isWaiting).toList();
        final inProgressTickets = tickets.where((t) => t.isInProgress).toList();

        return Column(
          children: [
            // Llamada visual prominente cuando hay un turno siendo llamado
            if (_isCalling && _calledTicket != null)
              _buildCallVisual(_calledTicket!),

            // Contenido principal en 2 columnas verticales
            Expanded(
              child: Row(
                children: [
                  // Columna izquierda - Turnos en espera
                  Expanded(child: _buildWaitingSection(waitingTickets)),
                  const SizedBox(width: 24),
                  // Columna derecha - Turnos siendo atendidos
                  Expanded(child: _buildInProgressSection(inProgressTickets)),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCallVisual(TicketModel ticket) {
    return AnimatedBuilder(
      animation: _callAnimationController,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.only(bottom: 24),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green.shade400, Colors.green.shade600],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withValues(alpha: 0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            children: [
              // Icono de llamada con animación de pulso
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _pulseAnimation.value,
                    child: Icon(Icons.call_made, color: Colors.white, size: 48),
                  );
                },
              ),
              const SizedBox(height: 16),
              // Texto de llamada
              Text(
                '¡TURNO LLAMADO!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              // Número de turno
              Text(
                ticket.ticketNumber,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              // Departamento
              Text(
                'Departamento: ${ticket.department}',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: 8),
              // Técnico asignado
              Text(
                'Atendiendo: ${ticket.assignedTechnicianName}',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white.withValues(alpha: 0.9),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              // Cargo del técnico
              Text(
                '${ticket.assignedTechnician?.title ?? ''}',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildWaitingSection(List<TicketModel> waitingTickets) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header de la columna
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.orange.shade300),
          ),
          child: Row(
            children: [
              Icon(Icons.schedule, color: Colors.orange.shade700, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Turnos en Espera',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange.shade600,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${waitingTickets.length}',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Lista de turnos en espera
        Expanded(
          child: waitingTickets.isEmpty
              ? _buildEmptyState('No hay turnos en espera')
              : _buildTicketsList(waitingTickets, isWaiting: true),
        ),
      ],
    );
  }

  Widget _buildInProgressSection(List<TicketModel> inProgressTickets) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header de la columna
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade300),
          ),
          child: Row(
            children: [
              Icon(Icons.person, color: Colors.blue.shade700, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Siendo Atendidos',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.shade600,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${inProgressTickets.length}',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Lista de turnos siendo atendidos
        Expanded(
          child: inProgressTickets.isEmpty
              ? _buildEmptyState('No hay turnos siendo atendidos')
              : _buildTicketsList(inProgressTickets, isWaiting: false),
        ),
      ],
    );
  }

  Widget _buildTicketsList(
    List<TicketModel> tickets, {
    required bool isWaiting,
  }) {
    return ListView.builder(
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: _buildTicketCard(ticket, isWaiting: isWaiting),
        );
      },
    );
  }

  Widget _buildTicketCard(TicketModel ticket, {required bool isWaiting}) {
    final isHighPriority = ticket.isPriority;

    return Container(
      decoration: BoxDecoration(
        color: isWaiting
            ? (isHighPriority ? Colors.red.shade50 : Colors.orange.shade50)
            : Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isWaiting
              ? (isHighPriority ? Colors.red : Colors.orange)
              : Colors.blue,
          width: isHighPriority ? 3 : 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Número de turno (grande y prominente)
            Expanded(
              flex: 2,
              child: Text(
                ticket.ticketNumber,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: isWaiting
                      ? (isHighPriority
                            ? Colors.red.shade700
                            : Colors.orange.shade700)
                      : Colors.blue.shade700,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: 16),
            // Información del turno
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Departamento
                  Text(
                    ticket.department,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Técnico asignado o información de espera
                  if (isWaiting) ...[
                    Text(
                      'Estado: En Espera',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ] else ...[
                    // Para turnos siendo atendidos, usar flecha para mostrar relación
                    Row(
                      children: [
                        // Usuario del turno
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Usuario:',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.black54,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  ticket.customerName ?? 'Sin nombre',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Flecha que conecta usuario con técnico
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Icon(
                            Icons.arrow_forward,
                            color: Colors.blue.shade600,
                            size: 20,
                          ),
                        ),
                        // Técnico que atiende
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade100,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.blue.shade300),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Atendiendo:',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.blue.shade700,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  ticket.assignedTechnicianName,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade800,
                                  ),
                                ),
                                Text(
                                  ticket.assignedTechnician?.title ??
                                      'Sin cargo',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.blue.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (isHighPriority) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'PRIORIDAD ALTA',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Icon(Icons.inbox_outlined, size: 48, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
          SizedBox(height: 24),
          Text(
            'Cargando turnos...',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red),
          SizedBox(height: 16),
          Text(
            'Error al cargar los turnos',
            style: TextStyle(
              fontSize: 18,
              color: Colors.red,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
