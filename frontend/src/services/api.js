import axios from "axios";
import { mockApi } from "./mockApi.js";

export const isMockMode = import.meta.env.VITE_USE_MOCK_DATA === "true";
const SESSION_KEY = "talentra.session";
const SESSION_EXPIRED_EVENT = "talentra:session-expired";

export const api = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || "http://127.0.0.1:8000/api",
  headers: { "Content-Type": "application/json" },
  timeout: 30000,
});

export function getSession() {
  try {
    return JSON.parse(sessionStorage.getItem(SESSION_KEY) || "null");
  } catch {
    return null;
  }
}

function saveSession(session) {
  sessionStorage.setItem(SESSION_KEY, JSON.stringify(session));
}

export function clearSession() {
  sessionStorage.removeItem(SESSION_KEY);
}


api.interceptors.request.use((config) => {
  const session = getSession();

  console.log("API REQUEST:", config.url);
  console.log("SESSION FOUND:", !!session);
  console.log("TOKEN FOUND:", !!session?.accessToken);

  if (session?.accessToken) {
    config.headers = config.headers || {};
    config.headers.Authorization = `Bearer ${session.accessToken}`;
  }

  // Use the selected organisation, defaulting to demo organisation 501.
  const organisationId =
    session?.organisationId || session?.organisation_id || 501;

  config.headers = config.headers || {};
  config.headers["X-Organisation-Id"] = String(organisationId);

  console.log("ORGANISATION ID:", organisationId);

  return config;
});

api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      clearSession();
      window.dispatchEvent(new Event(SESSION_EXPIRED_EVENT));
    }
    return Promise.reject(error);
  },
);

function detailFromError(error) {
  const detail = error.response?.data?.detail;
  if (typeof detail === "string") return detail;
  if (Array.isArray(detail)) return detail.map((item) => item.msg).join(", ");
  return error.message || "The request could not be completed.";
}

export async function signIn({ email, password, demoRole }) {
  if (isMockMode) {
    const session = await mockApi.signIn({ email, password, demoRole });
    saveSession(session);
    return session;
  }
  const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
  const supabaseKey = import.meta.env.VITE_SUPABASE_ANON_KEY;
  if (!supabaseUrl || !supabaseKey) {
    throw new Error("API mode requires VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY.");
  }
  try {
    const { data } = await axios.post(
      `${supabaseUrl.replace(/\/$/, "")}/auth/v1/token?grant_type=password`,
      { email, password },
      { headers: { apikey: supabaseKey, "Content-Type": "application/json" }, timeout: 12000 },
    );
    if (!data?.access_token || !data?.user?.email) {
      throw new Error("Supabase Auth returned an incomplete session.");
    }
    const role = data.user?.app_metadata?.role === "recruiter" ? "recruiter" : "candidate";
    const session = {
      accessToken: data.access_token,
      expiresAt: Date.now() + (data.expires_in || 3600) * 1000,
      user: { email: data.user?.email || email, name: data.user?.user_metadata?.full_name || email.split("@")[0] },
      role,
      mock: false,
    };
    saveSession(session);
    return session;
  } catch (error) {
    throw new Error(
      error.response?.data?.error_description ||
        error.response?.data?.message ||
        error.response?.data?.msg ||
        error.response?.data?.error ||
        error.message ||
        "Sign-in failed. Check your credentials and try again.",
    );
  }
}

