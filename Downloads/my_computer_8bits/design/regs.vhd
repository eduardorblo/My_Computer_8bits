library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity regs is
    port(
        clk     : in std_logic;
        rst     : in std_logic;
        instr   : in std_logic_vector(7 downto 0);  
        Result  : in std_logic_vector(7 downto 0);  
        AValue  : out std_logic_vector(7 downto 0);
        BValue  : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of regs is
   
    type reg_array is array(0 to 3) of std_logic_vector(7 downto 0);
    signal rgs : reg_array := (others => (others => '0'));
begin

    AValue <= rgs(to_integer(unsigned(instr(1 downto 0))));
    BValue <= rgs(to_integer(unsigned(instr(4 downto 3))));

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                rgs <= (others => (others => '0'));
            else
                rgs(to_integer(unsigned(instr(4 downto 3)))) <= Result;
            end if;
        end if;
    end process;

end architecture;
