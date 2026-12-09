import { createBrowserRouter, Outlet } from "react-router";
import Login from "./pages/Login";
import Header from "./components/Header";
import Register from "./pages/Register";
import Home from "./pages/Home";
import Pedidos from "./pages/Pedidos";

const Layout = () => {
  return (
    <div className="flex h-auto min-h-screen flex-col bg-[#161410]">
      <Header />
      <Outlet />
    </div>
  );
};

export const rota = createBrowserRouter([
  {
    element: <Layout />,
    children: [
      {
        path: "/",
        element: <Home />,
      },
      {
        path: "/pedidos",
        element: <Pedidos />,
      },
    ],
  },

  {
    path: "/login",
    element: <Login />,
  },
  {
    path: "/register",
    element: <Register />,
  },
]);
