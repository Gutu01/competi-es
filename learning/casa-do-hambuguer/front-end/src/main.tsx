// A main aparentemente reuni todas as compenentização do projeto
import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import "./index.css";
import { RouterProvider } from "react-router";
import { rota } from "./router.tsx";

// Manipulação de DOM, estrutura do hmtl lá no index.html. Nesse caso ele pega o root
createRoot(document.getElementById("root")!).render(
  <StrictMode>
    <RouterProvider router={rota} />
  </StrictMode>,
);