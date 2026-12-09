import { useState } from "react";
import Input from "../components/Input";
import { Link } from "react-router";
import Button from "../components/Button";

const Login = () => {
  const [email, setEmail] = useState("");
  const [password, setSenha] = useState("");

  //  O e precisa ser tipado. Essa tipagem eu pego do onSubmit quando eu passo o mouse em cima, porém, eu altero para FormEvent, que é o padrão para form.
  function handleSubmit(e: React.FormEvent<HTMLFormElement>) {
    // Esse e serve para não recarregar a página ao fazer um submit no formulário
    e.preventDefault();
    console.log(email);
    console.log(password);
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
          placeholder="Email"
          type="email"
          onChange={(e) => setEmail(e.target.value)}
        />
        <Input
          placeholder="Senha"
          type="password"
          onChange={(e) => setSenha(e.target.value)}
        ></Input>

        <Button title="Login" />
        <Link to="/register" className="w-full">
          <Button title="Não tenho uma conta" variant="outline" />
        </Link>
      </div>
    </form>
  );
};

export default Login;
