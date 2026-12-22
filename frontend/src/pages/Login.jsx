import { useState } from "react";
import { ArrowRight, BriefcaseBusiness, CheckCircle2, Command, Eye, EyeOff, LockKeyhole, Mail, Sparkles, UserRound } from "lucide-react";
import { Navigate, useLocation, useNavigate } from "react-router-dom";
import { clearSession, getSession, isMockMode, signIn, signUp } from "../services/api.js";
import { ErrorBanner } from "../components/Shared.jsx";

export default function Login() {
  const navigate = useNavigate();
  const location = useLocation();
  const existingSession = getSession();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [firstName, setFirstName] = useState("");
  const [lastName, setLastName] = useState("");
  const [phone, setPhone] = useState("");
  const [mode, setMode] = useState("signin");
  const [demoRole, setDemoRole] = useState("candidate");
  const [showPassword, setShowPassword] = useState(false);
  const [error, setError] = useState(location.state?.expired ? "Your session expired. Sign in again to continue." : "");
  const [busy, setBusy] = useState(false);
  if (existingSession) return <Navigate to={existingSession.role === "recruiter" ? "/recruiter" : "/candidate"} replace />;

  async function handleSubmit(event) {
    event.preventDefault();
    setError("");
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.trim())) {
      setError("Enter a valid email address.");
      return;
    }
    if (!password) {
      setError("Enter your password to continue.");
      return;
    }
    if (mode === "signup" && !firstName.trim()) {
      setError("Enter your first name.");
      return;
    }
    setBusy(true);
    try {
      const session = mode === "signup"
        ? await signUp({ email: email.trim(), password, firstName: firstName.trim(), lastName: lastName.trim(), phone: phone.trim() })
        : await signIn({ email: email.trim(), password, demoRole });
      if (mode === "signin" && session.role !== demoRole) {
        clearSession();
        throw new Error(
          `This account is not registered as a ${demoRole}. Select the correct account type.`
        );
      }
      navigate(session.role === "recruiter" ? "/recruiter" : "/candidate", { replace: true });
    } catch (signInError) {
      setError(signInError.message);
    } finally {
      setBusy(false);
    }
  }

  return (
    <main className="login-page">
      <section className="login-visual">
        <div className="login-visual-noise" />
        <div className="login-visual-content">
          <div className="brand-lockup login-brand"><div className="brand-mark"><Command size={19} strokeWidth={2.5} /></div><span>talentra<span className="brand-dot">.</span></span></div>
          <div className="login-hero">
            <div className="eyebrow login-eyebrow"><Sparkles size={14} /> GOOD PEOPLE. GREAT WORK.</div>
            <h1>Make work<br />feel more <em>human.</em></h1>
            <p>Meet the people and opportunities that help everyone do their best work.</p>
          </div>
          <div className="login-visual-foot"><div className="login-avatars"><span>AM</span><span>JL</span><span>TR</span><span>+</span></div><div><strong>Better together</strong><span>Building brighter teams, one connection at a time.</span></div></div>
          <div className="visual-decoration visual-decoration-one" /><div className="visual-decoration visual-decoration-two" />
        </div>
      </section>
      <section className="login-panel">
        <div className="login-panel-inner">
          <div className="mobile-login-brand brand-lockup"><div className="brand-mark"><Command size={19} strokeWidth={2.5} /></div><span>talentra<span className="brand-dot">.</span></span></div>
          <div className="login-heading"><div className="eyebrow">WELCOME TO TALENTRA</div><h2>Let's get you in.</h2><p>Sign in to pick up right where you left off.</p></div>
          {!isMockMode && <div className="role-options" style={{ marginBottom: 16 }}><button type="button" className={`role-option ${mode === "signin" ? "role-option-active" : ""}`} onClick={() => setMode("signin")}><LockKeyhole size={17} /><span>Sign in</span></button><button type="button" className={`role-option ${mode === "signup" ? "role-option-active" : ""}`} onClick={() => setMode("signup")}><Sparkles size={17} /><span>Create candidate account</span></button></div>}
          {isMockMode && <div className="login-demo-callout"><span className="demo-callout-icon"><CheckCircle2 size={17} /></span><span><strong>Presentation demo</strong><small>Use any valid email and password. No account is created.</small></span></div>}
          <form onSubmit={handleSubmit} noValidate>
            <ErrorBanner message={error} />
            {mode === "signup" && !isMockMode && (
              <>
                <label className="form-label" htmlFor="firstName">First name</label>
                <div className="input-wrap"><UserRound size={17} /><input id="firstName" autoComplete="given-name" value={firstName} onChange={(event) => setFirstName(event.target.value)} /></div>
                <label className="form-label" htmlFor="lastName">Last name</label>
                <div className="input-wrap"><UserRound size={17} /><input id="lastName" autoComplete="family-name" value={lastName} onChange={(event) => setLastName(event.target.value)} /></div>
                <label className="form-label" htmlFor="phone">Phone (optional)</label>
                <div className="input-wrap"><Mail size={17} /><input id="phone" type="tel" autoComplete="tel" value={phone} onChange={(event) => setPhone(event.target.value)} /></div>
              </>
            )}
            <label className="form-label" htmlFor="email">Email address</label>
            <div className="input-wrap"><Mail size={17} /><input id="email" type="email" autoComplete="email" placeholder="you@company.com" value={email} onChange={(event) => setEmail(event.target.value)} /></div>
            <div className="password-label"><label className="form-label" htmlFor="password">Password</label>{!isMockMode && <a className="text-link" href="mailto:support@talentra.app?subject=Reset%20password">Forgot password?</a>}</div>
            <div className="input-wrap"><LockKeyhole size={17} /><input id="password" type={showPassword ? "text" : "password"} autoComplete="current-password" placeholder="Enter your password" value={password} onChange={(event) => setPassword(event.target.value)} /><button type="button" className="password-toggle" aria-label={showPassword ? "Hide password" : "Show password"} onClick={() => setShowPassword(!showPassword)}>{showPassword ? <EyeOff size={17} /> : <Eye size={17} />}</button></div>
{mode === "signin" && (
  <fieldset className="role-picker">
    <legend>{isMockMode ? "Preview workspace" : "Sign in as"}</legend>
    <div className="role-options">
      <button
        type="button"
        className={`role-option ${demoRole === "candidate" ? "role-option-active" : ""}`}
        onClick={() => setDemoRole("candidate")}
      >
        <BriefcaseBusiness size={17} />
        <span>Candidate</span>
      </button>
      <button
        type="button"
        className={`role-option ${demoRole === "recruiter" ? "role-option-active" : ""}`}
        onClick={() => setDemoRole("recruiter")}
      >
        <Sparkles size={17} />
        <span>Recruiter</span>
      </button>
    </div>
  </fieldset>
)}
            <button className="button button-primary login-submit" disabled={busy}>{busy ? <><span className="spinner spinner-light" /> {mode === "signup" ? "Creating account..." : "Signing in..."}</> : <>{mode === "signup" ? "Create candidate account" : "Sign in"} <ArrowRight size={17} /></>}</button>
          </form>
          <div className="login-terms">By continuing, you agree to Talentra's <a href="mailto:hello@talentra.app?subject=Terms">Terms of Service</a> and <a href="mailto:hello@talentra.app?subject=Privacy">Privacy Policy</a>.</div>
          <div className="login-help">New to Talentra? <a href="mailto:hello@talentra.app">Get in touch</a></div>
        </div>
        <div className="login-panel-footer"><span>© 2026 Talentra</span><span>People are the whole point.</span></div>
      </section>
    </main>
  );
}
