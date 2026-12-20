import { useEffect, useState } from "react";
import { Activity, BriefcaseBusiness, CheckCircle2, Clock3, FileCheck2, Target, Users } from "lucide-react";
import { Bar, BarChart, CartesianGrid, Cell, ResponsiveContainer, Tooltip, XAxis, YAxis } from "recharts";
import { apiErrorMessage, services } from "../services/api.js";
import { EmptyState, ErrorBanner, LoadingState, PageHeader, StatCard } from "../components/Shared.jsx";

const COLORS = ["#6e75e8", "#50b99a", "#f0a65e", "#8d77d8", "#55a8c9", "#d4839e"];
const number = (data, ...keys) => {
  for (const key of keys) if (data?.[key] !== undefined && data?.[key] !== null) return data[key];
  return 0;
};

export default function Analytics() {
  const [analytics, setAnalytics] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  useEffect(() => {
    services.analytics().then(setAnalytics).catch((requestError) => setError(apiErrorMessage(requestError))).finally(() => setLoading(false));
  }, []);
  if (loading) return <><PageHeader eyebrow="THE BIG PICTURE" title="Recruitment analytics" description="See the patterns, celebrate the progress, and make your next move." /><LoadingState label="Gathering your recruitment insights..." /></>;
  const dashboard = analytics?.dashboard || analytics?.kpis || analytics;
  const trend = analytics?.recruitment_trend || analytics?.trend || [];
  const byJob = (analytics?.applications_by_job || analytics?.by_job || []).map((job) => ({
    ...job,
    applications: job.applications ?? job.total_applications ?? 0,
    job_title: job.job_title ?? job.title ?? "Untitled role",
  }));
  const total = number(dashboard, "total_applications", "totalApplications");
  return (
    <>
      <PageHeader eyebrow="THE BIG PICTURE" title="Recruitment analytics" description="See the patterns, celebrate the progress, and make your next move." />
      {error && <ErrorBanner message={error} onDismiss={() => setError("")} />}
      <div className="stat-grid analytics-stat-grid">
        <StatCard label="Total applications" value={total} note="All applications in your pipeline" icon={Users} tone="blue" />
        <StatCard label="Submitted" value={number(dashboard, "submitted_applications", "submitted")} note="New applications received" icon={FileCheck2} tone="amber" />
        <StatCard label="Shortlisted" value={number(dashboard, "shortlisted_candidates", "shortlisted")} note="Candidates progressing" icon={Target} tone="purple" />
        <StatCard label="Selected" value={number(dashboard, "selected_candidates", "selected")} note="Ready to join the team" icon={CheckCircle2} tone="green" />
        <StatCard label="Rejected" value={number(dashboard, "rejected_applications", "rejected")} note="Closed applications" icon={Clock3} tone="rose" compact />
      </div>
      <div className="analytics-grid">
        <section className="chart-card chart-card-wide"><div className="chart-heading"><div><div className="eyebrow">APPLICATION ACTIVITY</div><h2>Recruitment trend</h2><p>Applications through the pipeline over time</p></div><span className="chart-legend"><i /> Applications</span></div>{trend.length ? <div className="chart-wrap"><ResponsiveContainer width="100%" height="100%"><BarChart data={trend} margin={{ top: 16, right: 12, left: -18, bottom: 0 }}><CartesianGrid stroke="#eef0f5" vertical={false} /><XAxis dataKey="month" axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 12 }} dy={10} /><YAxis axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 12 }} allowDecimals={false} /><Tooltip cursor={{ fill: "#f7f8fc" }} contentStyle={{ border: "1px solid #e8eaf1", borderRadius: 10, boxShadow: "0 6px 20px #20284312" }} /><Bar dataKey="applications" fill="#6e75e8" radius={[5, 5, 0, 0]} maxBarSize={38} /></BarChart></ResponsiveContainer></div> : <EmptyState icon={Activity} title="Your trend is taking shape" description="Application activity will appear here once data is available." />}</section>
        <section className="chart-card"><div className="chart-heading"><div><div className="eyebrow">ROLE PERFORMANCE</div><h2>Applications by job</h2><p>See which roles are finding their people</p></div></div>{byJob.length ? <div className="chart-wrap chart-wrap-short"><ResponsiveContainer width="100%" height="100%"><BarChart data={byJob} layout="vertical" margin={{ top: 4, right: 16, left: 0, bottom: 4 }}><CartesianGrid stroke="#eef0f5" horizontal={false} /><XAxis type="number" axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 11 }} allowDecimals={false} /><YAxis type="category" dataKey="job_title" width={104} axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} /><Tooltip cursor={{ fill: "#f7f8fc" }} contentStyle={{ border: "1px solid #e8eaf1", borderRadius: 10 }} /><Bar dataKey="applications" radius={[0, 5, 5, 0]} maxBarSize={20}>{byJob.map((item, index) => <Cell key={item.job_title || index} fill={COLORS[index % COLORS.length]} />)}</Bar></BarChart></ResponsiveContainer></div> : <EmptyState icon={BriefcaseBusiness} title="No job data to show" description="This chart will appear once applications are linked to open roles." />}</section>
      </div>
    </>
  );
}