export async function signUp({ email, password, firstName, lastName, phone }) {
  const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
  const supabaseKey = import.meta.env.VITE_SUPABASE_ANON_KEY;
  if (!supabaseUrl || !supabaseKey) {
    throw new Error("Registration requires VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY.");
  }
  const { data } = await axios.post(
    `${supabaseUrl.replace(/\/$/, "")}/auth/v1/signup`,
    { email, password, data: { full_name: `${firstName} ${lastName || ""}`.trim() } },
    { headers: { apikey: supabaseKey, "Content-Type": "application/json" }, timeout: 12000 },
  );
  if (!data?.access_token) {
    throw new Error("Check your email to confirm the account, then sign in.");
  }
  try {
    await api.post(
      "/auth/register",
      { first_name: firstName, last_name: lastName || null, phone: phone || null },
      { headers: { Authorization: `Bearer ${data.access_token}` } },
    );
  } catch (error) {
    throw new Error(detailFromError(error));
  }
  const session = {
    accessToken: data.access_token,
    expiresAt: Date.now() + (data.expires_in || 3600) * 1000,
    user: { email: data.user?.email || email, name: `${firstName} ${lastName || ""}`.trim() },
    role: "candidate",
    mock: false,
  };
  saveSession(session);
  return session;
}
export async function signUpRecruiter({
  email,
  password,
  firstName,
  lastName,
  phone,
}) {
  const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
  const supabaseKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

  if (!supabaseUrl || !supabaseKey) {
    throw new Error(
      "Registration requires VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY."
    );
  }

  const fullName = `${firstName} ${lastName || ""}`.trim();

  const { data } = await axios.post(
    `${supabaseUrl.replace(/\/$/, "")}/auth/v1/signup`,
    {
      email: email.trim(),
      password,
      data: {
        full_name: fullName,
        phone: phone || null,
      },
    },
    {
      headers: {
        apikey: supabaseKey,
        "Content-Type": "application/json",
      },
      timeout: 12000,
    }
  );

  // Supabase may require email confirmation before issuing an access token.
  if (!data?.access_token) {
    return {
      confirmationRequired: true,
      email: data?.user?.email || email,
      message:
        "Check your email to confirm your account. Then sign in and submit your recruiter request.",
    };
  }

  const session = {
    accessToken: data.access_token,
    expiresAt: Date.now() + (data.expires_in || 3600) * 1000,
    user: {
      email: data.user?.email || email,
      name: fullName,
    },
    role: "pending_recruiter",
    mock: false,
  };

  saveSession(session);

  return {
    confirmationRequired: false,
    session,
  };
}


export async function submitRecruiterRegistration({
  requestType,
  organisationId,
  organisationName,
  orgType,
  websiteUrl,
}) {
  const session = getSession();

  if (!session?.accessToken) {
    throw new Error("Please sign in before submitting your recruiter request.");
  }

  let response;

  if (requestType === "join_existing") {
    if (!organisationId || Number(organisationId) <= 0) {
      throw new Error("Enter a valid organisation ID.");
    }

    response = await api.post(
      "/auth/recruiter/join-organisation",
      {
        organisation_id: Number(organisationId),
      },
      {
        headers: {
          Authorization: `Bearer ${session.accessToken}`,
        },
      }
    );
  } else if (requestType === "create_organisation") {
    if (!organisationName?.trim()) {
      throw new Error("Enter the organisation name.");
    }

    response = await api.post(
      "/auth/recruiter/create-organisation",
      {
        organisation_name: organisationName.trim(),
        org_type: orgType,
        website_url: websiteUrl?.trim() || null,
      },
      {
        headers: {
          Authorization: `Bearer ${session.accessToken}`,
        },
      }
    );
  } else {
    throw new Error("Invalid recruiter registration request type.");
  }

  // This is a pending account state, not an active recruiter permission.
  const updatedSession = {
    ...session,
    role: "pending_recruiter",
  };

  saveSession(updatedSession);

  return response.data;
}
export async function signOut() {
  clearSession();
  try {
    await api.post("/auth/logout");
  } catch {
    // The backend is stateless; clearing the local session is sufficient.
  }
}

export function onSessionExpired(callback) {
  window.addEventListener(SESSION_EXPIRED_EVENT, callback);
  return () => window.removeEventListener(SESSION_EXPIRED_EVENT, callback);
}

export function apiErrorMessage(error) {
  return detailFromError(error);
}

