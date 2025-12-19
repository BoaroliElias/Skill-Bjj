import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/treino.dart';
import '../providers/treino_provider.dart';

class TreinoFormScreen extends StatefulWidget {
  final Treino? treino;

  const TreinoFormScreen({super.key, this.treino});

  @override
  State<TreinoFormScreen> createState() => _TreinoFormScreenState();
}

class _TreinoFormScreenState extends State<TreinoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tipoController = TextEditingController();
  final _anotacoesController = TextEditingController();
  final _duracaoController = TextEditingController();
  
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  List<String> _tecnicas = [];
  final _tecnicaController = TextEditingController();

  bool get isEditing => widget.treino != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      final treino = widget.treino!;
      _selectedDate = treino.data;
      _selectedTime = TimeOfDay.fromDateTime(treino.data);
      _tipoController.text = treino.tipo;
      _duracaoController.text = treino.duracaoMinutos.toString();
      _anotacoesController.text = treino.anotacoes ?? '';
      _tecnicas = List.from(treino.tecnicas);
    }
  }

  @override
  void dispose() {
    _tipoController.dispose();
    _anotacoesController.dispose();
    _duracaoController.dispose();
    _tecnicaController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _addTecnica() {
    final tecnica = _tecnicaController.text.trim();
    if (tecnica.isNotEmpty && !_tecnicas.contains(tecnica)) {
      setState(() {
        _tecnicas.add(tecnica);
        _tecnicaController.clear();
      });
    }
  }

  void _removeTecnica(String tecnica) {
    setState(() {
      _tecnicas.remove(tecnica);
    });
  }

  Future<void> _saveTreino() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final dataCompleta = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final treino = Treino(
      id: widget.treino?.id,
      data: dataCompleta,
      duracaoMinutos: int.parse(_duracaoController.text),
      tipo: _tipoController.text.trim(),
      tecnicas: _tecnicas,
      anotacoes: _anotacoesController.text.trim().isEmpty
          ? null
          : _anotacoesController.text.trim(),
    );

    final provider = context.read<TreinoProvider>();
    final success = isEditing
        ? await provider.updateTreino(treino)
        : await provider.createTreino(treino);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isEditing
              ? 'Treino atualizado com sucesso'
              : 'Treino criado com sucesso'),
        ),
      );
      Navigator.pop(context, true);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Erro ao salvar treino'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Treino' : 'Novo Treino'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Data e Hora
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Data e Hora',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _selectDate,
                            icon: const Icon(Icons.calendar_today),
                            label: Text(DateFormat('dd/MM/yyyy').format(_selectedDate)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _selectTime,
                            icon: const Icon(Icons.access_time),
                            label: Text(_selectedTime.format(context)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Tipo de Treino
            TextFormField(
              controller: _tipoController,
              decoration: const InputDecoration(
                labelText: 'Tipo de Treino *',
                hintText: 'Ex: Treino Livre, Aula Técnica, Sparring',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.sports_martial_arts),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Tipo de treino é obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Duração
            TextFormField(
              controller: _duracaoController,
              decoration: const InputDecoration(
                labelText: 'Duração (minutos) *',
                hintText: 'Ex: 90',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.timer),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Duração é obrigatória';
                }
                final duracao = int.tryParse(value);
                if (duracao == null || duracao <= 0) {
                  return 'Duração deve ser um número positivo';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Técnicas
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Técnicas Praticadas',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _tecnicaController,
                            decoration: const InputDecoration(
                              hintText: 'Ex: Armbar, Kimura',
                              border: OutlineInputBorder(),
                            ),
                            onFieldSubmitted: (_) => _addTecnica(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: _addTecnica,
                          icon: const Icon(Icons.add),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    if (_tecnicas.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _tecnicas.map((tecnica) {
                          return Chip(
                            label: Text(tecnica),
                            onDeleted: () => _removeTecnica(tecnica),
                            deleteIcon: const Icon(Icons.close, size: 18),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Anotações
            TextFormField(
              controller: _anotacoesController,
              decoration: const InputDecoration(
                labelText: 'Anotações',
                hintText: 'Observações sobre o treino...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.note),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 24),
            // Botão Salvar
            ElevatedButton(
              onPressed: _saveTreino,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Salvar Treino'),
            ),
          ],
        ),
      ),
    );
  }
}

