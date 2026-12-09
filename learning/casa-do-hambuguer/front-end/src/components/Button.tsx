type ButtonType = {
  title: string;
  // Na hora de passar os parâmetros você só passa default ou outline, aí eu declaro lá baixo e ele muda e estilização
  variant?: "default" | "outline";
} & React.ButtonHTMLAttributes<HTMLButtonElement>;

const Button = ({ title, variant = "default", ...props}: ButtonType) => {
  const buttonVariant = () => {
    if (variant === "default") {
      return "w-full border-[#c92A0E] border-2 cursor-pointer rounded-md bg-[#c92A0E] py-2 text-sm font-bold text-white";
    } else if (variant === "outline") {
      return "w-full cursor-pointer rounded-md border-2 border-[#c92A0E] bg-white py-2 text-sm font-bold text-[#c92A0E]";
    }
  };

  return <button {...props}className={buttonVariant()}>{title}</button>;
};

export default Button;
