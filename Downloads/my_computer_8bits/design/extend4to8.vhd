library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity extend4to8 is
    port (
        instr    : in  std_logic_vector(7 downto 0);  
        PCTarget : out std_logic_vector(7 downto 0)
    );
end entity extend4to8;

architecture rtl of extend4to8 is
begin
    process(instr)
        variable tmp_u : unsigned(7 downto 0);
    begin
       
        tmp_u := (others => '0');
        tmp_u(3 downto 0) := unsigned(instr(3 downto 0));  
        PCTarget <= std_logic_vector(tmp_u);
    end process;
end architecture rtl;
