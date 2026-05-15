const csrfToken = () => document.querySelector('meta[name="csrf-token"]')?.content;

export const apiFetch = async (path, options = {}) => {
  const res = await fetch(path, {
    ...options,
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'X-CSRF-Token': csrfToken(),
      ...options.headers,
    },
    credentials: 'same-origin',
  });
  if (!res.ok) throw new Error(`API error ${res.status}`);
  return res.status === 204 ? null : res.json();
};
