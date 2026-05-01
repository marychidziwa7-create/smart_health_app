import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/claims_provider.dart';
import 'submit_claim_screen.dart';

class ClaimsListScreen extends StatefulWidget {
  final bool autoOpenSubmit;
  const ClaimsListScreen({super.key, this.autoOpenSubmit = false});

  @override
  State<ClaimsListScreen> createState() => _ClaimsListScreenState();
}

class _ClaimsListScreenState extends State<ClaimsListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ClaimsProvider>(context, listen: false).fetchClaims();
      if (widget.autoOpenSubmit) {
        _navigateToSubmitClaim();
      }
    });
  }

  void _navigateToSubmitClaim() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SubmitClaimScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Claims'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Consumer<ClaimsProvider>(
        builder: (context, claimsProvider, child) {
          if (claimsProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (claimsProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${claimsProvider.error}'),
                  ElevatedButton(
                    onPressed: () => claimsProvider.fetchClaims(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (claimsProvider.claims.isEmpty) {
            return const Center(child: Text('No claims found.'));
          }

          return ListView.builder(
            itemCount: claimsProvider.claims.length,
            padding: const EdgeInsets.all(8.0),
            itemBuilder: (context, index) {
              final claim = claimsProvider.claims[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                child: ListTile(
                  leading: Icon(
                    _getStatusIcon(claim.status),
                    color: _getStatusColor(claim.status),
                    size: 32,
                  ),
                  title: Text(claim.description, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Submitted: ${claim.submissionDate}\nAmount: \$${claim.amount.toStringAsFixed(2)}'),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(claim.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      claim.status.toUpperCase(),
                      style: TextStyle(
                        color: _getStatusColor(claim.status),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToSubmitClaim,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Icons.check_circle;
      case 'pending':
        return Icons.hourglass_empty;
      case 'rejected':
        return Icons.cancel;
      default:
        return Icons.help_outline;
    }
  }
}
