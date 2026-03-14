package com.example.controller.dto;

public class NoteRequest {

    private Long candidatId;
    private Long matiereId;
    private Long correcteurId;
    private Double note;          

    public Long getCandidatId() { return candidatId; }
    public void setCandidatId(Long candidatId) { this.candidatId = candidatId; }

    public Long getMatiereId() { return matiereId; }
    public void setMatiereId(Long matiereId) { this.matiereId = matiereId; }

    public Long getCorrecteurId() { return correcteurId; }
    public void setCorrecteurId(Long correcteurId) { this.correcteurId = correcteurId; }

    public Double getNote() { return note; }
    public void setNote(Double note) { this.note = note; }

}