import 'package:flutter/material.dart';
import '../models/prescription.dart';
import '../models/prescription_preview_screen.dart';

class PrescriptionFormScreen extends StatefulWidget {
  final String doctorName;
  const PrescriptionFormScreen({required this.doctorName, super.key});

  @override
  State<PrescriptionFormScreen> createState() => _PrescriptionFormScreenState();
}

class _PrescriptionFormScreenState extends State<PrescriptionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final Prescription presc = Prescription();

  // --- SUGGESTIONS ---
  final List<String> _pillSuggestions = [
    'Paracetamol 500mg',
    'Amoxicillin 500mg',
    'Ibuprofen 200mg',
    'Metformin 500mg',
    'Aspirin 100mg',
    'Omeprazole 20mg',
    'Cefalexin 250mg',
    'Loratadine 10mg',
  ];

  final List<String> _diagnosisSuggestions = [
    'Амьсгалын замын халдвар',
    'Толгой өвдөлт',
    'Ходоодны үрэвсэл',
    'Даралт ихсэлт',
    'Томуу, томуу төст өвчин',
    'Ханиад, хоолойн өвдөлт',
  ];

  final List<String> _usageSuggestions = [
    'Өдөрт 3 удаа хоолны дараа',
    'Өдөрт 2 удаа хоолны өмнө',
    'Орой унтахын өмнө',
    'Хэрэглэх зааврын дагуу',
  ];

  @override
  void initState() {
    super.initState();
    presc.doctorName = widget.doctorName;
    presc.clinicName = 'Нэгдсэн Эмнэлэг (Mock)';
    presc.doctorPhone = '9900-0000';
    presc.rxLines = [RxLine()];
  }

  void addRxLine() => setState(() => presc.rxLines.add(RxLine()));

  void removeRxLine(int index) {
    if (presc.rxLines.length == 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Хамгийн сүүлийн мөрийг устгах боломжгүй.')),
      );
      return;
    }
    setState(() => presc.rxLines.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Эмийн Жор бичих')),
      body: Container(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _sectionTitle('Өвчтөний мэдээлэл'),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(labelText: 'Овог'),
                            validator: (v) => v!.isEmpty ? 'Овог оруулна уу' : null,
                            onSaved: (v) => presc.patientLastName = v ?? '',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(labelText: 'Нэр'),
                            validator: (v) => v!.isEmpty ? 'Нэр оруулна уу' : null,
                            onSaved: (v) => presc.patientFirstName = v ?? '',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(labelText: 'Нас'),
                            keyboardType: TextInputType.number,
                            validator: (v) => v!.isEmpty ? 'Нас оруулна уу' : null,
                            onSaved: (v) => presc.age = v ?? '',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(labelText: 'Хүйс (эрэгтэй / эмэгтэй)'),
                            validator: (v) => v!.isEmpty ? 'Хүйс оруулна уу' : null,
                            onSaved: (v) => presc.sex = v ?? '',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Autocomplete<String>(
                            optionsBuilder: (TextEditingValue textEditingValue) {
                              if (textEditingValue.text == '') return const Iterable<String>.empty();
                              return _diagnosisSuggestions.where((String option) {
                                return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                              });
                            },
                            fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                              return TextFormField(
                                controller: controller,
                                focusNode: focusNode,
                                decoration: const InputDecoration(labelText: 'Онош'),
                                validator: (v) => v!.isEmpty ? 'Онош оруулна уу' : null,
                                onSaved: (v) => presc.diagnosis = v ?? '',
                              );
                            },
                            onSelected: (String selection) {
                              presc.diagnosis = selection;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'Регистрийн №'),
                      validator: (v) => v!.isEmpty ? 'Рег. № оруулна уу' : null,
                      onSaved: (v) => presc.regNumber = v ?? '',
                    ),
                    const SizedBox(height: 16),

                    _sectionTitle('Rp / S (Эмийн мөрүүд)'),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: presc.rxLines.length,
                      itemBuilder: (context, index) {
                        final rx = presc.rxLines[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(color: Colors.grey),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Rp #${index + 1}',
                                        style: const TextStyle(fontWeight: FontWeight.bold)),
                                    IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                                      onPressed: () => removeRxLine(index),
                                    ),
                                  ],
                                ),
                                Autocomplete<String>(
                                  optionsBuilder: (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text == '') return const Iterable<String>.empty();
                                    return _pillSuggestions.where((String option) {
                                      return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                    });
                                  },
                                  fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                                    return TextFormField(
                                      controller: controller,
                                      focusNode: focusNode,
                                      decoration: const InputDecoration(
                                          labelText: 'Эмийн нэр (дон)',
                                          hintText: 'ж.нь: Paracetamol 500mg'),
                                      validator: (v) => v!.isEmpty ? 'Эмийн нэр оруулна уу' : null,
                                      onSaved: (v) => rx.name = v ?? '',
                                    );
                                  },
                                  onSelected: (String selection) {
                                    rx.name = selection;
                                  },
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        decoration:
                                            const InputDecoration(labelText: 'Тун (ж.нь: 1 шахмал)'),
                                        validator: (v) => v!.isEmpty ? 'Тун оруулна уу' : null,
                                        onSaved: (v) => rx.dose = v ?? '',
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: TextFormField(
                                        decoration:
                                            const InputDecoration(labelText: 'Хэлбэр (ж.нь: шахмал)'),
                                        validator: (v) => v!.isEmpty ? 'Хэлбэр оруулна уу' : null,
                                        onSaved: (v) => rx.form = v ?? '',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Autocomplete<String>(
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text == '') return const Iterable<String>.empty();
                                          return _usageSuggestions.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: controller,
                                            focusNode: focusNode,
                                            decoration: const InputDecoration(labelText: 'Хэрэглэх арга'),
                                            validator: (v) =>
                                                v!.isEmpty ? 'Хэрэглэх арга оруулна уу' : null,
                                            onSaved: (v) => rx.usage = v ?? '',
                                          );
                                        },
                                        onSelected: (String selection) {
                                          rx.usage = selection;
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: TextFormField(
                                        decoration: const InputDecoration(labelText: 'Хугацаа (ж.нь: 7 хоног)'),
                                        validator: (v) => v!.isEmpty ? 'Хугацаа оруулна уу' : null,
                                        onSaved: (v) => rx.duration = v ?? '',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                TextFormField(
                                  decoration: const InputDecoration(labelText: 'Олгосон газар'),
                                  validator: (v) => v!.isEmpty ? 'Олгосон газар оруулна уу' : null,
                                  onSaved: (v) => rx.source = v ?? '',
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton.icon(
                        onPressed: addRxLine,
                        icon: const Icon(Icons.add),
                        label: const Text('Эмийн мөр нэмэх'),
                      ),
                    ),
                    const SizedBox(height: 16),

                    _sectionTitle('Жор бичсэн эмч'),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(labelText: 'Эмчийн нэр'),
                            initialValue: presc.doctorName,
                            validator: (v) => v!.isEmpty ? 'Эмчийн нэр оруулна уу' : null,
                            onSaved: (v) => presc.doctorName = v ?? '',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(labelText: 'Утас'),
                            initialValue: presc.doctorPhone,
                            keyboardType: TextInputType.phone,
                            validator: (v) => v!.isEmpty ? 'Утас оруулна уу' : null,
                            onSaved: (v) => presc.doctorPhone = v ?? '',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'Эмнэлгийн нэр'),
                      initialValue: presc.clinicName,
                      validator: (v) => v!.isEmpty ? 'Эмнэлгийн нэр оруулна уу' : null,
                      onSaved: (v) => presc.clinicName = v ?? '',
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: _onSubmit,
                      child: const Text('Жор урьдчилж харах'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PrescriptionPreviewScreen(prescription: presc),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Бүх шаардлагатай талбарыг бөглөнө үү')),
      );
    }
  }
}
