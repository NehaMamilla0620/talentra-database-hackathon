
import { useEffect, useState } from "react";
import {
  Activity,
  BriefcaseBusiness,
  CheckCircle2,
  Clock3,
  FileCheck2,
  Target,
  Users,
  XCircle,
} from "lucide-react";

import {
  Bar,
  BarChart,
  CartesianGrid,
  Cell,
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

const number = (data, ...keys) => {
  for (const key of keys) {
    if (data?.[key] !== undefined && data?.[key] !== null) {
      return Number(data[key]);
    }
  }
  return 0;
};

const formatNumber = (value) =>
  Number(value || 0).toLocaleString("en-IN");

export default function Analytics() {
  const [analytics, setAnalytics] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    services
      .analytics()
      .then(setAnalytics)
      .catch((requestError) =>
        setError(apiErrorMessage(requestError))
      )
      .finally(() => setLoading(false));
  }, []);

  if (loading) {
    return (
      <>
        <PageHeader
          eyebrow="THE BIG PICTURE"
          title="Recruitment analytics"
          description="See the patterns, celebrate the progress, and make your next move."
        />
        <LoadingState label="Gathering your recruitment insights..." />
      </>
    );
  }

  const dashboard =
    analytics?.dashboard || analytics?.kpis || analytics || {};

  const trend =
    analytics?.recruitment_trend || analytics?.trend || [];

  const pipeline =
    analytics?.recruitment_pipeline || [];

  const byJob = (
    analytics?.applications_by_job || analytics?.by_job || []
  )
    .map((job) => ({
      ...job,
      applications: number(
        job,
        "total_applications",
        "applications"
      ),
      chart_label: `${job.job_title ?? job.title ?? "Untitled role"} (ID: ${job.job_id})`,
    }))
    .sort((a, b) => b.applications - a.applications);

  const total = number(
    dashboard,
    "total_applications",
    "totalApplications"
  );

  return (
    <>
      <PageHeader
        eyebrow="THE BIG PICTURE"
        title="Recruitment analytics"
        description="See the patterns, celebrate the progress, and make your next move."
      />

      {error && (
        <ErrorBanner
          message={error}
          onDismiss={() => setError("")}
        />
      )}

      {/* KPI CARDS */}
      <div className="stat-grid analytics-stat-grid">
        <StatCard
          label="Total applications"
          value={formatNumber(total)}
          note="All applications in your pipeline"
          icon={Users}
          tone="blue"
        />

        <StatCard
          label="Submitted"
          value={formatNumber(number(dashboard, "submitted_applications", "submitted"))}
          note="New applications received"
          icon={FileCheck2}
          tone="amber"
        />

        <StatCard
          label="Under Review"
          value={formatNumber(number(dashboard, "under_review"))}
          note="Applications being reviewed"
          icon={Clock3}
          tone="purple"
        />

        <StatCard
          label="Shortlisted"
          value={formatNumber(number(dashboard, "shortlisted_candidates", "shortlisted"))}
          note="Candidates progressing"
          icon={Target}
          tone="purple"
        />

        <StatCard
          label="Selected"
          value={formatNumber(number(dashboard, "selected_candidates", "selected"))}
          note="Successfully selected"
          icon={CheckCircle2}
          tone="green"
        />

        <StatCard
          label="Rejected"
          value={formatNumber(number(dashboard, "rejected_applications", "rejected"))}
          note="Closed applications"
          icon={XCircle}
          tone="rose"
          compact
        />

        <StatCard
          label="Withdrawn"
          value={formatNumber(number(dashboard, "withdrawn"))}
          note="Withdrawn applications"
          icon={BriefcaseBusiness}
          tone="blue"
          compact
        />
      </div>

      <div className="analytics-grid">

        {/* MONTHLY RECRUITMENT TREND */}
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

          {trend.length ? (
            <div className="chart-wrap">
              <ResponsiveContainer width="100%" height="100%">
                <BarChart
                  data={trend}
                  margin={{
                    top: 16,
                    right: 12,
                    left: -18,
                    bottom: 35,
                  }}
                >
                  <CartesianGrid
                    stroke="#eef0f5"
                    vertical={false}
                  />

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

                  <YAxis
                    axisLine={false}
                    tickLine={false}
                    tick={{ fill: "#959bad", fontSize: 12 }}
                    allowDecimals={false}
                  />

                  <Tooltip
                    cursor={{ fill: "#f7f8fc" }}
                    formatter={(value) => [
                      formatNumber(value),
                      "Applications",
                    ]}
                    contentStyle={{
                      border: "1px solid #e8eaf1",
                      borderRadius: 10,
                      boxShadow: "0 6px 20px #20284312",
                    }}
                  />

                  <Bar
                    dataKey="applications"
                    fill="#6e75e8"
                    radius={[5, 5, 0, 0]}
                    maxBarSize={38}
                  />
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

        {/* APPLICATIONS BY JOB */}
        <section className="chart-card">
          <div className="chart-heading">
            <div>
              <div className="eyebrow">ROLE PERFORMANCE</div>
              <h2>Applications by job</h2>
              <p>All job postings, including roles with no applications</p>
            </div>
          </div>

          {byJob.length ? (
            <div
              className="chart-wrap chart-wrap-short"
              style={{
                height: Math.max(400, byJob.length * 42),
              }}
            >
              <ResponsiveContainer width="100%" height="100%">
                <BarChart
                  data={byJob}
                  layout="vertical"
                  margin={{
                    top: 8,
                    right: 24,
                    left: 8,
                    bottom: 8,
                  }}
                  barCategoryGap={10}
                >
                  <CartesianGrid
                    stroke="#eef0f5"
                    horizontal={false}
                  />

                  <XAxis
                    type="number"
                    axisLine={false}
                    tickLine={false}
                    tick={{ fill: "#959bad", fontSize: 11 }}
                    allowDecimals={false}
                  />

                  <YAxis
                    type="category"
                    dataKey="chart_label"
                    width={175}
                    interval={0}
                    axisLine={false}
                    tickLine={false}
                    tick={{ fill: "#5c6378", fontSize: 11 }}
                  />

                  <Tooltip
                    cursor={{ fill: "#f7f8fc" }}
                    formatter={(value) => [
                      formatNumber(value),
                      "Applications",
                    ]}
                    contentStyle={{
                      border: "1px solid #e8eaf1",
                      borderRadius: 10,
                    }}
                  />

                  <Bar
                    dataKey="applications"
                    radius={[0, 5, 5, 0]}
                    maxBarSize={22}
                    minPointSize={0}
                  >
                    {byJob.map((item, index) => (
                      <Cell
                        key={item.job_id ?? index}
                        fill={COLORS[index % COLORS.length]}
                      />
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

        {/* RECRUITMENT PIPELINE */}
        <section className="chart-card chart-card-wide">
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
                <BarChart
                  data={pipeline}
                  margin={{
                    top: 16,
                    right: 20,
                    left: 0,
                    bottom: 8,
                  }}
                >
                  <CartesianGrid
                    stroke="#eef0f5"
                    vertical={false}
                  />

                  <XAxis
                    dataKey="stage_name"
                    axisLine={false}
                    tickLine={false}
                    interval={0}
                    tick={{ fill: "#5c6378", fontSize: 11 }}
                  />

                  <YAxis
                    axisLine={false}
                    tickLine={false}
                    tick={{ fill: "#959bad", fontSize: 11 }}
                    allowDecimals={false}
                  />

                  <Tooltip
                    cursor={{ fill: "#f7f8fc" }}
                    formatter={(value) => [
                      formatNumber(value),
                      "Applications",
                    ]}
                    contentStyle={{
                      border: "1px solid #e8eaf1",
                      borderRadius: 10,
                    }}
                  />

                  <Bar
                    dataKey="total_applications"
                    name="Applications"
                    radius={[5, 5, 0, 0]}
                    maxBarSize={48}
                  >
                    {pipeline.map((item, index) => (
                      <Cell
                        key={item.stage_id ?? index}
                        fill={COLORS[index % COLORS.length]}
                      />
                    ))}
                  </Bar>
                </BarChart>
              </ResponsiveContainer>
            </div>
          ) : (
            <EmptyState
              icon={Target}
              title="No pipeline data to show"
              description="Recruitment stages will appear here once data is available."
            />
          )}
        </section>

      </div>
    </>
  );
}
