
import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import {
  Building2,
  UserRound,
  ArrowLeft,
  CheckCircle2,
  AlertCircle,
} from "lucide-react";

import {
  getSession,
  signUpRecruiter,
  submitRecruiterRegistration,
  apiErrorMessage,
} from "../services/api";

const PENDING_REQUEST_KEY = "talentra.pendingRecruiterRequest";

const initialForm = {
  firstName: "",
  lastName: "",
  phone: "",
  email: "",
  password: "",
  organisationId: "",
  organisationName: "",
  orgType: "employer",
  websiteUrl: "",
};

function getSavedRequest() {
  try {
    const saved = sessionStorage.getItem(PENDING_REQUEST_KEY);
    return saved ? JSON.parse(saved) : null;
  } catch {
    return null;
  }
}

export default function RecruiterRegister() {
  const navigate = useNavigate();

  const [session, setSession] = useState(() => getSession());
  const [savedRequest] = useState(() => getSavedRequest());

  const [requestType, setRequestType] = useState(
    savedRequest?.requestType || "join_existing"
  );

  const [form, setForm] = useState({
    ...initialForm,
    ...(savedRequest || {}),
  });

  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [success, setSuccess] = useState("");
  const [confirmationPending, setConfirmationPending] = useState(false);

  const isLoggedIn = Boolean(session?.accessToken);

  function handleChange(event) {
    const { name, value } = event.target;

    setForm((previous) => ({
      ...previous,
      [name]: value,
    }));
  }

  function validateForm() {
    if (!isLoggedIn) {
      if (!form.firstName.trim()) {
        return "Enter your first name.";
      }

      if (!form.email.trim()) {
        return "Enter your email address.";
      }

      if (!form.password || form.password.length < 8) {
        return "Password must contain at least 8 characters.";
      }
    }

    if (requestType === "join_existing") {
      if (
        !form.organisationId ||
        !Number.isInteger(Number(form.organisationId)) ||
        Number(form.organisationId) <= 0
      ) {
        return "Enter a valid organisation ID.";
      }
    }

    if (requestType === "create_organisation") {
      if (form.organisationName.trim().length < 2) {
        return "Enter a valid organisation name.";
      }
    }

    return "";
  }

  async function handleSubmit(event) {
    event.preventDefault();
    console.log("RECRUITER FORM SUBMITTED");
    console.log("Form values:", form);
    console.log("Current session:", getSession());
    setError("");
    setSuccess("");

    const validationError = validateForm();

    if (validationError) {
      setError(validationError);
      return;
    }

    setLoading(true);

    try {
      let activeSession = getSession();

      // Create a recruiter account only when the user is not signed in.
      if (!activeSession?.accessToken) {
        const signupResult = await signUpRecruiter({
          email: form.email.trim(),
          password: form.password,
          firstName: form.firstName.trim(),
          lastName: form.lastName.trim(),
          phone: form.phone.trim(),
        });

        // Preserve the organisation request while the user confirms email.
        if (signupResult.confirmationRequired) {
          const pendingRequest = {
            requestType,
            organisationId: form.organisationId,
            organisationName: form.organisationName,
            orgType: form.orgType,
            websiteUrl: form.websiteUrl,
          };

          sessionStorage.setItem(
            PENDING_REQUEST_KEY,
            JSON.stringify(pendingRequest)
          );

          setConfirmationPending(true);
          setSuccess(
            "Your account has been created. Confirm your email, sign in, and return to this page to submit your recruiter request."
          );

          return;
        }

        activeSession = signupResult.session;
        setSession(activeSession);
      }

      // Submit the recruiter request to the FastAPI backend.
      const result = await submitRecruiterRegistration({
        requestType,
        organisationId: form.organisationId,
        organisationName: form.organisationName,
        orgType: form.orgType,
        websiteUrl: form.websiteUrl,
      });

      sessionStorage.removeItem(PENDING_REQUEST_KEY);

      setSuccess(
        result?.message ||
          "Your recruiter registration request has been submitted successfully. It is waiting for approval."
      );

      navigate("/login", {
        state: {
          message:
            "Your recruiter request has been submitted and is waiting for approval.",
        },
      });
    } catch (err) {
      setError(apiErrorMessage(err));
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="min-h-screen bg-slate-950 px-4 py-10 text-white">
      <div className="mx-auto max-w-2xl">
        <Link
          to="/login"
          className="mb-8 inline-flex items-center gap-2 text-sm text-slate-400 hover:text-white"
        >
          <ArrowLeft size={17} />
          Back to Login
        </Link>

        <div className="rounded-2xl border border-slate-800 bg-slate-900 p-6 shadow-xl sm:p-8">
          <div className="mb-7">
            <div className="mb-4 flex h-12 w-12 items-center justify-center rounded-xl bg-blue-500/10 text-blue-400">
              <Building2 size={25} />
            </div>

            <h1 className="text-2xl font-bold">
              Recruiter Registration
            </h1>

            <p className="mt-2 text-sm text-slate-400">
              Register as a recruiter by joining an existing organisation
              or requesting a new organisation.
            </p>
          </div>

          {isLoggedIn && (
            <div className="mb-6 rounded-lg border border-blue-500/30 bg-blue-500/10 p-3 text-sm text-blue-200">
              You are signed in. Your recruiter request will be submitted
              using your existing account.
            </div>
          )}

          {error && (
            <div className="mb-5 flex gap-2 rounded-lg border border-red-500/30 bg-red-500/10 p-3 text-sm text-red-300">
              <AlertCircle size={18} className="shrink-0" />
              {error}
            </div>
          )}

          {success && (
            <div className="mb-5 flex gap-2 rounded-lg border border-green-500/30 bg-green-500/10 p-3 text-sm text-green-300">
              <CheckCircle2 size={18} className="shrink-0" />
              {success}
            </div>
          )}

          {confirmationPending && (
            <Link
              to="/login"
              className="mb-6 inline-block text-sm font-semibold text-blue-400 hover:text-blue-300"
            >
              Go to Login
            </Link>
          )}

          <form onSubmit={handleSubmit} className="space-y-6">
            <button
                type="button"
                onClick={() => console.log("RECRUITER PAGE TEST BUTTON WORKS")}
                className="mb-4 rounded bg-red-600 px-4 py-2 text-white"
                >
                TEST RECRUITER PAGE
                </button>
            {!isLoggedIn && (
              <section>
                <h2 className="mb-4 flex items-center gap-2 font-semibold">
                  <UserRound size={18} />
                  Personal Information
                </h2>

                <div className="grid gap-4 sm:grid-cols-2">
                  <div>
                    <label className="mb-1 block text-sm text-slate-300">
                      First Name *
                    </label>
                    <input
                      name="firstName"
                      value={form.firstName}
                      onChange={handleChange}
                      required
                      className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                      placeholder="First name"
                    />
                  </div>

                  <div>
                    <label className="mb-1 block text-sm text-slate-300">
                      Last Name
                    </label>
                    <input
                      name="lastName"
                      value={form.lastName}
                      onChange={handleChange}
                      className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                      placeholder="Last name"
                    />
                  </div>

                  <div>
                    <label className="mb-1 block text-sm text-slate-300">
                      Email Address *
                    </label>
                    <input
                      type="email"
                      name="email"
                      value={form.email}
                      onChange={handleChange}
                      required
                      className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                      placeholder="you@example.com"
                    />
                  </div>

                  <div>
                    <label className="mb-1 block text-sm text-slate-300">
                      Phone Number
                    </label>
                    <input
                      type="tel"
                      name="phone"
                      value={form.phone}
                      onChange={handleChange}
                      className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                      placeholder="Phone number"
                    />
                  </div>

                  <div className="sm:col-span-2">
                    <label className="mb-1 block text-sm text-slate-300">
                      Password *
                    </label>
                    <input
                      type="password"
                      name="password"
                      value={form.password}
                      onChange={handleChange}
                      required
                      minLength={8}
                      autoComplete="new-password"
                      className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                      placeholder="Minimum 8 characters"
                    />
                  </div>
                </div>
              </section>
            )}

            <section>
              <h2 className="mb-4 font-semibold">
                Organisation Registration
              </h2>

              <div className="mb-5 grid gap-3 sm:grid-cols-2">
                <button
                  type="button"
                  onClick={() => setRequestType("join_existing")}
                  className={`rounded-xl border p-4 text-left transition ${
                    requestType === "join_existing"
                      ? "border-blue-500 bg-blue-500/10"
                      : "border-slate-700 bg-slate-950 hover:border-slate-500"
                  }`}
                >
                  <Building2 className="mb-2 text-blue-400" size={22} />
                  <span className="block font-semibold">
                    Join Existing
                  </span>
                  <span className="mt-1 block text-xs text-slate-400">
                    Request to join an organisation already registered.
                  </span>
                </button>

                <button
                  type="button"
                  onClick={() => setRequestType("create_organisation")}
                  className={`rounded-xl border p-4 text-left transition ${
                    requestType === "create_organisation"
                      ? "border-blue-500 bg-blue-500/10"
                      : "border-slate-700 bg-slate-950 hover:border-slate-500"
                  }`}
                >
                  <Building2 className="mb-2 text-blue-400" size={22} />
                  <span className="block font-semibold">
                    Request New
                  </span>
                  <span className="mt-1 block text-xs text-slate-400">
                    Request approval to register a new organisation.
                  </span>
                </button>
              </div>

              {requestType === "join_existing" ? (
                <div>
                  <label className="mb-1 block text-sm text-slate-300">
                    Organisation ID *
                  </label>
                  <input
                    type="number"
                    name="organisationId"
                    value={form.organisationId}
                    onChange={handleChange}
                    min="1"
                    required
                    className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                    placeholder="Enter organisation ID"
                  />
                  <p className="mt-2 text-xs text-slate-500">
                    Ask your organisation administrator for its organisation ID.
                  </p>
                </div>
              ) : (
                <div className="space-y-4">
                  <div>
                    <label className="mb-1 block text-sm text-slate-300">
                      Organisation Name *
                    </label>
                    <input
                      name="organisationName"
                      value={form.organisationName}
                      onChange={handleChange}
                      required
                      minLength={2}
                      className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                      placeholder="Enter organisation name"
                    />
                  </div>

                  <div>
                    <label className="mb-1 block text-sm text-slate-300">
                      Organisation Type *
                    </label>
                    <select
                      name="orgType"
                      value={form.orgType}
                      onChange={handleChange}
                      className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                    >
                      <option value="employer">Employer</option>
                      <option value="consultant_firm">Consultant Firm</option>
                      <option value="institution">Institution</option>
                      <option value="staffing_agency">Staffing Agency</option>
                    </select>
                  </div>

                  <div>
                    <label className="mb-1 block text-sm text-slate-300">
                      Website URL
                    </label>
                    <input
                      type="url"
                      name="websiteUrl"
                      value={form.websiteUrl}
                      onChange={handleChange}
                      className="w-full rounded-lg border border-slate-700 bg-slate-950 px-3 py-2.5 outline-none focus:border-blue-500"
                      placeholder="https://example.com"
                    />
                  </div>
                </div>
              )}
            </section>

            <div className="rounded-lg border border-amber-500/20 bg-amber-500/5 p-3 text-sm text-amber-200">
              Your recruiter access will remain pending until an authorised
              administrator approves your request.
            </div>

            <button
              type="submit"
              disabled={loading || confirmationPending}
              className="w-full rounded-lg bg-blue-600 px-4 py-3 font-semibold text-white transition hover:bg-blue-500 disabled:cursor-not-allowed disabled:opacity-60"
            >
              {loading
                ? "Submitting..."
                : requestType === "join_existing"
                  ? "Submit Join Request"
                  : "Submit Organisation Request"}
            </button>
          </form>
        </div>
      </div>
    </div>
  );
}
