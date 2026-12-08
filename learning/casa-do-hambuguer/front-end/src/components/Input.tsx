const Input = ({title}) => {
  return (
    <input
      type="text"
      className="w-[350px] rounded-md bg-white p-2 text-xs outline-none text-[#32343E]"
      placeholder={title}
    />
  );
};

export default Input;
