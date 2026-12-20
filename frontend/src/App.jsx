import { lazy, Suspense, useEffect } from "react";
import { Navigate, Route, Routes, useNavigate } from "react-router-dom";
import AppShell from "./components/AppShell.jsx";
import { LoadingState } from "./components/Shared.jsx";
import { getSession, onSessionExpired } from "./services/api.js";

const Analytics = lazy(() => import("./pages/Analytics.jsx"));
const Applications = lazy(() => import("./pages/Applications.jsx"));
const CandidateDashboard = lazy(() => import("./pages/CandidateDashboard.jsx"));
const Jobs = lazy(() => import("./pages/Jobs.jsx"));
const Login = lazy(() => import("./pages/Login.jsx"));
const CandidateProfile = lazy(() => import("./pages/CandidateProfile.jsx"));
const RecruiterDashboard = lazy(() => import("./pages/RecruiterDashboard.jsx"));

function ProtectedRoute({ role, children }) {
  const session = getSession();
  if (!session) return <Navigate to="/login" replace />;
  if (role && session.role !== role) return <Navigate to={session.role === "recruiter" ? "/recruiter" : "/candidate"} replace />;
  return children;
}

function SessionExpiryHandler() {
  const navigate = useNavigate();
  useEffect(() => onSessionExpired(() => navigate("/login", { replace: true, state: { expired: true } })), [navigate]);
  return null;
}

function InitialRoute() {
  const session = getSession();
  return <Navigate to={session?.role === "recruiter" ? "/recruiter" : session ? "/candidate" : "/login"} replace />;
}

export default function App() {
  return (
    <>
      <SessionExpiryHandler />
      <Suspense fallback={<LoadingState />}>
        <Routes>
          <Route path="/login" element={<Login />} />
          <Route path="/candidate" element={<ProtectedRoute role="candidate"><AppShell /></ProtectedRoute>}>
            <Route index element={<CandidateDashboard />} />
            <Route path="jobs" element={<Jobs />} />
            <Route path="applications" element={<Applications />} />
            <Route path="profile" element={<CandidateProfile />} />
          </Route>
          <Route path="/recruiter" element={<ProtectedRoute role="recruiter"><AppShell /></ProtectedRoute>}>
            <Route index element={<RecruiterDashboard />} />
            <Route path="applications" element={<Applications recruiter />} />
            <Route path="analytics" element={<Analytics />} />
          </Route>
          <Route path="*" element={<InitialRoute />} />
        </Routes>
      </Suspense>
    </>
  );
}
