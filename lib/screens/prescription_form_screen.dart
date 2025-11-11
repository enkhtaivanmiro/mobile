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

  // --- ENHANCED SUGGESTIONS ---
  final List<String> _pillSuggestions = [
    'Paracetamol 500mg',
    'Paracetamol 1000mg',
    'Amoxicillin 250mg',
    'Amoxicillin 500mg',
    'Ibuprofen 200mg',
    'Ibuprofen 400mg',
    'Metformin 500mg',
    'Metformin 850mg',
    'Aspirin 100mg',
    'Aspirin 300mg',
    'Omeprazole 20mg',
    'Omeprazole 40mg',
    'Cefalexin 250mg',
    'Cefalexin 500mg',
    'Loratadine 10mg',
    'Azithromycin 500mg',
    'Ciprofloxacin 500mg',
    'Doxycycline 100mg',
    'Prednisone 5mg',
    'Vitamin D3 1000IU',
    'Vitamin C 500mg',
    'Zinc 25mg',
  ];

  final List<String> _diagnosisSuggestions = [
    'Амьсгалын замын халдвар',
    'Толгой өвдөлт',
    'Ходоодны үрэвсэл',
    'Даралт ихсэлт',
    'Томуу, томуу төст өвчин',
    'Ханиад, хоолойн өвдөлт',
    'Шээсний замын халдвар',
    'Чихрийн шижин',
    'Мигрень',
    'Үе мөчний үрэвсэл',
  ];

  final List<String> _doseSuggestions = [
    '1 шахмал',
    '2 шахмал',
    '1/2 шахмал',
    '1 багц',
    '5ml',
    '10ml',
    '1 капсул',
    '2 капсул',
  ];

  final List<String> _formSuggestions = [
    'шахмал',
    'капсул',
    'сироп',
    'багц',
    'тариа',
    'мазь',
    'дусал',
    'спрей',
  ];

  final List<String> _usageSuggestions = [
    'Өдөрт 3 удаа хоолны дараа',
    'Өдөрт 2 удаа хоолны өмнө',
    'Өдөрт 2 удаа хоолны дараа',
    'Өдөрт 1 удаа өглөө',
    'Өдөрт 1 удаа орой',
    'Орой унтахын өмнө',
    '6 цаг тутамд',
    '8 цаг тутамд',
    '12 цаг тутамд',
    'Өвдөх үед',
    'Хэрэглэх зааврын дагуу',
  ];

  final List<String> _durationSuggestions = [
    '3 хоног',
    '5 хоног',
    '7 хоног',
    '10 хоног',
    '14 хоног',
    '1 сар',
    'Эмч зааж дуустал',
  ];

  final List<String> _sourceSuggestions = [
    'Эмнэлгийн эмийн сан',
    'Гадны эмийн сан',
    'Үндсэн эмийн санд худалдаатай',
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
                                      child: Autocomplete<String>(
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text == '') return const Iterable<String>.empty();
                                          return _doseSuggestions.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: controller,
                                            focusNode: focusNode,
                                            decoration: const InputDecoration(
                                                labelText: 'Тун',
                                                hintText: 'ж.нь: 1 шахмал'),
                                            validator: (v) => v!.isEmpty ? 'Тун оруулна уу' : null,
                                            onSaved: (v) => rx.dose = v ?? '',
                                          );
                                        },
                                        onSelected: (String selection) {
                                          rx.dose = selection;
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Autocomplete<String>(
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text == '') return const Iterable<String>.empty();
                                          return _formSuggestions.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: controller,
                                            focusNode: focusNode,
                                            decoration: const InputDecoration(
                                                labelText: 'Хэлбэр',
                                                hintText: 'ж.нь: шахмал'),
                                            validator: (v) => v!.isEmpty ? 'Хэлбэр оруулна уу' : null,
                                            onSaved: (v) => rx.form = v ?? '',
                                          );
                                        },
                                        onSelected: (String selection) {
                                          rx.form = selection;
                                        },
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
                                      child: Autocomplete<String>(
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text == '') return const Iterable<String>.empty();
                                          return _durationSuggestions.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: controller,
                                            focusNode: focusNode,
                                            decoration: const InputDecoration(
                                                labelText: 'Хугацаа',
                                                hintText: 'ж.нь: 7 хоног'),
                                            validator: (v) => v!.isEmpty ? 'Хугацаа оруулна уу' : null,
                                            onSaved: (v) => rx.duration = v ?? '',
                                          );
                                        },
                                        onSelected: (String selection) {
                                          rx.duration = selection;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Autocomplete<String>(
                                  optionsBuilder: (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text == '') return const Iterable<String>.empty();
                                    return _sourceSuggestions.where((String option) {
                                      return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                    });
                                  },
                                  fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                                    return TextFormField(
                                      controller: controller,
                                      focusNode: focusNode,
                                      decoration: const InputDecoration(labelText: 'Олгосон газар'),
                                      validator: (v) => v!.isEmpty ? 'Олгосон газар оруулна уу' : null,
                                      onSaved: (v) => rx.source = v ?? '',
                                    );
                                  },
                                  onSelected: (String selection) {
                                    rx.source = selection;
                                  },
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