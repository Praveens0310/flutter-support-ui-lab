import 'package:flutter/material.dart';

void main() => runApp(const SupportApp());

class Ticket {
  const Ticket({required this.id, required this.title, required this.status,
    required this.priority, required this.requester, required this.description});
  final String id, title, status, priority, requester, description;
}

const tickets = <Ticket>[
  Ticket(id: 'SUP-101', title: 'Checkout payment fails on retry', status: 'Open',
      priority: 'High', requester: 'Asha', description: 'Retry after a declined card shows a blank confirmation screen.'),
  Ticket(id: 'SUP-102', title: 'Password reset email delayed', status: 'In Progress',
      priority: 'Medium', requester: 'Rohan', description: 'Reset emails arrive after 20 minutes for some users.'),
  Ticket(id: 'SUP-103', title: 'Add invoice download button', status: 'Open',
      priority: 'Low', requester: 'Meera', description: 'Customers want a PDF invoice from the orders screen.'),
  Ticket(id: 'SUP-104', title: 'App crashes opening notifications', status: 'Resolved',
      priority: 'High', requester: 'Kabir', description: 'Crash fixed by guarding an empty notification payload.'),
];

List<Ticket> filterTickets(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return tickets;
  return tickets.where((t) => t.title.toLowerCase().contains(q) ||
      t.id.toLowerCase().contains(q) || t.status.toLowerCase().contains(q)).toList();
}

class SupportApp extends StatelessWidget {
  const SupportApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Support Tickets',
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: const TicketListScreen(),
      );
}

class TicketListScreen extends StatefulWidget {
  const TicketListScreen({super.key});
  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  String _query = '';
  @override
  Widget build(BuildContext context) {
    final results = filterTickets(_query);
    return Scaffold(
      appBar: AppBar(title: const Text('Support Tickets')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: SearchBar(
            hintText: 'Search by title, ID or status',
            leading: const Icon(Icons.search),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? const Center(child: Text('No tickets match your search'))
              : ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, i) {
                    final t = results[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(child: Text(t.priority[0])),
                        title: Text(t.title),
                        subtitle: Text('${t.id} · ${t.status} · ${t.requester}'),
                        trailing: Chip(label: Text(t.priority)),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => TicketDetailScreen(ticket: t))),
                      ),
                    );
                  },
                ),
        ),
      ]),
    );
  }
}

class TicketDetailScreen extends StatelessWidget {
  const TicketDetailScreen({super.key, required this.ticket});
  final Ticket ticket;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(ticket.id)),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ticket.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Wrap(spacing: 8, children: [
              Chip(label: Text(ticket.status)),
              Chip(label: Text('${ticket.priority} priority')),
              Chip(label: Text(ticket.requester)),
            ]),
            const SizedBox(height: 16),
            Text(ticket.description),
            const SizedBox(height: 24),
            FilledButton(onPressed: () {}, child: const Text('Add reply')),
          ]),
        ),
      );
}
