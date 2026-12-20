import { useEffect, useMemo, useState } from "react";
import { ArrowRight, BriefcaseBusiness, Search, SlidersHorizontal, X } from "lucide-react";
import { apiErrorMessage, services } from "../services/api.js";
import { EmptyState, ErrorBanner, JobMeta, LoadingState, PageHeader } from "../components/Shared.jsx";
import JobDetailsModal from "../components/JobDetailsModal.jsx";

export default function Jobs() {
  const [jobs, setJobs] = useState([]);
  const [applications, setApplications] = useState([]);
  const [query, setQuery] = useState("");
  const [workMode, setWorkMode] = useState("all");
  const [selectedJob, setSelectedJob] = useState(null);
  const [loading, setLoading] = useState(true);
  const [applying, setApplying] = useState(false);
  const [error, setError] = useState("");
  useEffect(() => {
    Promise.all([services.jobs(), services.myApplications()])
      .then(([jobData, applicationData]) => { setJobs(jobData); setApplications(applicationData); })
      .catch((requestError) => setError(apiErrorMessage(requestError)))
      .finally(() => setLoading(false));
  }, []);
  const filtered = useMemo(() => jobs.filter((job) => {
    const text = `${job.title} ${job.department} ${job.location} ${job.company} ${(job.tags || []).join(" ")}`.toLowerCase();
    return text.includes(query.toLowerCase()) && (workMode === "all" || job.workMode === workMode);
  }), [jobs, query, workMode]);
  const appliedIds = new Set(applications.map((application) => String(application.jobId)));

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

  return (
    <>
      <PageHeader eyebrow="FIND YOUR FIT" title="Find your next role" description="A good role feels like a good next step. Let's find yours." />
      {error && <ErrorBanner message={error} onDismiss={() => setError("")} />}
      <div className="job-search-bar"><div className="search-field"><Search size={18} /><input value={query} onChange={(event) => setQuery(event.target.value)} placeholder="Search title, skill, company or location" aria-label="Search jobs" />{query && <button className="clear-search" onClick={() => setQuery("")} aria-label="Clear search"><X size={16} /></button>}</div><div className="filter-field"><SlidersHorizontal size={16} /><select value={workMode} onChange={(event) => setWorkMode(event.target.value)} aria-label="Filter by work mode"><option value="all">All work modes</option><option value="remote">Remote</option><option value="hybrid">Hybrid</option><option value="onsite">On-site</option></select></div></div>
      <div className="results-count">{loading ? "Finding opportunities..." : <><strong>{filtered.length}</strong> {filtered.length === 1 ? "opportunity" : "opportunities"} {query && <>matching “{query}”</>}</>}</div>
      {loading ? <LoadingState /> : filtered.length === 0 ? <EmptyState icon={BriefcaseBusiness} title={jobs.length ? "No roles match that search" : "No open roles just yet"} description={jobs.length ? "Try another keyword or clear your filters." : "Check back soon — new opportunities are on the way."} action={jobs.length > 0 && (query || workMode !== "all") ? <button className="button button-outline" onClick={() => { setQuery(""); setWorkMode("all"); }}>Clear filters</button> : null} /> : <div className="jobs-list">{filtered.map((job) => <article className="job-list-card" key={job.id}><div className="company-avatar">{job.company?.slice(0, 1) || job.title?.slice(0, 1)}</div><div className="job-list-main"><div className="job-list-title-line"><h2>{job.title}</h2><span className="job-type">{job.employmentType || "Full-time"}</span></div><div className="job-card-company">{job.company || job.department}</div><JobMeta job={job} /><div className="tag-row">{(job.tags || []).slice(0, 3).map((tag) => <span className="skill-tag" key={tag}>{tag}</span>)}</div></div><div className="job-list-action"><span className="job-salary">{job.salary || "Competitive salary"}</span><button className="button button-outline" onClick={() => setSelectedJob(job)}>{appliedIds.has(String(job.id)) ? "View application" : "View role"} <ArrowRight size={15} /></button></div></article>)}</div>}
      <JobDetailsModal job={selectedJob} onClose={() => setSelectedJob(null)} onApply={applyForJob} applied={selectedJob ? appliedIds.has(String(selectedJob.id)) : false} busy={applying} />
    </>
  );
}
