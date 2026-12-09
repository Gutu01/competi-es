import Input from "./components/Input.tsx";

const App = () => {
  return (
    // O bg-red-500 é basicamente o nome da estilização do tailwind e 500 é a intensidade
    <p className="flex gap-2 bg-black p-6">
      <Input placeholder="Email" type="text"/>
      <Input placeholder="Senha" type="password"/>
    </p>
  );
};

export default App;
