module MyModule::RemotePatientEducation {
    use aptos_framework::signer;


    /// Struct representing a patient's education record
    struct PatientEducation has store, key {
        completed_sessions: u64,  // Number of sessions completed
        total_sessions: u64,      // Total sessions assigned
    }

    /// Function to register a patient with required education sessions
    public fun register_patient(patient: &signer, total_sessions: u64) {
        let record = PatientEducation {
            completed_sessions: 0,
            total_sessions,
        };
        move_to(patient, record);
    }

    /// Function to mark a session as completed by the patient
    public fun complete_session(patient: &signer) acquires PatientEducation {
        let record = borrow_global_mut<PatientEducation>(signer::address_of(patient));
        if (record.completed_sessions < record.total_sessions) {
            record.completed_sessions = record.completed_sessions + 1;
        };
    }
}
