import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/treino_provider.dart';
import '../models/treino.dart';
import '../widgets/treino_card.dart';
import '../widgets/treino_filters.dart';
import 'treino_detail_screen.dart';
import 'treino_form_screen.dart';

class TreinosListScreen extends StatefulWidget {
  const TreinosListScreen({super.key});

  @override
  State<TreinosListScreen> createState() => _TreinosListScreenState();
}

class _TreinosListScreenState extends State<TreinosListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool _showFilters = false;
  DateTime? _dataInicio;
  DateTime? _dataFim;
  String? _tipoFiltro;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadTreinos();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _loadTreinos() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TreinoProvider>().loadTreinos(refresh: true);
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      context.read<TreinoProvider>().loadTreinos();
    }
  }

  Future<void> _confirmDelete(Treino treino) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Treino'),
        content: Text('Deseja realmente excluir o treino de ${_formatDate(treino.data)}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final success = await context.read<TreinoProvider>().deleteTreino(treino.id!);
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Treino excluído com sucesso')),
        );
      }
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  List<Treino> _filterTreinos(List<Treino> treinos) {
    var filtered = treinos;

    // Filtro por busca
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((treino) {
        final query = _searchQuery.toLowerCase();
        return treino.tipo.toLowerCase().contains(query) ||
            treino.tecnicas.any((t) => t.toLowerCase().contains(query)) ||
            (treino.anotacoes?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // Filtro por data
    if (_dataInicio != null) {
      filtered = filtered.where((t) => t.data.isAfter(_dataInicio!.subtract(const Duration(days: 1)))).toList();
    }
    if (_dataFim != null) {
      filtered = filtered.where((t) => t.data.isBefore(_dataFim!.add(const Duration(days: 1)))).toList();
    }

    // Filtro por tipo
    if (_tipoFiltro != null) {
      filtered = filtered.where((t) => t.tipo == _tipoFiltro).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Treinos'),
        actions: [
          IconButton(
            icon: Icon(_showFilters ? Icons.filter_list : Icons.filter_list_outlined),
            onPressed: () {
              setState(() {
                _showFilters = !_showFilters;
              });
            },
            tooltip: 'Filtros',
          ),
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () async {
              await context.read<TreinoProvider>().syncNow();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sincronização concluída')),
                );
              }
            },
            tooltip: 'Sincronizar',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<TreinoProvider>().loadTreinos(refresh: true),
            tooltip: 'Atualizar',
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar treinos...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
        ),
      ),
      body: Consumer<TreinoProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.treinos.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null && provider.treinos.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    provider.errorMessage!,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red[700]),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadTreinos(refresh: true),
                    child: const Text('Tentar Novamente'),
                  ),
                ],
              ),
            );
          }

          final filteredTreinos = _filterTreinos(provider.treinos);
          final hasPendentes = provider.treinos.any((t) => !t.sincronizado);

          return Column(
            children: [
              // Indicador de sincronização pendente
              if (hasPendentes)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  color: Colors.orange[50],
                  child: Row(
                    children: [
                      Icon(Icons.sync, color: Colors.orange[700], size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Há treinos pendentes de sincronização',
                          style: TextStyle(color: Colors.orange[900], fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              // Filtros
              if (_showFilters)
                TreinoFilters(
                  dataInicio: _dataInicio,
                  dataFim: _dataFim,
                  tipoFiltro: _tipoFiltro,
                  onFilterChanged: (dataInicio, dataFim, tipoFiltro) {
                    setState(() {
                      _dataInicio = dataInicio;
                      _dataFim = dataFim;
                      _tipoFiltro = tipoFiltro;
                    });
                  },
                ),
              // Lista de treinos
              Expanded(
                child: filteredTreinos.isEmpty && provider.treinos.isNotEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_off, size: 80, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            Text(
                              'Nenhum treino encontrado',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: Colors.grey[600],
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tente ajustar os filtros ou busca',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      )
                    : provider.treinos.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.sports_martial_arts, size: 80, color: Colors.grey[400]),
                                const SizedBox(height: 16),
                                Text(
                                  'Nenhum treino registrado',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        color: Colors.grey[600],
                                      ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Toque no botão + para adicionar seu primeiro treino',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.grey[600]),
                                ),
                              ],
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: () => provider.loadTreinos(refresh: true),
                            child: ListView.builder(
                              controller: _scrollController,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              itemCount: filteredTreinos.length + (provider.isLoading ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index >= filteredTreinos.length) {
                                  return const Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                }

                                final treino = filteredTreinos[index];
                                return TreinoCard(
                                  treino: treino,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => TreinoDetailScreen(treino: treino),
                                      ),
                                    );
                                  },
                                  onDelete: () => _confirmDelete(treino),
                                );
                              },
                            ),
                          ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TreinoFormScreen(),
            ),
          ).then((_) {
            // Recarregar lista após criar/editar
            context.read<TreinoProvider>().loadTreinos(refresh: true);
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

