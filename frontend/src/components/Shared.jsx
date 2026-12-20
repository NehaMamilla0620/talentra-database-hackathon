import { ArrowDownRight, ArrowUpRight, BriefcaseBusiness, CalendarDays, MapPin, X } from "lucide-react";

export function PageHeader({ eyebrow, title, description, action }) {
  return (
    <div className="page-heading">
      <div><div className="eyebrow">{eyebrow}</div><h1>{title}</h1>{description && <p>{description}</p>}</div>
      {action && <div className="page-heading-action">{action}</div>}
    </div>
  );
}

export function StatCard({ label, value, note, icon: Icon, tone = "blue", trend, compact = false }) {
  return (
    <article className={`stat-card ${compact ? "stat-card-compact" : ""}`}>
      <div className={`stat-icon stat-icon-${tone}`}><Icon size={19} strokeWidth={1.9} /></div>
      <div className="stat-label">{label}</div>
      <div className="stat-value">{value}</div>
      {(note || trend) && <div className="stat-note">{trend && <span className={trend.startsWith("-") ? "trend-down" : "trend-up"}>{trend.startsWith("-") ? <ArrowDownRight size={14} /> : <ArrowUpRight size={14} />}{trend.replace("-", "")}</span>}{note}</div>}
    </article>
  );
}

export function StatusBadge({ status }) {
  const labels = { submitted: "Submitted", under_review: "Under review", shortlisted: "Shortlisted", selected: "Selected", rejected: "Rejected", withdrawn: "Withdrawn" };
  return <span className={`status-badge status-${status}`}>{status === "selected" && <span className="status-dot" />}{labels[status] || status || "Unknown"}</span>;
}

export function LoadingState({ label = "Loading your workspace..." }) {
  return <div className="loading-state"><span className="spinner" /><span>{label}</span></div>;
}

export function ErrorBanner({ message, onDismiss }) {
  if (!message) return null;
  return <div className="alert alert-error" role="alert"><span>{message}</span>{onDismiss && <button className="icon-button" aria-label="Dismiss error" onClick={onDismiss}><X size={16} /></button>}</div>;
}

export function EmptyState({ icon: Icon = BriefcaseBusiness, title, description, action }) {
  return <div className="empty-state"><div className="empty-icon"><Icon size={23} /></div><h3>{title}</h3><p>{description}</p>{action}</div>;
}

export function JobMeta({ job }) {
  return <div className="job-meta"><span><MapPin size={14} />{job.location || "Location flexible"}</span><span><BriefcaseBusiness size={14} />{job.employmentType || "Full-time"}</span>{job.postedAt && <span><CalendarDays size={14} />Posted {new Date(job.postedAt).toLocaleDateString("en-US", { month: "short", day: "numeric" })}</span>}</div>;
}
