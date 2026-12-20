import { useEffect, useState } from "react";
import { ArrowUpRight, FileCheck2 } from "lucide-react";
import { Link } from "react-router-dom";
import { apiErrorMessage, services } from "../services/api.js";
import { EmptyState, ErrorBanner, LoadingState, PageHeader, StatusBadge } from "../components/Shared.jsx";

export default function Applications({ recruiter = false }) {
  const [applications, setApplications] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  useEffect(() => {
    (recruiter ? services.recruiterApplications() : services.myApplications())
      .then(setApplications)
      .catch((requestError) => setError(apiErrorMessage(requestError)))
      .finally(() => setLoading(false));
  }, [recruiter]);
  return (
    <>
      <PageHeader eyebrow={recruiter ? "YOUR TALENT PIPELINE" : "YOUR JOURNEY"} title={recruiter ? "Applications" : "My applications"} description={recruiter ? "Every great team starts with a thoughtful conversation." : "All your opportunities, together in one place."} />
      {error && <ErrorBanner message={error} onDismiss={() => setError("")} />}
      {loading ? <LoadingState label="Loading applications..." /> : applications.length === 0 ? <EmptyState icon={FileCheck2} title={recruiter ? "Your pipeline is ready for its first application" : "Your next opportunity is out there"} description={recruiter ? "Applications for your open roles will appear here." : "When you apply for a role, you can follow its progress right here."} action={!recruiter && <Link className="button button-primary" to="/candidate/jobs">Explore open roles <ArrowUpRight size={16} /></Link>} /> : <div className="table-card"><div className="table-toolbar"><div><h2>{recruiter ? "All applications" : "Application history"}</h2><p>{applications.length} {applications.length === 1 ? "application" : "applications"} in your {recruiter ? "pipeline" : "journey"}</p></div></div><div className="table-scroll"><table><thead><tr>{recruiter && <th>Candidate</th>}<th>Role</th><th>{recruiter ? "Applied" : "Date applied"}</th><th>Status</th>{recruiter && <th>Contact</th>}</tr></thead><tbody>{applications.map((application) => <tr key={application.id}>{recruiter && <td><div className="candidate-cell"><div className="avatar">{application.candidateName?.slice(0, 1) || "C"}</div><div><strong>{application.candidateName || "Candidate"}</strong><span>Applicant</span></div></div></td>}<td><strong>{application.jobTitle || application.job?.title || "Role"}</strong>{!recruiter && <span className="table-subtext">{application.job?.company || ""}</span>}</td><td>{application.appliedAt ? new Date(application.appliedAt).toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" }) : "—"}</td><td><StatusBadge status={application.status} /></td>{recruiter && <td>{application.candidateEmail || "—"}</td>}</tr>)}</tbody></table></div></div>}
    </>
  );
}
