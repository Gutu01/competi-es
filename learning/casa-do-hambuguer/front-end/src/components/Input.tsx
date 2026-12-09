const Input = (props: React.InputHTMLAttributes<HTMLInputElement>) => {
  return (
    <input
      {...props}
      className="w-[350px] rounded-md bg-white p-2 text-xs text-[#32343E] placeholder-[#32343E] outline-none"
    />
  );
};

export default Input;