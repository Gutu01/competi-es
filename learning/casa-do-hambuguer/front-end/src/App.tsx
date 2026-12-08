import Input from "./components/Input.tsx";

const App = () => {
  return (
    // O bg-red-500 é basicamente o nome da estilização do tailwind e 500 é a intensidade
    <p className="flex gap-2 bg-black p-6">
      <Input title="Email"/>
      <Input title="Senha"/>
    </p>
  );
};

export default App;
