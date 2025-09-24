abstract class Doctor {
  String get name;
  String get specialty;
  void greet();
  void conductConsultation();
}

class Surgeon implements Doctor {
  @override
  final String name;
  @override
  final String specialty;
  final String hospitalAffiliation;

  Surgeon(this.name, this.specialty, this.hospitalAffiliation);

  @override
  void greet() {
    print('Hello, I am Dr. $name, a $specialty.');
  }

  @override
  void conductConsultation() {
    print('$name is discussing surgical options with a patient.');
  }

  void performSurgery() {
    print('$name is performing a $specialty procedure at $hospitalAffiliation.');
  }

  @override
  String toString() {
    return 'Surgeon (Name: $name, Specialty: $specialty, Hospital: $hospitalAffiliation)';
  }
}

class Neurosurgeon extends Surgeon {
  final String subSpecialty; // наприклад 'Спина', 'Головний мозок'

  Neurosurgeon(String name, String hospitalAffiliation, this.subSpecialty)
      : super(name, 'Neurosurgery', hospitalAffiliation);

  @override
  void greet() {
    print('Hello, I am Dr. $name, a Neurosurgeon specializing in $subSpecialty.');
  }

  @override
  void conductConsultation() {
    print('$name is conducting a consultation for a neurological condition.');
  }

  @override
  void performSurgery() {
    print('$name is performing a complex neurosurgery for a $subSpecialty condition.');
  }

  void performBrainSurgery() {
    print('$name is specifically performing brain surgery.');
  }

  @override
  String toString() {
    return 'Neurosurgeon (Name: $name, Specialty: $specialty, Sub-specialty: $subSpecialty, Hospital: $hospitalAffiliation)';
  }
}

void main() {
  List<Doctor> hospitalStaff = [
    Surgeon('Dr. Alice Smith', 'General Surgery', 'City General Hospital'),
    Neurosurgeon('Dr. Bob Johnson', 'Central Medical Center', 'Spinal Deformities'),
    Surgeon('Dr. Carol White', 'Cardiothoracic Surgery', 'University Heart Institute'),
    Neurosurgeon('Dr. David Lee', 'Elite Brain & Spine Institute', 'Brain Tumor Resection'),
    Surgeon('Dr. Eve Adams', 'Orthopedic Surgery', 'Joint Care Clinic'),
  ];

  print('--- All Doctors in the System ---');
  for (var doctor in hospitalStaff) {
    doctor.greet();
    doctor.conductConsultation();
    if (doctor is Surgeon) {
      doctor.performSurgery();
    }
    print('');
  }

  print('\n--- Only General Surgeons (Excluding Neurosurgeons) ---');
  for (var doctor in hospitalStaff) {
    if (doctor is Surgeon && doctor is! Neurosurgeon) {
      print(doctor.toString());
      doctor.performSurgery();
      print('');
    }
  }

  print('\n--- Only Neurosurgeons ---');
  for (var doctor in hospitalStaff) {
    if (doctor is Neurosurgeon) {
      print(doctor.toString());
      doctor.performSurgery(); 
      doctor.performBrainSurgery(); 
      print('');
    }
  }
}