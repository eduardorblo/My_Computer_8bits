library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mux2 is
    port(
        BValue     : in  std_logic_vector(7 downto 0);   
        ImmExt     : in  std_logic_vector(7 downto 0);  
        CtrlAluSrc : in  std_logic;                     
        BSrc       : out std_logic_vector(7 downto 0)   
    );
end entity;

architecture rtl of mux2 is
begin
    BSrc <= BValue when CtrlAluSrc = '0' else ImmExt;
end architecture;
