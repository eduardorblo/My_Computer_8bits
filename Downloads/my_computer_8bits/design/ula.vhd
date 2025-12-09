library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ula is
    port(
        A, B       : in  std_logic_vector(7 downto 0);
        CtrlOp     : in  std_logic_vector(2 downto 0);
        Result     : out std_logic_vector(7 downto 0);
        Zero       : out std_logic
    );
end entity;

architecture rtl of ula is
    signal a_u, b_u : unsigned(7 downto 0);
    signal res      : unsigned(7 downto 0);
begin

    a_u <= unsigned(A);
    b_u <= unsigned(B);

    process(a_u, b_u, CtrlOp)
        variable mul : unsigned(15 downto 0);
    begin
        case CtrlOp is
            when "000" =>  -- ADD
                res <= a_u + b_u;

            when "001" =>  -- AND
                res <= a_u and b_u;

            when "010" =>  -- SUB
                res <= a_u - b_u;

            when "011" =>  -- OR
                res <= a_u or b_u;

            when "100" =>  -- XOR
                res <= a_u xor b_u;

            when "101" =>  -- MUL
                mul := a_u * b_u;
                res <= mul(7 downto 0);

            when others =>
                res <= (others => '0');
        end case;
    end process;

    Result <= std_logic_vector(res);
    Zero <= '1' when res = 0 else '0';

end architecture;
