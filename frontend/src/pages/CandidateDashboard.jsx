import { useEffect, useMemo, useState } from "react";
import { ArrowRight, BriefcaseBusiness, Clock3, FileCheck2, Search, Sparkles, Target, UsersRound } from "lucide-react";
import { Link } from "react-router-dom";
import { apiErrorMessage, getSession, services } from "../services/api.js";
import { EmptyState, ErrorBanner, JobMeta, LoadingState, PageHeader, StatCard, StatusBadge } from "../components/Shared.jsx";
import JobDetailsModal from "../components/JobDetailsModal.jsx";

export default function CandidateDashboard() {
  const [jobs, setJobs] = useState([]);
  const [applications, setApplications] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [selectedJob, setSelectedJob] = useState(null);
  const [applying, setApplying] = useState(false);
  const session = getSession();
  const appliedIds = useMemo(() => new Set(applications.map((application) => String(application.jobId))), [applications]);

  async function loadData() {
    setLoading(true);
    setError("");
    try {
      const [jobData, applicationData] = await Promise.all([services.jobs(), services.myApplications()]);
      setJobs(jobData);
      setApplications(applicationData);
    } catch (requestError) {
      setError(apiErrorMessage(requestError));
    } finally {
      setLoading(false);
    }
  }

  useEffect(() => { loadData(); }, []);

  async function applyForJob() {
    if (!selectedJob) return;
    setApplying(true);
    setError("");
    try {
      const application = await services.apply(selectedJob.id);
      setApplications((current) => [application, ...current]);
      setSelectedJob(null);
    } catch (requestError) {
      setError(apiErrorMessage(requestError));
    } finally {
      setApplying(false);
    }
  }

  const name = session?.user?.name?.split(" ")[0] || "there";
  const newest = applications.slice(0, 3);

  return (
    <>
      <PageHeader eyebrow="YOUR CAREER, IN MOTION" title={`Good morning, ${name}`} description="A fresh start, a new possibility. Here's what's happening in your journey." action={<Link className="button button-primary" to="/candidate/jobs"><Search size={16} /> Explore jobs</Link>} />
      {error && <ErrorBanner message={error} onDismiss={() => setError("")} />}
      <section className="welcome-banner">
        <div className="welcome-spark"><Sparkles size={20} /></div><div className="welcome-copy"><span>YOUR NEXT CHAPTER STARTS HERE</span><h2>Small steps lead to big things.</h2><p>Stay curious. The right opportunity could be one search away.</p></div><div className="welcome-art" aria-hidden="true"><div className="welcome-orbit orbit-one" /><div className="welcome-orbit orbit-two" /><div className="welcome-star">✳</div><div className="welcome-dot dot-one" /><div className="welcome-dot dot-two" /></div>
      </section>
      <div className="stat-grid stat-grid-candidate">
        <StatCard label="Applications sent" value={applications.length} note="Your journey is taking shape" icon={FileCheck2} tone="blue" />
        <StatCard label="In review" value={applications.filter((application) => ["submitted", "under_review"].includes(application.status)).length} note="Making their way through" icon={Clock3} tone="amber" />
        <StatCard label="Shortlisted" value={applications.filter((application) => application.status === "shortlisted").length} note="A step closer to your next role" icon={Target} tone="green" />
      </div>
      <section className="section-block">
        <div className="section-heading"><div><div className="eyebrow">HANDPICKED FOR YOU</div><h2>Roles to explore</h2><p>Good things happen when the right people connect.</p></div><Link className="section-link" to="/candidate/jobs">View all jobs <ArrowRight size={15} /></Link></div>
        {loading ? <LoadingState /> : jobs.length === 0 ? <EmptyState title="No open roles just yet" description="Check back soon — new opportunities are on the way." /> : <div className="job-card-grid">{jobs.slice(0, 3).map((job) => <button className="job-card" key={job.id} onClick={() => setSelectedJob(job)}><div className="job-card-top"><div className="company-avatar">{job.company?.slice(0, 1) || job.title?.slice(0, 1)}</div><span className="job-type">{job.employmentType || "Full-time"}</span></div><h3>{job.title}</h3><div className="job-card-company">{job.company || job.department}</div><JobMeta job={job} /><div className="job-card-bottom"><span>{job.salary || "Competitive salary"}</span><span className="job-card-arrow"><ArrowRight size={16} /></span></div></button>)}</div>}
      </section>
      <section className="section-block applications-preview">
        <div className="section-heading"><div><div className="eyebrow">KEEP AN EYE ON THINGS</div><h2>Recent applications</h2><p>Every application is a new beginning.</p></div><Link className="section-link" to="/candidate/applications">All applications <ArrowRight size={15} /></Link></div>
        {loading ? <LoadingState label="Loading applications..." /> : newest.length === 0 ? <EmptyState icon={UsersRound} title="Your story starts with one application" description="Explore roles that feel like a good fit, then apply when you're ready." action={<Link className="button button-outline" to="/candidate/jobs">Find your next role</Link>} /> : <div className="application-preview-list">{newest.map((application) => <div className="application-preview-row" key={application.id}><div className="company-avatar company-avatar-small">{application.job?.company?.slice(0, 1) || "T"}</div><div className="application-preview-info"><strong>{application.jobTitle || application.job?.title}</strong><span>{application.job?.company || "Talentra opportunity"} · Applied {new Date(application.appliedAt).toLocaleDateString("en-US", { month: "short", day: "numeric" })}</span></div><StatusBadge status={application.status} /></div>)}</div>}
      </section>
      <JobDetailsModal job={selectedJob} onClose={() => setSelectedJob(null)} onApply={applyForJob} applied={selectedJob ? appliedIds.has(String(selectedJob.id)) : false} busy={applying} />
    </>
  );
}
