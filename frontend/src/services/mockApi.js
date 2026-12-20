const STORAGE_KEY = "talentra.demo.data";

const initialJobs = [
  {
    id: 101,
    title: "Senior Product Designer",
    department: "Product & Design",
    location: "New York, NY",
    workMode: "hybrid",
    employmentType: "Full-time",
    description:
      "Shape thoughtful, accessible experiences for the people who use our platform every day. Partner with product and engineering from discovery to delivery.",
    postedAt: "2026-12-12",
    closingDate: "2027-01-15",
    salary: "$125k – $160k",
    company: "Northstar Labs",
    tags: ["Figma", "Design systems", "B2B SaaS"],
  },
  {
    id: 102,
    title: "Frontend Engineer",
    department: "Engineering",
    location: "Remote, US",
    workMode: "remote",
    employmentType: "Full-time",
    description:
      "Build fast, inclusive web experiences with a collaborative team. You'll bring product ideas to life with React and modern frontend tooling.",
    postedAt: "2026-12-10",
    closingDate: "2027-01-20",
    salary: "$135k – $175k",
    company: "Northstar Labs",
    tags: ["React", "TypeScript", "Accessibility"],
  },
  {
    id: 103,
    title: "People Operations Partner",
    department: "People",
    location: "Austin, TX",
    workMode: "hybrid",
    employmentType: "Full-time",
    description:
      "Help create a remarkable employee experience across the full people lifecycle. Bring care, curiosity, and operational excellence to a growing team.",
    postedAt: "2026-12-08",
    closingDate: "2027-01-10",
    salary: "$95k – $120k",
    company: "Goodwell Health",
    tags: ["People ops", "Employee experience", "HR"],
  },
  {
    id: 104,
    title: "Data Analyst",
    department: "Data & Insights",
    location: "Chicago, IL",
    workMode: "onsite",
    employmentType: "Full-time",
    description:
      "Turn complex datasets into clear insights that inform better decisions. Work closely with stakeholders to develop reliable metrics and reporting.",
    postedAt: "2026-12-05",
    closingDate: "2027-01-18",
    salary: "$90k – $115k",
    company: "Goodwell Health",
    tags: ["SQL", "Analytics", "Storytelling"],
  },
];

const initialApplications = [
  { id: 5001, jobId: 101, candidateName: "Alex Morgan", candidateEmail: "alex.morgan@example.com", status: "shortlisted", appliedAt: "2026-12-14" },
  { id: 5002, jobId: 102, candidateName: "Jamie Lee", candidateEmail: "jamie.lee@example.com", status: "under_review", appliedAt: "2026-12-13" },
  { id: 5003, jobId: 104, candidateName: "Taylor Reed", candidateEmail: "taylor.reed@example.com", status: "submitted", appliedAt: "2026-12-12" },
  { id: 5004, jobId: 103, candidateName: "Morgan Chen", candidateEmail: "morgan.chen@example.com", status: "selected", appliedAt: "2026-12-11" },
  { id: 5005, jobId: 102, candidateName: "Jordan Patel", candidateEmail: "jordan.patel@example.com", status: "rejected", appliedAt: "2026-12-09" },
  { id: 5006, jobId: 101, candidateName: "Casey Brooks", candidateEmail: "casey.brooks@example.com", status: "submitted", appliedAt: "2026-12-08" },
];

function readData() {
  try {
    const stored = JSON.parse(localStorage.getItem(STORAGE_KEY) || "null");
    return stored || {
      jobs: initialJobs,
      applications: initialApplications,
      profile: { first_name: "Alex", last_name: "Morgan", email: "alex.morgan@example.com", phone: "", professional_summary: "" },
    };
  } catch {
    return { jobs: initialJobs, applications: initialApplications, profile: { first_name: "Alex", last_name: "Morgan", email: "alex.morgan@example.com", phone: "", professional_summary: "" } };
  }
}

function writeData(data) {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(data));
}

function withJob(application, jobs) {
  const job = jobs.find((item) => item.id === application.jobId);
  return { ...application, jobTitle: job?.title || "Role no longer available", job };
}

export const mockApi = {
  async signIn({ email, demoRole }) {
    const data = readData();
    const name = email.split("@")[0].replace(/[._-]/g, " ").replace(/\b\w/g, (letter) => letter.toUpperCase());
    const [firstName, ...lastParts] = name.split(" ");
    const lastName = lastParts.join(" ") || "Candidate";
    data.profile = { ...data.profile, first_name: firstName, last_name: lastName, email };
    data.applications = data.applications.map((application) =>
      application.candidateEmail === "alex.morgan@example.com"
        ? { ...application, candidateEmail: email, candidateName: `${firstName} ${lastName}` }
        : application,
    );
    writeData(data);
    return {
      accessToken: "demo-session",
      expiresAt: Date.now() + 8 * 60 * 60 * 1000,
      user: { email, name: `${firstName} ${lastName}` },
      role: demoRole,
      mock: true,
    };
  },
  async jobs() {
    return readData().jobs;
  },
  async job(id) {
    return readData().jobs.find((item) => String(item.id) === String(id));
  },
  async profile() {
    return readData().profile;
  },
  async updateProfile(profile) {
    const data = readData();
    data.profile = { ...data.profile, ...profile };
    writeData(data);
    return data.profile;
  },
  async apply(jobId) {
    const data = readData();
    if (data.applications.some((application) => String(application.jobId) === String(jobId) && application.candidateEmail === data.profile.email)) {
      throw new Error("You've already applied for this role.");
    }
    const application = {
      id: Date.now(),
      jobId: Number(jobId),
      candidateName: `${data.profile.first_name} ${data.profile.last_name}`.trim(),
      candidateEmail: data.profile.email,
      status: "submitted",
      appliedAt: new Date().toISOString().slice(0, 10),
    };
    data.applications.unshift(application);
    writeData(data);
    return withJob(application, data.jobs);
  },
  async myApplications() {
    const data = readData();
    return data.applications.filter((application) => application.candidateEmail === data.profile.email).map((application) => withJob(application, data.jobs));
  },
  async recruiterApplications() {
    const data = readData();
    return data.applications.map((application) => withJob(application, data.jobs));
  },
  async updateApplicationStatus(id, status) {
    const data = readData();
    const application = data.applications.find((item) => String(item.id) === String(id));
    if (!application) throw new Error("Application not found.");
    application.status = status;
    writeData(data);
    return withJob(application, data.jobs);
  },
  async analytics() {
    const applications = (await this.recruiterApplications()).filter((item) => item.status !== "withdrawn");
    const count = (status) => applications.filter((item) => item.status === status).length;
    const months = ["Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    const trend = months.map((month, index) => {
      const monthApplications = applications.filter((item) => new Date(item.appliedAt).getMonth() === index + 6);
      return { month, applications: monthApplications.length + [3, 5, 4, 7, 6, 9][index], shortlisted: count("shortlisted") + [1, 1, 2, 2, 3, 4][index] };
    });
    const jobs = readData().jobs;
    return {
      total_applications: applications.length,
      submitted_applications: count("submitted"),
      under_review_applications: count("under_review"),
      shortlisted_candidates: count("shortlisted"),
      selected_candidates: count("selected"),
      rejected_applications: count("rejected"),
      recruitment_trend: trend,
      applications_by_job: jobs.map((job) => ({ job_title: job.title, applications: applications.filter((item) => item.jobId === job.id).length })),
    };
  },
};
