namespace my.HospitalAppointment;
using {cuid, managed} from '@sap/cds/common';

type MedicalCode: String(10);

entity Doctors: cuid{
    name: String;
    department: String;
    appointments: Association to many Appointments on appointments.doctor = $self;
}

entity Patients: cuid, managed{
    name: String;
    history: Composition of PatientHistory;
    appointments: Association to many Appointments on appointments.patient = $self; 
}

entity PatientHistory: cuid{
    allergies: String;
    bloodType: String(3);
}

entity Appointments: cuid, managed{
    appointmentCode: MedicalCode;
    status: String enum{
        SCHEDULED;
        COMPLETED;
        CANCELLED;
    }default 'SCHEDULED';
    doctor: Association to Doctors;
    patient: Association to Patients;

}