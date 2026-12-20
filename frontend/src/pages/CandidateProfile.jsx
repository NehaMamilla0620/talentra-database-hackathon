import { useEffect, useState } from "react";
import { CheckCircle2, Save, UserRound } from "lucide-react";
import { apiErrorMessage, services } from "../services/api.js";
import { ErrorBanner, LoadingState, PageHeader } from "../components/Shared.jsx";

const EMPTY_PROFILE = {
  first_name: "",
  last_name: "",
  email: "",
  phone: "",
  professional_summary: "",
  linkedin_url: "",
  github_url: "",
};

export default function CandidateProfile() {
  const [profile, setProfile] = useState(EMPTY_PROFILE);
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");
  const [saved, setSaved] = useState(false);

  useEffect(() => {
    services.profile()
      .then((data) => setProfile({ ...EMPTY_PROFILE, ...data }))
      .catch((requestError) => setError(apiErrorMessage(requestError)))
      .finally(() => setLoading(false));
  }, []);

  function updateField(event) {
    setProfile((current) => ({ ...current, [event.target.name]: event.target.value }));
    setSaved(false);
  }

  async function saveProfile(event) {
    event.preventDefault();
    setSaving(true);
    setError("");
    setSaved(false);
    const payload = {
      first_name: profile.first_name.trim(),
      last_name: profile.last_name.trim(),
      phone: profile.phone.trim() || null,
      professional_summary: profile.professional_summary.trim() || null,
      linkedin_url: profile.linkedin_url.trim() || null,
      github_url: profile.github_url.trim() || null,
    };
    try {
      const updatedProfile = await services.updateProfile(payload);
      setProfile((current) => ({ ...current, ...updatedProfile }));
      setSaved(true);
    } catch (requestError) {
      setError(apiErrorMessage(requestError));
    } finally {
      setSaving(false);
    }
  }

  return (
    <>
      <PageHeader eyebrow="LET PEOPLE GET TO KNOW YOU" title="My profile" description="A little about you helps the right opportunity find its way." />
      {error && <ErrorBanner message={error} onDismiss={() => setError("")} />}
      {saved && <div className="alert alert-success" role="status"><CheckCircle2 size={16} /> Your profile was saved.</div>}
      {loading ? <LoadingState label="Loading your profile..." /> : (
        <form className="profile-form" onSubmit={saveProfile}>
          <section className="profile-card">
            <div className="profile-card-heading"><div className="profile-section-icon"><UserRound size={18} /></div><div><h2>Personal details</h2><p>Keep your contact details and introduction up to date.</p></div></div>
            <div className="profile-fields">
              <label className="profile-field"><span>First name</span><input name="first_name" autoComplete="given-name" required maxLength={100} value={profile.first_name} onChange={updateField} /></label>
              <label className="profile-field"><span>Last name</span><input name="last_name" autoComplete="family-name" maxLength={100} value={profile.last_name} onChange={updateField} /></label>
              <label className="profile-field profile-field-full"><span>Email address</span><input type="email" autoComplete="email" value={profile.email} readOnly aria-describedby="profile-email-note" /><small id="profile-email-note">Your sign-in email is managed by your account.</small></label>
              <label className="profile-field"><span>Phone</span><input name="phone" type="tel" autoComplete="tel" maxLength={20} value={profile.phone || ""} onChange={updateField} placeholder="Add a phone number" /></label>
              <label className="profile-field profile-field-full"><span>Professional summary</span><textarea name="professional_summary" rows={4} maxLength={2000} value={profile.professional_summary || ""} onChange={updateField} placeholder="Share a little about your experience and what you're looking for." /></label>
            </div>
          </section>
          <section className="profile-card">
            <div className="profile-card-heading"><div className="profile-section-icon"><CheckCircle2 size={18} /></div><div><h2>Professional links</h2><p>Share where people can learn more about your work.</p></div></div>
            <div className="profile-fields">
              <label className="profile-field"><span>LinkedIn profile</span><input name="linkedin_url" type="url" maxLength={500} value={profile.linkedin_url || ""} onChange={updateField} placeholder="https://linkedin.com/in/you" /></label>
              <label className="profile-field"><span>GitHub profile</span><input name="github_url" type="url" maxLength={500} value={profile.github_url || ""} onChange={updateField} placeholder="https://github.com/you" /></label>
            </div>
          </section>
          <div className="profile-form-actions"><button className="button button-primary" disabled={saving}>{saving ? <><span className="spinner spinner-light" /> Saving...</> : <><Save size={15} /> Save profile</>}</button></div>
        </form>
      )}
    </>
  );
}