export const services = {
  async health() {
    if (isMockMode) return { status: "demo", database: "mock_data" };
    const { data } = await api.get("/health");
    return data;
  },
  async jobs() {
    if (isMockMode) return mockApi.jobs();
    const { data } = await api.get("/jobs");
    return listFromResponse(data, "jobs").map(normalizeJob);
  },
  async job(id) {
    if (isMockMode) return mockApi.job(id);
    const { data } = await api.get(`/jobs/${id}`);
    return normalizeJob(data?.job ?? data);
  },
  async profile() {
    if (isMockMode) return mockApi.profile();
    const { data } = await api.get("/candidates/me");
    const profile = data?.profile ?? data;
    if (!profile || typeof profile !== "object" || Array.isArray(profile)) {
      throw new Error("Unexpected /api/candidates/me response: expected a profile object.");
    }
    return profile;
  },
  async updateProfile(profile) {
    if (isMockMode) return mockApi.updateProfile(profile);
    const { data } = await api.put("/candidates/me", profile);
    return data?.profile ?? data ?? profile;
  },
  async apply(jobId) {
    if (isMockMode) return mockApi.apply(jobId);
    const { data } = await api.post("/applications", { job_id: jobId });
    return normalizeApplication(data?.application ?? data, true);
  },
  async myApplications() {
    if (isMockMode) return mockApi.myApplications();
    const { data } = await api.get("/applications/me");
    return listFromResponse(data, "applications").map((application) => normalizeApplication(application, true));
  },
  async recruiterApplications() {
    if (isMockMode) return mockApi.recruiterApplications();
    const { data } = await api.get("/recruiter/applications");
    return listFromResponse(data, "applications").map((application) => normalizeApplication(application, true));
  },
  async updateApplicationStatus(id, applicationStatus) {
    if (isMockMode) return mockApi.updateApplicationStatus(id, applicationStatus);
    const { data } = await api.patch(`/recruiter/applications/${id}/status`, {
      application_status: applicationStatus,
    });
    return normalizeApplication(data?.application ?? data);
  },
  async analytics() {
    if (isMockMode) return mockApi.analytics();
    const { data } = await api.get("/analytics/recruitment");
    if (!data || typeof data !== "object" || Array.isArray(data)) {
      throw new Error("Unexpected /api/analytics/recruitment response: expected an object.");
    }
    for (const key of ["applications_by_job", "by_job", "recruitment_trend", "trend"]) {
      if (data[key] !== undefined && !Array.isArray(data[key])) {
        throw new Error(`Unexpected /api/analytics/recruitment response: ${key} must be an array.`);
      }
    }
    if (data.dashboard !== undefined && (!data.dashboard || typeof data.dashboard !== "object" || Array.isArray(data.dashboard))) {
      throw new Error("Unexpected /api/analytics/recruitment response: dashboard must be an object.");
    }
    const kpis = data.dashboard || data.kpis || data;
    if (!kpis || typeof kpis !== "object" || Array.isArray(kpis)) {
      throw new Error("Unexpected /api/analytics/recruitment response: KPI counts must be an object.");
    }
    const requiredKpis = [
      ["total_applications", "totalApplications"],
      ["submitted", "submitted_applications"],
      ["shortlisted", "shortlisted_candidates"],
      ["selected", "selected_candidates"],
      ["rejected", "rejected_applications"],
    ];
    if (requiredKpis.some((aliases) => !aliases.some((key) => key in kpis))) {
      throw new Error("Unexpected /api/analytics/recruitment response: one or more required KPI counts are missing.");
    }
    return data;
  },
};

function listFromResponse(data, resource) {
  const list = Array.isArray(data) ? data : data?.[resource];
  if (!Array.isArray(list)) {
    throw new Error(`Unexpected API response: expected a ${resource} array.`);
  }
  return list;
}

function normalizeJob(job) {
  if (!job || typeof job !== "object" || Array.isArray(job)) {
    throw new Error("Unexpected job response: expected a job object.");
  }
  const normalized = {
    ...job,
    id: job.id ?? job.job_id,
    title: job.title ?? job.job_title,
    description: job.description ?? job.job_description,
    employmentType: job.employmentType ?? job.employment_type,
    workMode: job.workMode ?? job.work_mode,
    postedAt: job.postedAt ?? job.posted_at,
    closingDate: job.closingDate ?? job.closing_date,
  };
  if (normalized.id == null || !normalized.title) {
    throw new Error("Unexpected job response: job_id and job_title are required.");
  }
  return normalized;
}

function normalizeApplication(application, requireId = false) {
  if (application == null || application === "") {
    if (requireId) throw new Error("Unexpected application response: expected an application object.");
    return null;
  }
  if (typeof application !== "object" || Array.isArray(application)) {
    throw new Error("Unexpected application response: expected an application object.");
  }
  const normalized = {
    ...application,
    id: application.id ?? application.application_id,
    jobId: application.jobId ?? application.job_id,
    status: application.status ?? application.application_status,
    appliedAt: application.appliedAt ?? application.applied_at,
    jobTitle: application.jobTitle ?? application.job_title,
    candidateName:
      application.candidateName ??
      [application.first_name, application.last_name].filter(Boolean).join(" "),
    candidateEmail: application.candidateEmail ?? application.email,
  };
  if (requireId && (normalized.id == null || normalized.jobId == null || !normalized.status)) {
    throw new Error("Unexpected application response: application_id, job_id, and application_status are required.");
  }
  return normalized;
}
