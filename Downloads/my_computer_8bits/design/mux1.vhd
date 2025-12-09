library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux1 is

    port (
        PCPlus   : in  std_logic_vector(7 downto 0);
        PCTarget   : in  std_logic_vector(7 downto 0);
        CtrlJump : in  std_logic;
        PCNew   : out std_logic_vector(7 downto 0)
    );
end entity mux1;

architecture comb of mux1 is
begin
    PCNew <= PCPlus when CtrlJump = '0' else PCTarget;
end architecture comb;
