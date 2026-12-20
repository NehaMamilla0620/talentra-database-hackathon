import { useEffect, useState } from "react";
import { ArrowUpRight, Check, X } from "lucide-react";
import { apiErrorMessage, services } from "../services/api.js";
import { ErrorBanner, JobMeta } from "./Shared.jsx";

export default function JobDetailsModal({ job, onClose, onApply, applied, busy }) {
  const [detail, setDetail] = useState(job);
  const [detailError, setDetailError] = useState("");
  const [detailLoading, setDetailLoading] = useState(false);

  useEffect(() => {
    let active = true;
    setDetail(job);
    setDetailError("");
    if (!job) return () => { active = false; };
    setDetailLoading(true);
    services.job(job.id)
      .then((jobDetails) => {
        if (active && jobDetails) setDetail((current) => ({ ...current, ...jobDetails }));
      })
      .catch((error) => {
        if (active) setDetailError(apiErrorMessage(error));
      })
      .finally(() => {
        if (active) setDetailLoading(false);
      });
    return () => { active = false; };
  }, [job?.id]);

  useEffect(() => {
    function onKeyDown(event) {
      if (event.key === "Escape") onClose();
    }
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [onClose]);

  if (!job) return null;
  const displayJob = detail || job;
  return (
    <div className="modal-backdrop" role="presentation" onMouseDown={(event) => event.target === event.currentTarget && onClose()}>
      <section className="job-modal" role="dialog" aria-modal="true" aria-labelledby="job-modal-title">
        <button className="modal-close icon-button" aria-label="Close job details" onClick={onClose}><X size={19} /></button>
        <div className="company-avatar">{displayJob.company?.slice(0, 1) || displayJob.title?.slice(0, 1)}</div>
        <div className="eyebrow">{displayJob.company || displayJob.department || "Open position"}</div>
        <h2 id="job-modal-title">{displayJob.title}</h2>
        <JobMeta job={displayJob} />
        {detailLoading && <div className="detail-loading">Loading complete job details...</div>}
        {detailError && <ErrorBanner message={`Could not load complete job details: ${detailError}`} />}
        <div className="modal-salary">{displayJob.salary || "Compensation based on experience"} <span>•</span> {displayJob.workMode || "Flexible"} <span>•</span> {displayJob.department || "Great team"}</div>
        <div className="modal-section"><h3>About the role</h3><p>{displayJob.description}</p></div>
        {displayJob.tags?.length > 0 && <div className="tag-row">{displayJob.tags.map((tag) => <span className="skill-tag" key={tag}>{tag}</span>)}</div>}
        <div className="modal-actions"><button className={`button ${applied ? "button-success" : "button-primary"}`} onClick={onApply} disabled={applied || busy}>{applied ? <><Check size={16} /> Application sent</> : busy ? "Applying..." : <>Apply for this role <ArrowUpRight size={16} /></>}</button><button className="button button-quiet" onClick={onClose}>Maybe later</button></div>
      </section>
    </div>
  );
}
