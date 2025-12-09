library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity extend3to8 is
    port(
        instr   : in  std_logic_vector(7 downto 0);  
        ImmExt  : out std_logic_vector(7 downto 0)  
    );
end entity;

architecture rtl of extend3to8 is
begin
    ImmExt <= (7 downto 3 => '0') & instr(2 downto 0);   
end architecture;
