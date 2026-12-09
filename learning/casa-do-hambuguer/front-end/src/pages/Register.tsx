import { useState } from "react";
import Input from "../components/Input";
import { href, Link } from "react-router";
import Button from "../components/Button";

const Login = () => {
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [ConfirmPassword, setConfirmPassword] = useState("");
  const [cep, setCEP] = useState("");

  function handleSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault();
    console.log({ name, email, password, ConfirmPassword, cep });
  }

  return (
    <form
      className="flex h-screen items-center justify-center bg-[#161410]"
      onSubmit={handleSubmit}
    >
      <div className="flex flex-col items-center justify-center gap-2">
        {/* mb-4 é margin bottom 4 */}
        <Link to="/">
          <img className="mb-4" src="./logo.png" alt="" />
        </Link>

        <Input
          placeholder="Nome"
          type="text"
          onChange={(e) => setName(e.target.value)}
        />
        <Input
          placeholder="Email"
          type="email"
          onChange={(e) => setEmail(e.target.value)}
        />
        <Input
          placeholder="Senha"
          type="password"
          onChange={(e) => setPassword(e.target.value)}
        />
        <Input
          placeholder="Confirme sua senha"
          type="password"
          onChange={(e) => setConfirmPassword(e.target.value)}
        />
        <Input
          placeholder="CEP"
          type="text"
          onChange={(e) => setCEP(e.target.value)}
        />

        <Button title="Criar conta" />
        <Link to="/Login" className="w-full">
          <Button title="já tenho uma conta" variant="outline" />
        </Link>
      </div>
    </form>
  );
};

export default Login;
