import axios from "axios";

const http = axios.create({
  // In dev, Vite proxy forwards /api to http://localhost:8080.
  // For prod, set VITE_API_URL (e.g., https://your-domain/api).
  baseURL: import.meta.env.VITE_API_URL || "/api",
  headers: { "Content-Type": "application/json" },
});

const getAll = () => http.get("/tutorials");
const get = (id) => http.get(`/tutorials/${id}`);
const create = (data) => http.post("/tutorials", data);
const update = (id, data) => http.put(`/tutorials/${id}`, data);
const remove = (id) => http.delete(`/tutorials/${id}`);
const removeAll = () => http.delete("/tutorials");
const findByTitle = (title) => http.get(`/tutorials?title=${encodeURIComponent(title)}`);

export default { getAll, get, create, update, remove, removeAll, findByTitle };
