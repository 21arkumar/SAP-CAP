using {my.HospitalAppointment as my} from '../db/schema2';

service ClinicService{
    entity Doctors as projection on my.Doctors;

    entity PendingAppointments as select from my.Appointments where status = 'SCHEDULED';

    entity PatientOverview as select from my.Patients{
        ID,
        name,
        history.allergies as knownAllergies
    };
}