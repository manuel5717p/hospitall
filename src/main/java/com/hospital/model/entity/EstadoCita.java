package com.hospital.model.entity;

public enum EstadoCita {
    /** La cita fue agendada y esta vigente. Estado inicial. */
    CONFIRMADA,
    /** La consulta se realizo satisfactoriamente. */
    COMPLETADA,
    /** La cita fue cancelada antes de realizarse. */
    CANCELADA
}
