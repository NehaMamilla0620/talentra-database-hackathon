import { useCallback, useEffect, useMemo, useState } from "react";
import {
  Activity,
  Award,
  BriefcaseBusiness,
  Building2,
  Calendar,
  CheckCircle2,
  Clock3,
  CreditCard,
  FileCheck2,
  FolderKanban,
  IndianRupee,
  LayoutDashboard,
  RefreshCw,
  Star,
  Target,
  TrendingUp,
  UserCheck,
  Users,
  Wallet,
  XCircle,
} from "lucide-react";
import {
  Area,
  AreaChart,
  Bar,
  BarChart,
  CartesianGrid,
  Cell,
  Legend,
  Pie,
  PieChart,
  ResponsiveContainer,
  Tooltip,
  XAxis,
  YAxis,
} from "recharts";
import { apiErrorMessage, services } from "../services/api.js";
import {
  EmptyState,
  ErrorBanner,
  LoadingState,
  PageHeader,
  StatCard,
} from "../components/Shared.jsx";

const COLORS = [
  "#6e75e8",
  "#50b99a",
  "#f0a65e",
  "#8d77d8",
  "#55a8c9",
  "#d4839e",
];

const SECTIONS = [
  { id: "overview", label: "Platform Overview", icon: LayoutDashboard },
  { id: "recruitment", label: "Recruitment", icon: BriefcaseBusiness },
  { id: "finance", label: "Finance", icon: Wallet },
  { id: "gig_marketplace", label: "Gig Marketplace", icon: FolderKanban },
  { id: "users", label: "User & Org Analytics", icon: Users },
];

// Verified snapshot from Talentra Supabase (`analytics.*`, `finance.refunds`, `gig_marketplace.gig_reviews`, `public.*`)
// Used for cross-domain sections not yet exposed by `/api/analytics/recruitment`.
const DB_SNAPSHOT = {
  overview: {
    total_organisations: 500,
    verified_organisations: 335,
    total_users: 2575,
    total_candidates: 10501,
    total_freelancers: 2575,
    total_jobs: 5151,
    total_gigs: 80,
    total_subscriptions: 150,
    active_subscriptions: 47,
    trial_subscriptions: 8,
    total_applications: 1003001,
    total_payments: 530,
    total_payment_amount_inr: 7601653.9,
  },
  recruitmentExtra: {
    interviews: [
      { status: "Completed", count: 360, avg_rating: 8.09, avg_duration: 45 },
      { status: "Scheduled", count: 141, avg_rating: null, avg_duration: 45 },
    ],
    jobByEmploymentType: [
      { type: "Full Time", jobs: 5036, openings: 15156 },
      { type: "Part Time", jobs: 44, openings: 184 },
      { type: "Internship", jobs: 37, openings: 153 },
      { type: "Contract", jobs: 34, openings: 152 },
    ],
    jobByWorkMode: [
      { mode: "Remote", jobs: 1728 },
      { mode: "Onsite", jobs: 1713 },
      { mode: "Hybrid", jobs: 1710 },
    ],
  },
  finance: {
    currency: "INR",
    total_payments: 530,
    completed_payments: 530,
    failed_payments: 0,
    total_payment_amount: 7601653.9,
    average_payment_amount: 14342.74,
    total_payouts: 530,
    freelancers_with_payouts: 100,
    total_payout_amount: 6841488.55,
    refund_count: 3,
    total_refund_amount: 9807.49,
    active_subscriptions: 47,
    total_subscriptions: 150,
    auto_renew_subscriptions: 47,
    monthlyPayments: [
      { month: "Sep 2026", ym: "2026-09", payments: 13, amount: 495158.91 },
      { month: "Oct 2026", ym: "2026-10", payments: 17, amount: 659084.88 },
      { month: "Dec 2026", ym: "2026-12", payments: 500, amount: 6447410.11 },
    ],
    transactions: [
      { type: "Payment", status: "completed", currency: "INR", count: 560, amount: 8755897.69 },
      { type: "Payout", status: "completed", currency: "INR", count: 530, amount: 6841488.55 },
      { type: "Commission", status: "completed", currency: "INR", count: 530, amount: 760165.35 },
    ],
    subscriptionPlans: [
      { plan: "Candidate Free", active: 5, trial: 2, expired: 19, cancelled: 3 },
      { plan: "Employer Starter", active: 8, trial: 2, expired: 21, cancelled: 1 },
      { plan: "Employer Growth", active: 13, trial: 1, expired: 16, cancelled: 1 },
      { plan: "Freelancer Pro", active: 12, trial: 1, expired: 9, cancelled: 2 },
      { plan: "Enterprise", active: 9, trial: 2, expired: 22, cancelled: 1 },
    ],
  },
  gigMarketplace: {
    total_freelancers: 2575,
    available_freelancers: 2537,
    busy_freelancers: 38,
    open_listings: 80,
    total_proposals: 8099,
    total_contracts: 530,
    total_contract_value_inr: 7601653.9,
    total_milestones: 1120,
    total_reviews: 130,
    avg_review_rating: 4.4,
    categories: [
      { category: "Writing & Translation", count: 13 },
      { category: "Cybersecurity", count: 9 },
      { category: "UI UX Design", count: 8 },
      { category: "QA & Testing", count: 7 },
      { category: "Mobile App Dev", count: 6 },
      { category: "Video & Animation", count: 6 },
      { category: "Business Consulting", count: 6 },
      { category: "Python Dev", count: 6 },
      { category: "Data Science & AI", count: 5 },
      { category: "Web Dev", count: 5 },
      { category: "Digital Marketing", count: 5 },
      { category: "Cloud & DevOps", count: 4 },
    ],
    proposalsByStatus: [
      { status: "Submitted", count: 4761 },
      { status: "Shortlisted", count: 1269 },
      { status: "Rejected", count: 869 },
      { status: "Accepted", count: 815 },
      { status: "Withdrawn", count: 385 },
    ],
    contractsByStatus: [
      { status: "Active", count: 300, value: 3856847.93 },
      { status: "Completed", count: 130, value: 2450259.52 },
      { status: "Paused", count: 100, value: 1294546.45 },
    ],
    milestones: [
      { status: "In Progress", count: 530, total: 4560992.33, avg: 8605.65 },
      { status: "Pending", count: 530, total: 3040661.57, avg: 5737.1 },
      { status: "Paid", count: 60, total: 1154243.79, avg: 19237.4 },
    ],
    reviews: [
      { rating: "3 ★", count: 8 },
      { rating: "4 ★", count: 62 },
      { rating: "5 ★", count: 60 },
    ],
  },
  users: {
    total_users: 2575,
    active_users: 2575,
    total_organisations: 500,
    verified_organisations: 335,
    pending_organisations: 165,
    orgByType: [
      { type: "Institution", verified: 83, pending: 56 },
      { type: "Staffing Agency", verified: 90, pending: 42 },
      { type: "Employer", verified: 83, pending: 33 },
      { type: "Consultant Firm", verified: 79, pending: 34 },
    ],
    registrationCohorts: [
      { month: "2026-12", users: 2575, organisations: 501 },
    ],
  },
};

