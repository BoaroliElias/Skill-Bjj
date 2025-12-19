import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TreinoFilters extends StatefulWidget {
  final DateTime? dataInicio;
  final DateTime? dataFim;
  final String? tipoFiltro;
  final Function(DateTime?, DateTime?, String?) onFilterChanged;

  const TreinoFilters({
    super.key,
    this.dataInicio,
    this.dataFim,
    this.tipoFiltro,
    required this.onFilterChanged,
  });

  @override
  State<TreinoFilters> createState() => _TreinoFiltersState();
}

class _TreinoFiltersState extends State<TreinoFilters> {
  DateTime? _dataInicio;
  DateTime? _dataFim;
  String? _tipoFiltro;

  final List<String> _tiposComuns = [
    'Treino Livre',
    'Aula Técnica',
    'Sparring',
    'Drill',
    'Competição',
  ];

  @override
  void initState() {
    super.initState();
    _dataInicio = widget.dataInicio;
    _dataFim = widget.dataFim;
    _tipoFiltro = widget.tipoFiltro;
  }

  Future<void> _selectDataInicio() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dataInicio ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dataInicio = picked;
        widget.onFilterChanged(_dataInicio, _dataFim, _tipoFiltro);
      });
    }
  }

  Future<void> _selectDataFim() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dataFim ?? DateTime.now(),
      firstDate: _dataInicio ?? DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dataFim = picked;
        widget.onFilterChanged(_dataInicio, _dataFim, _tipoFiltro);
      });
    }
  }

  void _clearFilters() {
    setState(() {
      _dataInicio = null;
      _dataFim = null;
      _tipoFiltro = null;
      widget.onFilterChanged(null, null, null);
    });
  }

  bool get hasFilters => _dataInicio != null || _dataFim != null || _tipoFiltro != null;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filtros',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (hasFilters)
                  TextButton.icon(
                    onPressed: _clearFilters,
                    icon: const Icon(Icons.clear, size: 18),
                    label: const Text('Limpar'),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            // Filtro por data
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _selectDataInicio,
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text(
                      _dataInicio != null
                          ? DateFormat('dd/MM/yyyy').format(_dataInicio!)
                          : 'Data Início',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Text('até'),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _selectDataFim,
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text(
                      _dataFim != null
                          ? DateFormat('dd/MM/yyyy').format(_dataFim!)
                          : 'Data Fim',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Filtro por tipo
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _tiposComuns.map((tipo) {
                final isSelected = _tipoFiltro == tipo;
                return FilterChip(
                  label: Text(tipo),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _tipoFiltro = selected ? tipo : null;
                      widget.onFilterChanged(_dataInicio, _dataFim, _tipoFiltro);
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

