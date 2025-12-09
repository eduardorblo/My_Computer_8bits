library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sum is
    port(
        Address : in  std_logic_vector(7 downto 0);  
        PCPlus  : out std_logic_vector(7 downto 0)  
    );
end entity;

architecture rtl of sum is
    constant One : std_logic_vector(7 downto 0) := "00000001"; 
begin
    PCPlus <= std_logic_vector(unsigned(Address) + unsigned(One));
end architecture;