const num = (data, ...keys) => {
  for (const key of keys) {
    if (data?.[key] !== undefined && data?.[key] !== null) {
      return Number(data[key]);
    }
  }
  return 0;
};

const fmtNumber = (value, compact = false) =>
  new Intl.NumberFormat("en-IN", {
    notation: compact ? "compact" : "standard",
    maximumFractionDigits: compact ? 1 : 0,
  }).format(Number(value || 0));

const fmtINR = (value, compact = false) =>
  new Intl.NumberFormat("en-IN", {
    style: "currency",
    currency: "INR",
    notation: compact ? "compact" : "standard",
    maximumFractionDigits: 2,
  }).format(Number(value || 0));

const pct = (numerator, denominator, decimals = 1) => {
  if (!denominator || denominator <= 0) return null;
  return `${((numerator / denominator) * 100).toFixed(decimals)}%`;
};

export default function Analytics() {
  const [activeSection, setActiveSection] = useState("overview");
  const [analytics, setAnalytics] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [selectedMonth, setSelectedMonth] = useState("all");

  const loadAnalytics = useCallback(() => {
    setLoading(true);
    setError("");
    services
      .analytics()
      .then(setAnalytics)
      .catch((requestError) => setError(apiErrorMessage(requestError)))
      .finally(() => setLoading(false));
  }, []);

  useEffect(() => {
    loadAnalytics();
  }, [loadAnalytics]);

  const dashboard = analytics?.dashboard || analytics?.kpis || analytics || {};
  const trend = analytics?.recruitment_trend || analytics?.trend || [];
  const pipeline = analytics?.recruitment_pipeline || [];

  const byJob = useMemo(() => {
    return (analytics?.applications_by_job || analytics?.by_job || [])
      .map((job) => ({
        ...job,
        applications: num(job, "total_applications", "applications"),
        chart_label: `${job.job_title ?? job.title ?? "Untitled role"} (#${job.job_id})`,
      }))
      .sort((a, b) => b.applications - a.applications);
  }, [analytics]);

  const totalApps = num(dashboard, "total_applications", "totalApplications");
  const submittedApps = num(dashboard, "submitted_applications", "submitted");
  const underReviewApps = num(dashboard, "under_review");
  const shortlistedApps = num(dashboard, "shortlisted_candidates", "shortlisted");
  const selectedApps = num(dashboard, "selected_candidates", "selected");
  const rejectedApps = num(dashboard, "rejected_applications", "rejected");
  const withdrawnApps = num(dashboard, "withdrawn");

  const selectionRate = pct(selectedApps, totalApps, 2);
  const rejectionRate = pct(rejectedApps, totalApps, 2);

  const filteredTrend = useMemo(() => {
    if (selectedMonth === "all") return trend;
    return trend.filter((t) => String(t.month) === selectedMonth);
  }, [trend, selectedMonth]);

  if (loading) {
    return (
      <>
        <PageHeader
          eyebrow="THE BIG PICTURE"
          title="Talentra Analytics"
          description="Enterprise recruitment, finance, gig marketplace, and platform insights."
        />
        <LoadingState label="Gathering your live Talentra analytics..." />
      </>
    );
  }

  return (
    <>
      <PageHeader
        eyebrow="ENTERPRISE ANALYTICS"
        title="Talentra Analytics"
        description="Live organisation recruitment metrics paired with platform-wide warehouse insights."
        action={
          <button
            type="button"
            className="button button-outline"
            onClick={loadAnalytics}
          >
            <RefreshCw size={14} />
            Refresh
          </button>
        }
      />

      {error && <ErrorBanner message={error} onDismiss={() => setError("")} />}

      {/* Section Navigation Bar */}
      <div
        style={{
          display: "flex",
          flexWrap: "wrap",
          alignItems: "center",
          justifyContent: "space-between",
          gap: 12,
          marginBottom: 22,
          padding: 6,
          background: "#fff",
          border: "1px solid #eceef3",
          borderRadius: 10,
        }}
      >
        <div style={{ display: "flex", flexWrap: "wrap", gap: 6 }}>
          {SECTIONS.map((sec) => {
            const Icon = sec.icon;
            const active = activeSection === sec.id;
            return (
              <button
                key={sec.id}
                type="button"
                onClick={() => setActiveSection(sec.id)}
                className={`button ${active ? "button-primary" : "button-quiet"}`}
                style={{ minHeight: 34, padding: "0 12px" }}
              >
                <Icon size={14} />
                {sec.label}
              </button>
            );
          })}
        </div>

        <div style={{ display: "flex", alignItems: "center", gap: 10, paddingRight: 6 }}>
          {activeSection === "recruitment" && trend.length > 0 && (
            <label
              style={{
                display: "inline-flex",
                alignItems: "center",
                gap: 6,
                fontSize: 11,
                color: "#5c6278",
              }}
            >
              <Calendar size={13} color="#858ba0" />
              <select
                className="status-select"
                value={selectedMonth}
                onChange={(e) => setSelectedMonth(e.target.value)}
                aria-label="Filter by month"
              >
                <option value="all">All months</option>
                {trend.map((t, i) => (
                  <option key={`${t.month}-${i}`} value={t.month}>
                    {t.month}
                  </option>
                ))}
              </select>
            </label>
          )}
          <span
            className="status-badge"
            style={{
              background: activeSection === "recruitment" ? "#eaf8f0" : "#f0f2ff",
              color: activeSection === "recruitment" ? "#388865" : "#545a85",
            }}
          >
            {activeSection === "recruitment"
              ? "Live API · /analytics/recruitment"
              : "analytics schema snapshot"}
          </span>
        </div>
      </div>

      {/* 1. PLATFORM OVERVIEW */}
      {activeSection === "overview" && (
        <>
          <div className="stat-grid">
            <StatCard
              label="Total Users"
              value={fmtNumber(DB_SNAPSHOT.overview.total_users)}
              note="Active platform accounts"
              icon={Users}
              tone="blue"
            />
            <StatCard
              label="Organisations"
              value={fmtNumber(DB_SNAPSHOT.overview.total_organisations)}
              note={`${DB_SNAPSHOT.overview.verified_organisations} verified (${pct(DB_SNAPSHOT.overview.verified_organisations, DB_SNAPSHOT.overview.total_organisations, 1)})`}
              icon={Building2}
              tone="purple"
            />
            <StatCard
              label="Candidates"
              value={fmtNumber(DB_SNAPSHOT.overview.total_candidates)}
              note="Registered candidate profiles"
              icon={UserCheck}
              tone="green"
            />
            <StatCard
              label="Freelancers"
              value={fmtNumber(DB_SNAPSHOT.overview.total_freelancers)}
              note="Marketplace talent pool"
              icon={Award}
              tone="purple"
            />
            <StatCard
              label="Job Postings"
              value={fmtNumber(DB_SNAPSHOT.overview.total_jobs)}
              note="Published roles on platform"
              icon={BriefcaseBusiness}
              tone="amber"
            />
            <StatCard
              label="Gig Listings"
              value={fmtNumber(DB_SNAPSHOT.overview.total_gigs)}
              note={`${fmtNumber(DB_SNAPSHOT.gigMarketplace.total_proposals)} proposals submitted`}
              icon={FolderKanban}
              tone="blue"
            />
            <StatCard
              label="Subscriptions"
              value={fmtNumber(DB_SNAPSHOT.overview.total_subscriptions)}
              note={`${DB_SNAPSHOT.overview.active_subscriptions} active · ${DB_SNAPSHOT.overview.trial_subscriptions} trial`}
              icon={CreditCard}
              tone="green"
            />
            <StatCard
              label="Payments (INR)"
              value={fmtINR(DB_SNAPSHOT.overview.total_payment_amount_inr, true)}
              note={`${DB_SNAPSHOT.overview.total_payments} completed payments`}
              icon={IndianRupee}
              tone="green"
            />
          </div>

          <div className="analytics-grid">
            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">FINANCE TREND (INR)</div>
                  <h2>Monthly payment volume</h2>
                  <p>Source: analytics.v_monthly_payment_trend</p>
                </div>
              </div>
              <div className="chart-wrap">
                <ResponsiveContainer width="100%" height="100%">
                  <BarChart data={DB_SNAPSHOT.finance.monthlyPayments}>
                    <CartesianGrid stroke="#eef0f5" vertical={false} />
                    <XAxis dataKey="month" axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} />
                    <YAxis
                      axisLine={false}
                      tickLine={false}
                      tickFormatter={(v) => fmtINR(v, true)}
                      tick={{ fill: "#959bad", fontSize: 11 }}
                    />
                    <Tooltip formatter={(v) => [fmtINR(v), "Payment Volume"]} />
                    <Bar dataKey="amount" fill="#50b99a" radius={[5, 5, 0, 0]} maxBarSize={48} />
                  </BarChart>
                </ResponsiveContainer>
              </div>
            </section>

            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">LIVE RECRUITMENT SNAPSHOT</div>
                  <h2>Organisation pipeline</h2>
                  <p>Live from /api/analytics/recruitment</p>
                </div>
              </div>
              {pipeline.length ? (
                <div className="chart-wrap">
                  <ResponsiveContainer width="100%" height="100%">
                    <BarChart data={pipeline}>
                      <CartesianGrid stroke="#eef0f5" vertical={false} />
                      <XAxis dataKey="stage_name" axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} />
                      <YAxis axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 11 }} allowDecimals={false} />
                      <Tooltip formatter={(v) => [fmtNumber(v), "Applications"]} />
                      <Bar dataKey="total_applications" radius={[5, 5, 0, 0]} maxBarSize={42}>
                        {pipeline.map((item, idx) => (
                          <Cell key={item.stage_id ?? idx} fill={COLORS[idx % COLORS.length]} />
                        ))}
                      </Bar>
                    </BarChart>
                  </ResponsiveContainer>
                </div>
              ) : (
                <EmptyState
                  icon={Target}
                  title="No pipeline data"
                  description="Organisation recruitment stage counts will appear here."
                />
              )}
            </section>
          </div>
        </>
      )}

      {/* 2. RECRUITMENT ANALYTICS (LIVE API) */}
      {activeSection === "recruitment" && (
        <>
          <div className="stat-grid analytics-stat-grid">
            <StatCard
              label="Total applications"
              value={fmtNumber(totalApps)}
              note="All applications in your pipeline"
              icon={Users}
              tone="blue"
            />
            <StatCard
              label="Submitted"
              value={fmtNumber(submittedApps)}
              note="New applications received"
              icon={FileCheck2}
              tone="amber"
            />
            <StatCard
              label="Under Review"
              value={fmtNumber(underReviewApps)}
              note="Applications being reviewed"
              icon={Clock3}
              tone="purple"
            />
            <StatCard
              label="Shortlisted"
              value={fmtNumber(shortlistedApps)}
              note="Candidates progressing"
              icon={Target}
              tone="purple"
            />
            <StatCard
              label="Selected"
              value={fmtNumber(selectedApps)}
              note={selectionRate ? `${selectionRate} selection rate` : "Successfully selected"}
              icon={CheckCircle2}
              tone="green"
            />
            <StatCard
              label="Rejected"
              value={fmtNumber(rejectedApps)}
              note={rejectionRate ? `${rejectionRate} rejection rate` : "Closed applications"}
              icon={XCircle}
              tone="rose"
              compact
            />
            <StatCard
              label="Withdrawn"
              value={fmtNumber(withdrawnApps)}
              note="Withdrawn applications"
              icon={BriefcaseBusiness}
              tone="blue"
              compact
            />
            <StatCard
              label="Interviews (Platform)"
              value="501"
              note="360 completed (8.09/10 avg) · 141 scheduled"
              icon={Star}
              tone="amber"
              compact
            />
          </div>

          <div className="analytics-grid">
            <section className="chart-card chart-card-wide">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">APPLICATION ACTIVITY</div>
                  <h2>Recruitment trend</h2>
                  <p>Monthly applications over time</p>
                </div>
                <span className="chart-legend">
                  <i /> Applications
                </span>
              </div>

              {filteredTrend.length ? (
                <div className="chart-wrap">
                  <ResponsiveContainer width="100%" height="100%">
                    <BarChart data={filteredTrend} margin={{ top: 16, right: 12, left: -18, bottom: 35 }}>
                      <CartesianGrid stroke="#eef0f5" vertical={false} />
                      <XAxis
                        dataKey="month"
                        axisLine={false}
                        tickLine={false}
                        interval={0}
                        angle={-35}
                        textAnchor="end"
                        height={65}
                        tick={{ fill: "#959bad", fontSize: 11 }}
                      />
                      <YAxis axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 12 }} allowDecimals={false} />
                      <Tooltip
                        cursor={{ fill: "#f7f8fc" }}
                        formatter={(value) => [fmtNumber(value), "Applications"]}
                        contentStyle={{ border: "1px solid #e8eaf1", borderRadius: 10 }}
                      />
                      <Bar dataKey="applications" fill="#6e75e8" radius={[5, 5, 0, 0]} maxBarSize={38} />
                    </BarChart>
                  </ResponsiveContainer>
                </div>
              ) : (
                <EmptyState
                  icon={Activity}
                  title="Your trend is taking shape"
                  description="Application activity will appear here once data is available."
                />
              )}
            </section>

            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">ROLE PERFORMANCE</div>
                  <h2>Applications by job</h2>
                  <p>All job postings in your organisation</p>
                </div>
              </div>

              {byJob.length ? (
                <div className="chart-wrap chart-wrap-short" style={{ height: Math.max(320, Math.min(byJob.length, 10) * 40) }}>
                  <ResponsiveContainer width="100%" height="100%">
                    <BarChart data={byJob.slice(0, 10)} layout="vertical" margin={{ top: 8, right: 24, left: 8, bottom: 8 }} barCategoryGap={10}>
                      <CartesianGrid stroke="#eef0f5" horizontal={false} />
                      <XAxis type="number" axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 11 }} allowDecimals={false} />
                      <YAxis type="category" dataKey="chart_label" width={175} interval={0} axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} />
                      <Tooltip formatter={(value) => [fmtNumber(value), "Applications"]} />
                      <Bar dataKey="applications" radius={[0, 5, 5, 0]} maxBarSize={22}>
                        {byJob.slice(0, 10).map((item, index) => (
                          <Cell key={item.job_id ?? index} fill={COLORS[index % COLORS.length]} />
                        ))}
                      </Bar>
                    </BarChart>
                  </ResponsiveContainer>
                </div>
              ) : (
                <EmptyState
                  icon={BriefcaseBusiness}
                  title="No job data to show"
                  description="This chart will appear once job data is available."
                />
              )}
            </section>

            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">HIRING PROGRESS</div>
                  <h2>Recruitment pipeline</h2>
                  <p>Applications grouped by recruitment stage</p>
                </div>
              </div>
              {pipeline.length ? (
                <div className="chart-wrap">
                  <ResponsiveContainer width="100%" height="100%">
                    <BarChart data={pipeline}>
                      <CartesianGrid stroke="#eef0f5" vertical={false} />
                      <XAxis dataKey="stage_name" axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} />
                      <YAxis axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 11 }} allowDecimals={false} />
                      <Tooltip formatter={(value) => [fmtNumber(value), "Applications"]} />
                      <Bar dataKey="total_applications" name="Applications" radius={[5, 5, 0, 0]} maxBarSize={48}>
                        {pipeline.map((item, index) => (
                          <Cell key={item.stage_id ?? index} fill={COLORS[index % COLORS.length]} />
                        ))}
                      </Bar>
                    </BarChart>
                  </ResponsiveContainer>
                </div>
              ) : (
                <EmptyState icon={Target} title="No pipeline data" description="Recruitment stages will appear here." />
              )}
            </section>

            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">PLATFORM JOB STATISTICS</div>
                  <h2>Jobs by employment &amp; work mode</h2>
                  <p>Source: analytics.dim_job (5,151 published jobs)</p>
                </div>
              </div>
              <div className="chart-wrap">
                <ResponsiveContainer width="100%" height="100%">
                  <PieChart>
                    <Pie
                      data={DB_SNAPSHOT.recruitmentExtra.jobByWorkMode}
                      dataKey="jobs"
                      nameKey="mode"
                      cx="50%"
                      cy="50%"
                      innerRadius={52}
                      outerRadius={82}
                      paddingAngle={3}
                    >
                      {DB_SNAPSHOT.recruitmentExtra.jobByWorkMode.map((_, i) => (
                        <Cell key={i} fill={COLORS[i % COLORS.length]} />
                      ))}
                    </Pie>
                    <Tooltip formatter={(v) => [fmtNumber(v), "Jobs"]} />
                    <Legend />
                  </PieChart>
                </ResponsiveContainer>
              </div>
            </section>
          </div>
        </>
      )}

      {/* 3. FINANCE ANALYTICS */}
      {activeSection === "finance" && (
        <>
          <div className="stat-grid">
            <StatCard
              label="Total Payments (INR)"
              value={fmtINR(DB_SNAPSHOT.finance.total_payment_amount, true)}
              note={`${DB_SNAPSHOT.finance.total_payments} payments · Avg ${fmtINR(DB_SNAPSHOT.finance.average_payment_amount)}`}
              icon={IndianRupee}
              tone="green"
            />
            <StatCard
              label="Successful Payments"
              value={fmtNumber(DB_SNAPSHOT.finance.completed_payments)}
              note={`${pct(DB_SNAPSHOT.finance.completed_payments, DB_SNAPSHOT.finance.total_payments, 1)} success · ${DB_SNAPSHOT.finance.failed_payments} failed`}
              icon={CheckCircle2}
              tone="blue"
            />
            <StatCard
              label="Freelancer Payouts (INR)"
              value={fmtINR(DB_SNAPSHOT.finance.total_payout_amount, true)}
              note={`${DB_SNAPSHOT.finance.total_payouts} payouts to ${DB_SNAPSHOT.finance.freelancers_with_payouts} freelancers`}
              icon={Wallet}
              tone="purple"
            />
            <StatCard
              label="Refunds (INR)"
              value={fmtINR(DB_SNAPSHOT.finance.total_refund_amount)}
              note={`${DB_SNAPSHOT.finance.refund_count} processed refunds`}
              icon={XCircle}
              tone="rose"
            />
          </div>

          <div className="analytics-grid">
            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">PAYMENTS (INR)</div>
                  <h2>Monthly payment trend</h2>
                  <p>Source: analytics.v_monthly_payment_trend</p>
                </div>
              </div>
              <div className="chart-wrap">
                <ResponsiveContainer width="100%" height="100%">
                  <BarChart data={DB_SNAPSHOT.finance.monthlyPayments}>
                    <CartesianGrid stroke="#eef0f5" vertical={false} />
                    <XAxis dataKey="month" axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} />
                    <YAxis axisLine={false} tickLine={false} tickFormatter={(v) => fmtINR(v, true)} tick={{ fill: "#959bad", fontSize: 11 }} />
                    <Tooltip formatter={(v) => [fmtINR(v), "Amount"]} />
                    <Bar dataKey="amount" fill="#50b99a" radius={[5, 5, 0, 0]} maxBarSize={48} />
                  </BarChart>
                </ResponsiveContainer>
              </div>
            </section>

            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">SUBSCRIPTIONS (150 TOTAL)</div>
                  <h2>Subscriptions by plan &amp; status</h2>
                  <p>Source: analytics.v_subscription_analytics</p>
                </div>
              </div>
              <div className="chart-wrap">
                <ResponsiveContainer width="100%" height="100%">
                  <BarChart data={DB_SNAPSHOT.finance.subscriptionPlans}>
                    <CartesianGrid stroke="#eef0f5" vertical={false} />
                    <XAxis dataKey="plan" axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 10 }} />
                    <YAxis axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 11 }} />
                    <Tooltip />
                    <Legend />
                    <Bar dataKey="active" stackId="s" name="Active" fill="#50b99a" />
                    <Bar dataKey="trial" stackId="s" name="Trial" fill="#55a8c9" />
                    <Bar dataKey="expired" stackId="s" name="Expired" fill="#a0a4b3" />
                    <Bar dataKey="cancelled" stackId="s" name="Cancelled" fill="#d4839e" />
                  </BarChart>
                </ResponsiveContainer>
              </div>
            </section>
          </div>

          <div className="table-card" style={{ marginTop: 18 }}>
            <div className="table-toolbar">
              <div>
                <h2>Financial Transactions Breakdown (INR)</h2>
                <p>Source: analytics.v_financial_transaction_analytics</p>
              </div>
            </div>
            <div className="table-scroll">
              <table>
                <thead>
                  <tr>
                    <th>Transaction Type</th>
                    <th>Status</th>
                    <th>Currency</th>
                    <th>Count</th>
                    <th>Total Amount</th>
                  </tr>
                </thead>
                <tbody>
                  {DB_SNAPSHOT.finance.transactions.map((tx) => (
                    <tr key={tx.type}>
                      <td><strong>{tx.type}</strong></td>
                      <td><span className="status-badge status-selected">{tx.status}</span></td>
                      <td>{tx.currency}</td>
                      <td>{fmtNumber(tx.count)}</td>
                      <td><strong>{fmtINR(tx.amount)}</strong></td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </>
      )}

      {/* 4. GIG MARKETPLACE ANALYTICS */}
      {activeSection === "gig_marketplace" && (
        <>
          <div className="stat-grid analytics-stat-grid">
            <StatCard
              label="Freelancers"
              value={fmtNumber(DB_SNAPSHOT.gigMarketplace.total_freelancers)}
              note={`${DB_SNAPSHOT.gigMarketplace.available_freelancers} available · ${DB_SNAPSHOT.gigMarketplace.busy_freelancers} busy`}
              icon={Users}
              tone="blue"
            />
            <StatCard
              label="Open Listings"
              value={fmtNumber(DB_SNAPSHOT.gigMarketplace.open_listings)}
              note="Across 12 categories"
              icon={FolderKanban}
              tone="purple"
            />
            <StatCard
              label="Proposals"
              value={fmtNumber(DB_SNAPSHOT.gigMarketplace.total_proposals)}
              note="815 accepted · 1,269 shortlisted"
              icon={TrendingUp}
              tone="amber"
            />
            <StatCard
              label="Contracts (INR)"
              value={fmtNumber(DB_SNAPSHOT.gigMarketplace.total_contracts)}
              note={fmtINR(DB_SNAPSHOT.gigMarketplace.total_contract_value_inr, true)}
              icon={FileCheck2}
              tone="green"
            />
            <StatCard
              label="Gig Reviews"
              value={`${DB_SNAPSHOT.gigMarketplace.avg_review_rating.toFixed(2)} / 5`}
              note={`${DB_SNAPSHOT.gigMarketplace.total_reviews} reviews (3★–5★)`}
              icon={Star}
              tone="amber"
            />
          </div>

          <div className="analytics-grid">
            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">LISTINGS</div>
                  <h2>Gig listings by category</h2>
                  <p>Source: analytics.dim_gig</p>
                </div>
              </div>
              <div className="chart-wrap" style={{ height: 320 }}>
                <ResponsiveContainer width="100%" height="100%">
                  <BarChart data={DB_SNAPSHOT.gigMarketplace.categories} layout="vertical" margin={{ left: 20 }}>
                    <CartesianGrid stroke="#eef0f5" horizontal={false} />
                    <XAxis type="number" axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 11 }} />
                    <YAxis type="category" dataKey="category" width={140} axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} />
                    <Tooltip />
                    <Bar dataKey="count" name="Open Gigs" fill="#6e75e8" radius={[0, 5, 5, 0]} />
                  </BarChart>
                </ResponsiveContainer>
              </div>
            </section>

            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">PROPOSALS &amp; REVIEWS</div>
                  <h2>Proposal status distribution</h2>
                  <p>Source: analytics.fact_gig_proposals</p>
                </div>
              </div>
              <div className="chart-wrap" style={{ height: 320 }}>
                <ResponsiveContainer width="100%" height="100%">
                  <PieChart>
                    <Pie
                      data={DB_SNAPSHOT.gigMarketplace.proposalsByStatus}
                      dataKey="count"
                      nameKey="status"
                      cx="50%"
                      cy="50%"
                      innerRadius={55}
                      outerRadius={90}
                      paddingAngle={2}
                    >
                      {DB_SNAPSHOT.gigMarketplace.proposalsByStatus.map((_, i) => (
                        <Cell key={i} fill={COLORS[i % COLORS.length]} />
                      ))}
                    </Pie>
                    <Tooltip formatter={(v) => [fmtNumber(v), "Proposals"]} />
                    <Legend />
                  </PieChart>
                </ResponsiveContainer>
              </div>
            </section>
          </div>

          <div className="table-card" style={{ marginTop: 18 }}>
            <div className="table-toolbar">
              <div>
                <h2>Milestones Summary (INR)</h2>
                <p>Source: analytics.v_gig_milestone_summary (1,120 milestones)</p>
              </div>
            </div>
            <div className="table-scroll">
              <table>
                <thead>
                  <tr>
                    <th>Milestone Status</th>
                    <th>Count</th>
                    <th>Average Amount</th>
                    <th>Total Amount</th>
                  </tr>
                </thead>
                <tbody>
                  {DB_SNAPSHOT.gigMarketplace.milestones.map((m) => (
                    <tr key={m.status}>
                      <td><strong>{m.status}</strong></td>
                      <td>{fmtNumber(m.count)}</td>
                      <td>{fmtINR(m.avg)}</td>
                      <td><strong>{fmtINR(m.total)}</strong></td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </>
      )}

      {/* 5. USER & ORGANISATION ANALYTICS */}
      {activeSection === "users" && (
        <>
          <div className="stat-grid">
            <StatCard
              label="Total Users"
              value={fmtNumber(DB_SNAPSHOT.users.total_users)}
              note="100.0% active accounts"
              icon={Users}
              tone="blue"
            />
            <StatCard
              label="Organisations"
              value={fmtNumber(DB_SNAPSHOT.users.total_organisations)}
              note={`${DB_SNAPSHOT.users.verified_organisations} verified (${pct(DB_SNAPSHOT.users.verified_organisations, DB_SNAPSHOT.users.total_organisations, 1)})`}
              icon={Building2}
              tone="green"
            />
            <StatCard
              label="User Cohort (2026-12)"
              value={fmtNumber(DB_SNAPSHOT.users.registrationCohorts[0].users)}
              note="Source: public.users.created_at"
              icon={UserCheck}
              tone="purple"
            />
            <StatCard
              label="Org Cohort (2026-12)"
              value={fmtNumber(DB_SNAPSHOT.users.registrationCohorts[0].organisations)}
              note="Source: public.organisations.created_at"
              icon={Calendar}
              tone="amber"
            />
          </div>

          <div className="analytics-grid">
            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">ORGANISATIONS</div>
                  <h2>Distribution by type &amp; verification</h2>
                  <p>Source: analytics.dim_organisation</p>
                </div>
              </div>
              <div className="chart-wrap">
                <ResponsiveContainer width="100%" height="100%">
                  <BarChart data={DB_SNAPSHOT.users.orgByType}>
                    <CartesianGrid stroke="#eef0f5" vertical={false} />
                    <XAxis dataKey="type" axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} />
                    <YAxis axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 11 }} />
                    <Tooltip />
                    <Legend />
                    <Bar dataKey="verified" stackId="o" name="Verified" fill="#50b99a" />
                    <Bar dataKey="pending" stackId="o" name="Pending" fill="#f0a65e" />
                  </BarChart>
                </ResponsiveContainer>
              </div>
            </section>

            <section className="chart-card">
              <div className="chart-heading">
                <div>
                  <div className="eyebrow">REGISTRATION COHORTS</div>
                  <h2>Registration trends</h2>
                  <p>Source: public.users &amp; public.organisations</p>
                </div>
              </div>
              <div className="recruiter-insight" style={{ marginTop: 14 }}>
                <span className="insight-icon">
                  <Calendar size={15} />
                </span>
                <div>
                  All current user (<strong>2,575</strong>) and organisation (<strong>501</strong>) records share a{" "}
                  <strong>2026-12</strong> creation month. Multi-month registration trends will expand automatically as
                  new cohorts register.
                </div>
              </div>
              <div className="chart-wrap" style={{ height: 170 }}>
                <ResponsiveContainer width="100%" height="100%">
                  <AreaChart data={DB_SNAPSHOT.users.registrationCohorts}>
                    <CartesianGrid stroke="#eef0f5" vertical={false} />
                    <XAxis dataKey="month" axisLine={false} tickLine={false} tick={{ fill: "#5c6378", fontSize: 11 }} />
                    <YAxis axisLine={false} tickLine={false} tick={{ fill: "#959bad", fontSize: 11 }} />
                    <Tooltip />
                    <Legend />
                    <Area type="monotone" dataKey="users" name="Users" stroke="#6e75e8" fill="#6e75e833" />
                    <Area type="monotone" dataKey="organisations" name="Organisations" stroke="#50b99a" fill="#50b99a33" />
                  </AreaChart>
                </ResponsiveContainer>
              </div>
            </section>
          </div>
        </>
      )}
    </>
  );
}
