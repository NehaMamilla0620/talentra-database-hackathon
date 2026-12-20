import { useEffect, useState } from "react";
import { ArrowRight, BriefcaseBusiness, CheckCircle2, Clock3, FileCheck2, Target, Users } from "lucide-react";
import { Link } from "react-router-dom";
import { apiErrorMessage, getSession, isMockMode, services } from "../services/api.js";
import { EmptyState, ErrorBanner, LoadingState, PageHeader, StatCard, StatusBadge } from "../components/Shared.jsx";

const allowedNext = {
  submitted: ["under_review"],
  under_review: ["shortlisted", "rejected"],
  shortlisted: ["selected", "rejected"],
  selected: [],
  rejected: [],
  withdrawn: [],
};

export default function RecruiterDashboard() {
  const [applications, setApplications] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [updating, setUpdating] = useState(null);
  const session = getSession();
  async function load() {
    setLoading(true);
    setError("");
    try {
      setApplications(await services.recruiterApplications());
    } catch (requestError) {
      setError(apiErrorMessage(requestError));
    } finally {
      setLoading(false);
    }
  }
  useEffect(() => { load(); }, []);
  const count = (status) => applications.filter((application) => application.status === status).length;

  async function changeStatus(applicationId, status) {
    const previous = applications;
    setError("");
    setUpdating(applicationId);
    setApplications((items) => items.map((item) => String(item.id) === String(applicationId) ? { ...item, status } : item));
    try {
      const updated = await services.updateApplicationStatus(applicationId, status);
      if (updated?.id) setApplications((items) => items.map((item) => String(item.id) === String(applicationId) ? { ...item, ...updated } : item));
    } catch (requestError) {
      setApplications(previous);
      setError(apiErrorMessage(requestError));
    } finally {
      setUpdating(null);
    }
  }

  const firstName = session?.user?.name?.split(" ")[0] || "there";
  return (
    <>
      <PageHeader eyebrow="PEOPLE & POSSIBILITIES" title={`Your people, ${firstName}`} description="A clearer view of your pipeline, and the people behind every application." action={<Link className="button button-primary" to="/recruiter/analytics"><FileCheck2 size={16} /> View analytics</Link>} />
      {error && <ErrorBanner message={error} onDismiss={() => setError("")} />}
      {isMockMode && <div className="recruiter-insight"><div className="insight-icon"><Target size={17} /></div><span><strong>A thoughtful pipeline makes all the difference.</strong> Take a moment to move candidates forward — they'll appreciate the clarity.</span></div>}
      <div className="stat-grid">
        <StatCard label="Total applications" value={applications.length} note="Across all open roles" icon={Users} tone="blue" />
        <StatCard label="Awaiting review" value={count("submitted") + count("under_review")} note="Ready for your attention" icon={Clock3} tone="amber" />
        <StatCard label="Shortlisted" value={count("shortlisted")} note="Moving forward" icon={Target} tone="purple" />
        <StatCard label="Selected" value={count("selected")} note="Future teammates" icon={CheckCircle2} tone="green" />
      </div>
      <section className="section-block">
        <div className="section-heading"><div><div className="eyebrow">MAKE THE NEXT CONNECTION</div><h2>Recent applications</h2><p>Review applications and help great people take their next step.</p></div><Link className="section-link" to="/recruiter/applications">All applications <ArrowRight size={15} /></Link></div>
        {loading ? <LoadingState label="Loading your pipeline..." /> : applications.length === 0 ? <EmptyState icon={BriefcaseBusiness} title="Your pipeline is ready for its first application" description="Applications for your open roles will appear here." /> : <div className="table-card"><div className="table-scroll"><table><thead><tr><th>Candidate</th><th>Role</th><th>Applied</th><th>Status</th><th>Update status</th></tr></thead><tbody>{applications.slice(0, 7).map((application) => { const nextStatuses = allowedNext[application.status] || []; return <tr key={application.id}><td><div className="candidate-cell"><div className="avatar">{application.candidateName?.slice(0, 1) || "C"}</div><div><strong>{application.candidateName || "Candidate"}</strong><span>Applicant</span></div></div></td><td><strong>{application.jobTitle || application.job?.title || "Role"}</strong></td><td>{application.appliedAt ? new Date(application.appliedAt).toLocaleDateString("en-US", { month: "short", day: "numeric" }) : "—"}</td><td><StatusBadge status={application.status} /></td><td><select className="status-select" value={application.status} disabled={updating === application.id || nextStatuses.length === 0} onChange={(event) => changeStatus(application.id, event.target.value)} aria-label={`Update status for ${application.candidateName || "candidate"}`}><option value={application.status}>{application.status.replace("_", " ")}</option>{nextStatuses.map((status) => <option key={status} value={status}>{status.replace("_", " ")}</option>)}</select></td></tr>; })}</tbody></table></div></div>}
      </section>
    </>
  );
}
