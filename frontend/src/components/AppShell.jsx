import { useEffect, useState } from "react";
import { NavLink, Outlet, useNavigate } from "react-router-dom";
import {
  Activity, BriefcaseBusiness, ChevronDown, Command, FileCheck2, LayoutDashboard,
  LogOut, Menu, Search, Settings2, UserRound, Users, X,
} from "lucide-react";
import { getSession, isMockMode, services, signOut } from "../services/api.js";

const candidateLinks = [
  { to: "/candidate", label: "Overview", icon: LayoutDashboard, end: true },
  { to: "/candidate/jobs", label: "Find a job", icon: Search },
  { to: "/candidate/applications", label: "My applications", icon: FileCheck2 },
  { to: "/candidate/profile", label: "My profile", icon: UserRound },
];
const recruiterLinks = [
  { to: "/recruiter", label: "Overview", icon: LayoutDashboard, end: true },
  { to: "/recruiter/applications", label: "Applications", icon: Users },
  { to: "/recruiter/analytics", label: "Analytics", icon: Activity },
];

export default function AppShell() {
  const session = getSession();
  const navigate = useNavigate();
  const [sidebarOpen, setSidebarOpen] = useState(false);
  const [apiHealth, setApiHealth] = useState("checking");
  const role = session?.role === "recruiter" ? "recruiter" : "candidate";
  const links = role === "recruiter" ? recruiterLinks : candidateLinks;

  useEffect(() => {
    if (!isMockMode) {
      services.health()
        .then((health) => setApiHealth(health.status === "ok" ? "connected" : "degraded"))
        .catch(() => setApiHealth("offline"));
    }
  }, []);

  function handleSignOut() {
    signOut();
    navigate("/login");
  }

  return (
    <div className="app-shell">
      {sidebarOpen && <button className="sidebar-backdrop" aria-label="Close navigation" onClick={() => setSidebarOpen(false)} />}
      <aside className={`sidebar ${sidebarOpen ? "sidebar-open" : ""}`}>
        <div className="brand-lockup">
          <div className="brand-mark"><Command size={19} strokeWidth={2.5} /></div>
          <span>talentra<span className="brand-dot">.</span></span>
          <button className="sidebar-close icon-button" aria-label="Close navigation" onClick={() => setSidebarOpen(false)}><X size={19} /></button>
        </div>
        <div className="workspace-label">WORKSPACE</div>
        <nav className="primary-nav">
          {links.map(({ to, label, icon: Icon, end }) => (
            <NavLink key={to} to={to} end={end} onClick={() => setSidebarOpen(false)} className={({ isActive }) => `nav-link ${isActive ? "nav-link-active" : ""}`}>
              <Icon size={18} strokeWidth={1.8} /><span>{label}</span>
            </NavLink>
          ))}
        </nav>
        {role === "candidate" && (
          <div className="sidebar-tip">
            <div className="tip-icon"><BriefcaseBusiness size={17} /></div>
            <strong>Your next chapter</strong>
            <p>Discover opportunities that move your career forward.</p>
            <NavLink to="/candidate/jobs" onClick={() => setSidebarOpen(false)}>Explore roles <span>→</span></NavLink>
          </div>
        )}
        {role === "recruiter" && (
          <div className="sidebar-tip recruiter-tip">
            <div className="tip-icon"><Activity size={17} /></div>
            <strong>People first, always.</strong>
            <p>A little progress each day adds up to a great team.</p>
          </div>
        )}
        <div className="sidebar-bottom">
          <button className="nav-link" onClick={handleSignOut}><LogOut size={18} /><span>Sign out</span></button>
        </div>
      </aside>
      <div className="main-column">
        <header className="topbar">
          <button className="mobile-menu icon-button" aria-label="Open navigation" onClick={() => setSidebarOpen(true)}><Menu size={21} /></button>
          <div className="breadcrumb"><span>Workspace</span><span className="breadcrumb-slash">/</span><strong>{role === "recruiter" ? "Recruiter portal" : "Candidate portal"}</strong></div>
          <div className="topbar-right">
            {isMockMode && <span className="demo-pill"><span /> Demo workspace</span>}
            {!isMockMode && <span className={`api-health api-health-${apiHealth}`}><span />{apiHealth === "checking" ? "Checking API" : apiHealth === "connected" ? "API connected" : apiHealth === "degraded" ? "API degraded" : "API unavailable"}</span>}
            <div className="topbar-divider" />
            <button className="profile-menu" onClick={() => navigate(role === "recruiter" ? "/recruiter" : "/candidate")}>
              <div className="avatar avatar-small">{session?.user?.name?.slice(0, 1).toUpperCase() || "T"}</div>
              <span className="profile-name">{session?.user?.name || "Your account"}</span>
              <ChevronDown size={15} className="profile-chevron" />
            </button>
          </div>
        </header>
        {isMockMode && <div className="demo-notice"><Settings2 size={14} /> Demo data is for presentation only and is stored in this browser.</div>}
        <main className="page-content"><Outlet /></main>
        <footer className="app-footer"><span>© 2026 Talentra</span><span>Made for people, built for progress.</span></footer>
      </div>
    </div>
  );
}
